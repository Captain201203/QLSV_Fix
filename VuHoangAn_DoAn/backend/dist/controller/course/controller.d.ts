import { Request, Response } from 'express';
export declare const CourseController: {
    getAll(req: Request, res: Response): Promise<void>;
    getById(req: Request, res: Response): Promise<Response<any, Record<string, any>> | undefined>;
    create(req: Request, res: Response): Promise<Response<any, Record<string, any>> | undefined>;
    update(req: Request, res: Response): Promise<Response<any, Record<string, any>> | undefined>;
    delete(req: Request, res: Response): Promise<Response<any, Record<string, any>> | undefined>;
    addStudent(req: Request, res: Response): Promise<Response<any, Record<string, any>> | undefined>;
    removeStudent(req: Request, res: Response): Promise<Response<any, Record<string, any>> | undefined>;
    getStudents(req: Request, res: Response): Promise<Response<any, Record<string, any>> | undefined>;
};
export default CourseController;
//# sourceMappingURL=controller.d.ts.map