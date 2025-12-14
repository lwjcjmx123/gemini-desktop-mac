import os
import struct
import zlib

def write_png(width, height, text_color, bg_color, filename):
    # Very basic PNG writer to avoid dependencies. 
    # Creates a solid background with a simple shape/pattern since drawing text is hard without libraries.
    # We will make a gradient-like background with a central white square to represent a "chip" or "screen".
    
    # RGBA
    line_width = width * 4
    raw_data = bytearray()
    
    for y in range(height):
        row_type = 0 # No filter
        raw_data.append(row_type)
        for x in range(width):
            # Simple gradient background (Deep Purple to Blue)
            r = int(20 + (x / width) * 30)
            g = int(20 + (y / height) * 30)
            b = int(50 + ((x+y) / (width+height)) * 100)
            
            # Draw a "screen" or "chip" in the center
            # Center is width/2, height/2. Size is width/2.
            cx, cy = width/2, height/2
            size = width/3
            
            if (abs(x - cx) < size) and (abs(y - cy) < size):
                # Inner border
                if (abs(x - cx) > size - 20) or (abs(y - cy) > size - 20):
                     r, g, b = 100, 200, 255 # Cyan border
                else:
                     r, g, b = 255, 255, 255 # White center
            
            raw_data.extend([r, g, b, 255])
            
    def png_pack(png_tag, data):
        chunk_head = png_tag + data
        return (struct.pack("!I", len(data)) +
                chunk_head +
                struct.pack("!I", 0xFFFFFFFF & zlib.crc32(chunk_head)))

    with open(filename, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n")
        f.write(png_pack(b"IHDR", struct.pack("!IIBBBBB", width, height, 8, 6, 0, 0, 0)))
        f.write(png_pack(b"IDAT", zlib.compress(raw_data)))
        f.write(png_pack(b"IEND", b""))

if __name__ == "__main__":
    write_png(1024, 1024, (255, 255, 255), (30, 30, 60), "AppIcon.png")
