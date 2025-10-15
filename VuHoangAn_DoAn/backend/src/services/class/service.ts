import ClassModel, { IClass } from '../../models/class/model.js';
import StudentModel, {IStudent} from '../../models/student/model.js';

export const ClassService = {
    async getAll(){
        return ClassModel.find();

    },

    async getById(id:string){
        return ClassModel.findById(id);
    },

    async create (data:{
        classId:string;
        className:string;
        department: string;
    }){
        const newClass = new ClassModel(data);
        return newClass.save();
    },

    async update (id:string, data: Partial<IClass>){
        return ClassModel.findByIdAndUpdate(id,data,{new: true});
    },

    async delete(id:string){
        return ClassModel.findByIdAndDelete(id);
    },

    async getStudentInClass(classId: string){
        console.log("🔍 Tìm lớp với ID:", classId);
        
        // Tìm lớp theo _id hoặc classId
        const classData = await ClassModel.findOne({
            $or: [
                { _id: classId }, 
                { classId: classId }
            ]
        });
        
        if (!classData){
            throw new Error("Không tìm thấy lớp với ID: " + classId);
        }

        console.log("✅ Tìm thấy lớp:", classData.className);
        
        // Tìm sinh viên theo className (vì Student model dùng className, không phải classId)
        const students = await StudentModel.find({ className: classData.className });
        console.log("✅ Tìm thấy", students.length, "sinh viên trong lớp", classData.className);
        
        return students;
    },

    async getStudentInClassByName(className: string){
        console.log("🔍 Tìm sinh viên của lớp:", className);
        
        // Kiểm tra lớp có tồn tại không
        const classData = await ClassModel.findOne({ className: className });
        if (!classData){
            throw new Error("Không tìm thấy lớp: " + className);
        }

        console.log("✅ Tìm thấy lớp:", classData.className);
        
        // Tìm sinh viên theo className
        const students = await StudentModel.find({ className: className });
        console.log("✅ Tìm thấy", students.length, "sinh viên trong lớp", className);
        
        return students;
    }
}
export default ClassService