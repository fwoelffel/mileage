/**
 * The data as a static asset: the weekly totals and the races run the page
 * is built from, and the snapshots the next builds measure progress from
 * (null when the build had no Strava credentials).
 */
import type { APIRoute } from 'astro';
import { runData } from '../mileage';

export const GET: APIRoute = async () => Response.json(await runData());
