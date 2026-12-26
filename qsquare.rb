#!/usr/bin/env ruby


# It is logic Protoype for the GUI. The Idea 25 numbers in XX format (from 10
# till 99). The square is randomly filled and 3 numbers are sounded in
# Mandarin.
#
# Further need to type number separated by a whitespace.
#
#
# Ok. Write log into the square log.
intr = 10..99
a,b,c = rand(intr), rand(intr), rand(intr)
puts "Type what you hear (no order) separated by a space, like: #{a} #{b} #{c}"
puts "Quit: Ctrl+D"


counts = [
  ["十","10.mp3","10"],
  ["十一","11.mp3","11"],
  ["十二","12.mp3","12"],
  ["十三","13.mp3","13"],
  ["十四","14.mp3","14"],
  ["十五","15.mp3","15"],
  ["十六","16.mp3","16"],
  ["十七","17.mp3","17"],
  ["十八","18.mp3","18"],
  ["十九","19.mp3","19"],
  ["二十","20.mp3","20"],
  ["二十一","21.mp3","21"],
  ["二十二","22.mp3","22"],
  ["二十三","23.mp3","23"],
  ["二十四","24.mp3","24"],
  ["二十五","25.mp3","25"],
  ["二十六","26.mp3","26"],
  ["二十七","27.mp3","27"],
  ["二十八","28.mp3","28"],
  ["二十九","29.mp3","29"],
  ["三十","30.mp3","30"],
  ["三十一","31.mp3","31"],
  ["三十二","32.mp3","32"],
  ["三十三","33.mp3","33"],
  ["三十四","34.mp3","34"],
  ["三十五","35.mp3","35"],
  ["三十六","36.mp3","36"],
  ["三十七","37.mp3","37"],
  ["三十八","38.mp3","38"],
  ["三十九","39.mp3","39"],
  ["四十","40.mp3","40"],
  ["四十一","41.mp3","41"],
  ["四十二","42.mp3","42"],
  ["四十三","43.mp3","43"],
  ["四十四","44.mp3","44"],
  ["四十五","45.mp3","45"],
  ["四十六","46.mp3","46"],
  ["四十七","47.mp3","47"],
  ["四十八","48.mp3","48"],
  ["四十九","49.mp3","49"],
  ["五十","50.mp3","50"],
  ["五十一","51.mp3","51"],
  ["五十二","52.mp3","52"],
  ["五十三","53.mp3","53"],
  ["五十四","54.mp3","54"],
  ["五十五","55.mp3","55"],
  ["五十六","56.mp3","56"],
  ["五十七","57.mp3","57"],
  ["五十八","58.mp3","58"],
  ["五十九","59.mp3","59"],
  ["六十","60.mp3","60"],
  ["六十一","61.mp3","61"],
  ["六十二","62.mp3","62"],
  ["六十三","63.mp3","63"],
  ["六十四","64.mp3","64"],
  ["六十五","65.mp3","65"],
  ["六十六","66.mp3","66"],
  ["六十七","67.mp3","67"],
  ["六十八","68.mp3","68"],
  ["六十九","69.mp3","69"],
  ["七十","70.mp3","70"],
  ["七十一","71.mp3","71"],
  ["七十二","72.mp3","72"],
  ["七十三","73.mp3","73"],
  ["七十四","74.mp3","74"],
  ["七十五","75.mp3","75"],
  ["七十六","76.mp3","76"],
  ["七十七","77.mp3","77"],
  ["七十八","78.mp3","78"],
  ["七十九","79.mp3","79"],
  ["八十","80.mp3","80"],
  ["八十一","81.mp3","81"],
  ["八十二","82.mp3","82"],
  ["八十三","83.mp3","83"],
  ["八十四","84.mp3","84"],
  ["八十五","85.mp3","85"],
  ["八十六","86.mp3","86"],
  ["八十七","87.mp3","87"],
  ["八十八","88.mp3","88"],
  ["八十九","89.mp3","89"],
  ["九十","90.mp3","90"],
  ["九十一","91.mp3","91"],
  ["九十二","92.mp3","92"],
  ["九十三","93.mp3","93"],
  ["九十四","94.mp3","94"],
  ["九十五","95.mp3","95"],
  ["九十六","96.mp3","96"],
  ["九十七","97.mp3","97"],
  ["九十八","98.mp3","98"],
  ["九十九","99.mp3","99"],
]

# Generate shuffled array.
def get_matrix(all_nums, side_size)
  all_nums.shuffle[0...(side_size**2)].each_slice(side_size).to_a
end

# Print the array
def print_the_beauty(nums)
  nums.each do |row|
    puts row.map{|x| x[2]}.map(&:to_s).join("\t")
  end
end

# Give me the answers
def answers_set(nums,amount)
  nums.flatten(1).shuffle[0...amount]
end
def play_the_sounds(nums)
  sound_dir = File.join(File.dirname(File.expand_path(__FILE__)), 'sound')
  raise "#{sound_dir} does not exts" if ! File.exist?(sound_dir)
  nums.each_with_index do |(h,s,n), i|
    file = File.join(sound_dir,s)
    system("mpv #{file}", out: File::NULL, err: File::NULL)
    sleep(1) if i != (nums.size - 1)
  end
end

# The Signal INT, to stop exeution gracefully.
Signal.trap(:INT) do
  puts "\nThank you! And Good Bye!"
  exit 0
end

def answer_analize(qsts, answer)
  ans_digits = answer.strip.split(" ")
  result = [?*,?*,?*]
  ans_digits.each do |x|
    qsts.each_with_index do |qu, i|
      if qu[2] == x 
        result[i] = qu[0]
      end
    end
  end
  
  return result.join(" ")
end


def log(str)
  file_name = File.dirname(File.expand_path(__FILE__)) + "/squarelog.txt"
  File.write(file_name, str+"\n", mode: "a")
end

index = 1
while true
  nums = get_matrix(counts, 5)
  puts "#{index}."
  index += 1
  print_the_beauty(nums)
  questions = answers_set(nums, 3)
  timestamp = Time.now.strftime("%Y-%m-%d %a %H:%M")
  log("#{timestamp} Q: #{questions.map(&:last).join(?,)}")
  rpts = 0
  while true
    play_the_sounds(questions)
    puts "* * *; r - repeat, ^D - quit";
    answer = gets
    if /r/ === answer
      rpts += 1
      next
    end
    exit if answer.nil?
    format = /\s*\d{2} \d{2} \d{2}\s*/
    if !(format === answer)
      puts "incorrect format, must be like: 22 33 44"
    else
      results = answer_analize(questions, answer)
      puts results
      timestamp = Time.now.strftime("%Y-%m-%d %a %H:%M")
      log("#{timestamp} A: #{results} r: #{rpts}")
      answer = gets
      rpts = 0
      exit if answer.nil?
      break
    end
  end
end

