import type { Metadata } from 'next';
import './globals.css';
export const metadata: Metadata = { title: 'BRILZO — Selection For Sure', description: 'A unified learning and examination platform.' };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="en"><body>{children}</body></html>; }
