import crypto from 'node:crypto';import jwt from 'jsonwebtoken';
export function demo(value,token){return [crypto.createHash('md5').update(value).digest('hex'),jwt.decode(token),Math.random(),jwt.sign({demo:true},'classroom-only-key')]; }
