{
"color": {
"background": {
"base": { "value": "#1E1E1E", "type": "color", "description": "Latar belakang utama kanvas" }
},
"surface": {
"base": { "value": "#2A2A2A", "type": "color", "description": "Latar belakang kartu/widget dasbor" },
"overlay": { "value": "rgba(255, 255, 255, 0.05)", "type": "color", "description": "Lapisan buram glassmorphism" }
},
"text": {
"onSurface-primary": { "value": "#FFFFFF", "type": "color", "description": "Teks utama putih" },
"onSurface-secondary": { "value": "#AAAAAA", "type": "color", "description": "Teks sekunder/label abu-abu terang" },
"onInverse": { "value": "#000000", "type": "color", "description": "Teks pada tombol/alarm putih" }
},
"accent": {
"base": { "value": "#FF8C00", "type": "color", "description": "Warna amber-orange untuk aksi dan grafik" },
"success": { "value": "#4CAF50", "type": "color", "description": "Status 'Online' hijau" },
"warning": { "value": "#FFB300", "type": "color", "description": "Status 'High' amber" },
"alarm": { "value": "#E53935", "type": "color", "description": "Status 'Emergency' merah" },
"alarm-surface": { "value": "rgba(229, 57, 53, 0.1)", "type": "color", "description": "Latar belakang transparan pada kotak alarm" }
},
"border": {
"base": { "value": "rgba(255, 255, 255, 0.1)", "type": "color", "description": "Garis tepi subtil untuk kartu" }
}
},
"typography": {
"family": {
"sans": { "value": "'SF Pro Display', 'Inter', -apple-system, sans-serif", "type": "fontFamily" }
},
"weight": {
"regular": { "value": 400, "type": "fontWeight" },
"medium": { "value": 500, "type": "fontWeight" },
"semibold": { "value": 600, "type": "fontWeight" },
"bold": { "value": 700, "type": "fontWeight" }
},
"size": {
"heading-large": { "value": "2.0rem", "type": "fontSize", "description": "Contoh: 'Sector Overview'" },
"heading-medium": { "value": "1.25rem", "type": "fontSize", "description": "Contoh: 'Climate'" },
"value-large": { "value": "2.5rem", "type": "fontSize", "description": "Contoh: '79°C'" },
"body-medium": { "value": "1.0rem", "type": "fontSize" },
"body-small": { "value": "0.875rem", "type": "fontSize" },
"label": { "value": "0.75rem", "type": "fontSize" }
}
},
"space": {
"card-padding-large": { "value": "24px", "type": "spacing" },
"card-padding-small": { "value": "16px", "type": "spacing" },
"gap-layout": { "value": "24px", "type": "spacing" },
"gap-internal": { "value": "12px", "type": "spacing" }
},
"borderRadius": {
"card": { "value": "20px", "type": "borderRadius" },
"widget": { "value": "16px", "type": "borderRadius" },
"button": { "value": "12px", "type": "borderRadius" },
"icon": { "value": "8px", "type": "borderRadius" }
},
"shadow": {
"card": {
"value": "0 10px 30px 0 rgba(0,0,0,0.3)",
"type": "boxShadow"
},
"inner-warning": {
"value": "inset 0 0 10px 0 rgba(255, 140, 0, 0.5)",
"type": "boxShadow",
"description": "Inner shadow pada status 'Attention!' R5"
}
},
"blur": {
"glass": { "value": "10px", "type": "blur" }
},
"opacity": {
"subtle": { "value": "0.5", "type": "opacity" }
}
}