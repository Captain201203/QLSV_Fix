import mongoose, { Schema } from 'mongoose';
const CourseSchema = new Schema({
    courseId: { type: String, required: true, unique: true },
    subjectId: { type: String, required: true },
    courseName: { type: String, required: true },
    description: { type: String, required: true },
    students: { type: [mongoose.Schema.Types.ObjectId], ref: 'Student' }
});
export default mongoose.model('Course', CourseSchema);
//# sourceMappingURL=model.js.map