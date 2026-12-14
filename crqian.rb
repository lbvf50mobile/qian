#!/usr/bin/env ruby

# Usage: ./crqian.rb [pause_time]
# Usage: ./crqian.rb [sound_file hanzi_char pause_time]

# Counter Qian - it is a simple script to count numbers when I write Hanzi,
# and write a character some times. It's a part of complex system of learning
# HSK.
#

# Set time period. pause in seconds

pause = 1
format = 1
path = ""
hanzi_repeat = "~"

if ARGV.empty? || 1 == ARGV.size

  pause = ARGV[0].to_i if !ARGV.empty?

elsif 2 <= ARGV.size 
  format = 2
  path = ARGV[0] # Sound file;
  hanzi_repeat = ARGV[1] # Hanzi Char;
  pause = ARGV[2].to_i # Pause in seconds;
end

# Set Counts. As simple as possible.

counts = [
  ["零","0.mp3"],
  ["一","1.mp3"],
  ["二","2.mp3"],
  ["三","3.mp3"],
  ["四","4.mp3"],
  ["五","5.mp3"],
  ["六","6.mp3"],
  ["七","7.mp3"],
  ["八","8.mp3"],
  ["九","9.mp3"],
  ["十","10.mp3"],
  ["十一","11.mp3"],
  ["十二","12.mp3"],
  ["十三","13.mp3"],
  ["十四","14.mp3"],
  ["十五","15.mp3"],
  ["十六","16.mp3"],
  ["十七","17.mp3"],
  ["十八","18.mp3"],
  ["十九","19.mp3"],
  ["二十","20.mp3"],
  ["二十一","21.mp3"],
  ["二十二","22.mp3"],
  ["二十三","23.mp3"],
  ["二十四","24.mp3"],
  ["二十五","25.mp3"],
  ["二十六","26.mp3"],
  ["二十七","27.mp3"],
  ["二十八","28.mp3"],
  ["二十九","29.mp3"],
  ["三十","30.mp3"],
  ["三十一","31.mp3"],
  ["三十二","32.mp3"],
  ["三十三","33.mp3"],
  ["三十四","34.mp3"],
  ["三十五","35.mp3"],
  ["三十六","36.mp3"],
  ["三十七","37.mp3"],
  ["三十八","38.mp3"],
  ["三十九","39.mp3"],
  ["四十","40.mp3"],
  ["四十一","41.mp3"],
  ["四十二","42.mp3"],
  ["四十三","43.mp3"],
  ["四十四","44.mp3"],
  ["四十五","45.mp3"],
  ["四十六","46.mp3"],
  ["四十七","47.mp3"],
  ["四十八","48.mp3"],
  ["四十九","49.mp3"],
  ["五十","50.mp3"],
  ["五十一","51.mp3"],
  ["五十二","52.mp3"],
  ["五十三","53.mp3"],
  ["五十四","54.mp3"],
  ["五十五","55.mp3"],
  ["五十六","56.mp3"],
  ["五十七","57.mp3"],
  ["五十八","58.mp3"],
  ["五十九","59.mp3"],
  ["六十","60.mp3"],
  ["六十一","61.mp3"],
  ["六十二","62.mp3"],
  ["六十三","63.mp3"],
  ["六十四","64.mp3"],
  ["六十五","65.mp3"],
  ["六十六","66.mp3"],
  ["六十七","67.mp3"],
  ["六十八","68.mp3"],
  ["六十九","69.mp3"],
  ["七十","70.mp3"],
  ["七十一","71.mp3"],
  ["七十二","72.mp3"],
  ["七十三","73.mp3"],
  ["七十四","74.mp3"],
  ["七十五","75.mp3"],
  ["七十六","76.mp3"],
  ["七十七","77.mp3"],
  ["七十八","78.mp3"],
  ["七十九","79.mp3"],
  ["八十","80.mp3"],
  ["八十一","81.mp3"],
  ["八十二","82.mp3"],
  ["八十三","83.mp3"],
  ["八十四","84.mp3"],
  ["八十五","85.mp3"],
  ["八十六","86.mp3"],
  ["八十七","87.mp3"],
  ["八十八","88.mp3"],
  ["八十九","89.mp3"],
  ["九十","90.mp3"],
  ["九十一","91.mp3"],
  ["九十二","92.mp3"],
  ["九十三","93.mp3"],
  ["九十四","94.mp3"],
  ["九十五","95.mp3"],
  ["九十六","96.mp3"],
  ["九十七","97.mp3"],
  ["九十八","98.mp3"],
  ["九十九","99.mp3"],
]

# The Signal INT, to stop exeution gracefully.
Signal.trap(:INT) do
  puts "\nThank you! And Good Bye!"
  exit 0
end


# Count:
 
if 1 == format
  sound_dir = File.join(File.dirname(File.expand_path(__FILE__)), 'sound')
  counts.each do |han,sound|
    file = File.join(sound_dir,sound)
    puts "#{han}"
    system("mpv #{file}", out: File::NULL, err: File::NULL)
    sleep(pause)
  end
end

if 2 == format
  sound_dir = File.join(File.dirname(File.expand_path(__FILE__)), 'sound')
  raise "#{path} does not exts" if ! File.exist?(path)
  counts.each do |han,sound|
    file = File.join(sound_dir,sound)
    puts "#{han} #{hanzi_repeat}"
    system("mpv --no-video #{file}", out: File::NULL, err: File::NULL)
    sleep(1)
    system("mpv --no-video #{path}", out: File::NULL, err: File::NULL)
    sleep(pause)
  end
end
