import express from 'express';
import { CourseController } from '../../controller/course/controller.js';
const router = express.Router();
router.get('/', CourseController.getAll);
router.get('/:id', CourseController.getById);
router.post('/', CourseController.create);
router.put('/:id', CourseController.update);
router.delete('/:id', CourseController.delete);
router.post('/:id/students', CourseController.addStudent);
router.delete('/:id/students/:studentId', CourseController.removeStudent);
router.get('/:id/students', CourseController.getStudents);
export default router;
//# sourceMappingURL=route.js.map