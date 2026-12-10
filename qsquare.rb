#!/usr/bin/env ruby


# It is logic Protoype for the GUI. The Idea 25 numbers in XX format (from 10
# till 99). The square is randomly filled and 3 numbers are sounded in
# Mandarin.
#
# Further need to type number separated by a whitespace.
#
#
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

while true
  nums = get_matrix(counts, 5)
  print_the_beauty(nums)
  questions = answers_set(nums, 3)
  while true
    play_the_sounds(questions)
    puts "* * *; r - repeat, ^D - quit";
    answer = gets
    next if /r/ === answer
    exit if answer.nil?
    format = /\s*\d{2} \d{2} \d{2}\s*/
    if !(format === answer)
      puts "incorrect format, must be like: 22 33 44"
    else
      puts answer_analize(questions, answer)
      break
    end
  end
end

