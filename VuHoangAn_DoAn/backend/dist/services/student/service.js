import StudentModel from '../../models/student/model.js';
import ClassModel from '../../models/class/model.js';
export const StudentService = {
    async getAll() {
        return StudentModel.find();
    },
    async getById(id) {
        return StudentModel.findById(id);
    },
    async create(data) {
        const existingClass = await ClassModel.findOne({ className: data.className });
        if (!existingClass) {
            throw new Error(`Class with name ${data.className} does not exist.`);
        }
        const student = new StudentModel(data);
        const savedStudent = await student.save();
        existingClass.students.push(savedStudent._id);
        await existingClass.save();
        return savedStudent;
    },
    async update(id, data) {
        return StudentModel.findByIdAndUpdate(id, data, { new: true });
    },
    async delete(id) {
        return StudentModel.findByIdAndDelete(id);
    }
};
export default StudentService;
//# sourceMappingURL=service.js.map