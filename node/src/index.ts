import fetch from 'node-fetch'
import {Agent} from 'node:https';
import * as fs from 'node:fs';

try {
    const host = process.argv[2]!
    const caCertificatePath = process.argv[3]
    let response;

    if (caCertificatePath === undefined) {
        response = await fetch(host);
    } else {
        const ca = fs.readFileSync(caCertificatePath, 'utf8');
        const agent = new Agent({
            ca,
        });
        response = await fetch(host, {
            agent,
        });
    }

    console.info(response.status)
} catch (e) {
    console.info('000')
}