import mongoose, { Document, Schema } from 'mongoose'

export interface ICourse extends Document{
    courseId: string;
    subjectId: string;
    courseName: string;
    description: string;
    students: mongoose.Types.ObjectId[]; 
}

const CourseSchema: Schema = new Schema({
    courseId: {type: String, required: true, unique: true},
    subjectId: {type: String, required: true},
    courseName: {type: String, required: true},
    description: {type: String, required: true},
    students: {type: [mongoose.Schema.Types.ObjectId], ref: 'Student'}
});

export default mongoose.model<ICourse>('Course', CourseSchema)