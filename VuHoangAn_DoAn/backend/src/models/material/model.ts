import mongoose, { Document, Schema } from 'mongoose'

export interface IMaterial extends Document{
    materialId: string;
    lessonId: string;
    title: string;
    description: string;
    type: string;
    fileUrl: string;
    uploadBy:  mongoose.Types.ObjectId;
    uploadDate: Date;
}

const MaterialSchema: Schema = new Schema({
    materialId: {type: String, required: true, unique: true},
    lessonId: {type: String, required: true, ref: 'Lesson'},
    title: {type: String, required: true},
    description: {type: String, required: true},
    type: {type: String, required: true},
    fileUrl: {type: String, required: true},
    uploadBy: {type: String, required: true, ref: 'Account'},
    uploadDate: {type: Date, default: Date.now},
})

export default mongoose.model<IMaterial>('Material', MaterialSchema)
