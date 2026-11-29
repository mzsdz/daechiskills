import {createAppShellHandler} from '../server/app-shell-handler.mjs';
import {publicBackendConfig} from '../server/public-backend-config.mjs';
export const GET=createAppShellHandler(publicBackendConfig);
