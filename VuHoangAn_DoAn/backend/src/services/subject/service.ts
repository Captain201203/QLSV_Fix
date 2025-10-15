import SubjectModel, { ISubject } from '../../models/subject/model.js';

export const SubjectService = {
    async getAll(){
        return SubjectModel.find();
    },

    async getById(id:string){
        return SubjectModel.findById(id);
    },

    async create (data:{
        subjectId: string;
        subjectName: string
        credits: number;
        department: string;
        description?: string;
    }){
        const newSubject = new SubjectModel(data);
        return newSubject.save();

    },

    async update ( id:String, data: Partial<ISubject>){
        return SubjectModel.findByIdAndUpdate(id,data,{new: true});
    },

    async delete (id:string){
        return SubjectModel.findByIdAndDelete(id);
    },
}

export default SubjectService
    