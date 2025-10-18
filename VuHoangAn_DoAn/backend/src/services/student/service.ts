import StudentModel, {IStudent} from '../../models/student/model.js';

import ClassModel, {IClass} from '../../models/class/model.js';


export const StudentService = {
    async getAll(){
        return StudentModel.find();

    },

    async getById(id: string){
        return StudentModel.findById(id);
    },

    async create(data: {
        studentId: string;
        studentName: string;
        className: string;
        dateOfBirth: Date;
        phoneNumber: string;
        email: string;
    }) {
        const existingClass = await ClassModel.findOne({ className: data.className });
        if(!existingClass){
            throw new Error(`Class with name ${data.className} does not exist.`);
        }
        const student = new StudentModel(data);
        const savedStudent = await student.save();
        existingClass.students.push(savedStudent._id as any);
        await existingClass.save();
        return savedStudent;
    },

    async update ( id: string, data: Partial<IStudent>){
        return StudentModel.findByIdAndUpdate(id,data,{new: true});

    },

    async delete(id:string){
        return StudentModel.findByIdAndDelete(id);
    }

    //-------------------------------------------
    
}

export default StudentService