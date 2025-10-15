import {Request, Response} from "express";
import {SubjectService} from '../../services/subject/service.js';

export const SubjectController = {
    async getAll (req: Request, res: Response){
        try{
            const subject = await SubjectService.getAll();
            res.status(200).json(subject);

        }catch(error: any){
            res.status(500).json({message: error.message});
        }
    },
    
    async getById (req: Request, res: Response){
        try{
            const {id} = req.params;

            if(!id){
                return res.status(400).json({message:"Id not found"});
            }
            return res.status(200).json(await SubjectService.getById(id));
        }catch(error: any){
            return res.status(500).json({message: error.message});
        }
    },

    async create (req: Request, res: Response){
        try{
            const data = req.body;
            const newSubject = await SubjectService.create(data);
            return res.status(201).json(newSubject);

        }catch(error: any){
            return res.status(500).json({message: error.message});
        }
    },

    async update (req: Request, res: Response){
        try{ 
            const {id} = req.params;
            if(!id){
                return res.status(400).json({message: "ID not found"})
            }
            return res.status(200).json(await SubjectService.update(id, req.body));
        }catch(error: any){
            return res.status(500).json({message: error.message});
        }
    },

    async delete (req: Request, res: Response){
        try{
            const{id} = req.params;

            if (!id) {
                return res.status(400).json({message: "Id not found"});
            }
            return res.status(200).json(await SubjectService.delete(id));
        }catch(error: any){
            return res.status(500).json({message: error.message});
        }
    }

}

export default SubjectController;