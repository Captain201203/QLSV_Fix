import express from 'express';
import { ClassController } from '../../controller/class/controller.js';
const router = express.Router();
router.get('/', ClassController.getAll);
router.get('/name/:className/students', ClassController.getStudentsInClassByName); // Lấy sinh viên theo tên lớp
router.get('/:id/students', ClassController.getStudentsInClass); // Lấy sinh viên theo ID (backup)
router.get('/:id', ClassController.getById);
router.post('/', ClassController.create);
router.put('/:id', ClassController.update);
router.delete('/:id', ClassController.delete);
export default router;
//# sourceMappingURL=route.js.map