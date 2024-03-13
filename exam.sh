#1
mkdir test

#2
cp -r code test/
#3
cat code/14.c
#4
cd test/code
i=0
while [ ${i} -le 15 ]
do
	gcc -c ${i}.c -o ${i}.o
	i=$(($i+1))
done
#5
gcc *.o -o ../hello
#6
cd ../
./hello 2> err.txt
#7
mv err.txt ../
#8
cd ../
chmod a=rw-r-xr-x err.txt
#9
num=$#
n=2
if (( $num == 0))
then
	n=2
elif (( "$num" == 1 ))
then
	n=$((1+$1))
elif (( "$num" -eq 2 ))
then
	n=$(($1+$2))
fi
sudo sed -n "${n}p" err.txt >&2
