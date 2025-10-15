import mongoose, { Document } from 'mongoose';
export interface IStudent extends Document {
    studentId: string;
    studentName: string;
    dateOfBirth: Date;
    phoneNumber: string;
    email: string;
    className: string;
}
declare const _default: mongoose.Model<IStudent, {}, {}, {}, mongoose.Document<unknown, {}, IStudent, {}, {}> & IStudent & Required<{
    _id: unknown;
}> & {
    __v: number;
}, any>;
export default _default;
//# sourceMappingURL=model.d.ts.map