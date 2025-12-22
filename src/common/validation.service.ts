import { ZodType } from 'zod';

export class ValidationService {
  validate<T>(zodType: ZodType<T>, data: T) {
    return zodType.parse(data);
  }
}
