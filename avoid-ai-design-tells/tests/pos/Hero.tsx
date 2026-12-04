import { Inter } from "next/font/google";
import { Sparkles, Zap } from "lucide-react";
import { motion } from "framer-motion";
const i = Inter({ subsets: ["latin"] });
export default function Hero({ items }) {
  return (<section className="max-w-7xl mx-auto py-24">
    <span className="rounded-full px-3 text-xs">✨ New</span>
    <h1 className="tracking-tighter">Built for <em>you</em></h1>
    <p className="bg-clip-text text-transparent bg-gradient-to-r from-indigo-500 to-violet-500">Seamless events</p>
    <div className="grid grid-cols-1 md:grid-cols-3"><div className="rounded-2xl shadow-lg border"><div className="h-12 w-12 rounded-xl bg-emerald-50"/></div></div>
    <motion.div initial={{ opacity: 0, y: 20 }} whileInView={{ opacity: 1 }} transition={{ delay: i * 0.1 }} />
    <span>{String(n).padStart(2, "0")}</span>
    <b>10k+</b> <img src="https://i.pravatar.cc/40"/>
    <a href="https://play.google.com/x">Google Play</a> Trusted by thousands. 4.9 stars
    <p>Fast. No fees. Just events.</p> <a>See all →</a>
    <p>Events — everywhere</p>
    <Accordion/> <p>FAQ</p>
  </section>);
}
    gsap.fromTo(el, { y: 36, opacity: 0 }, { y: 0, opacity: 1 });
