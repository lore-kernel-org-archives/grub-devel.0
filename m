Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GRuMF-0008HR-TN
	for mharc-grub-devel@gnu.org; Mon, 25 Sep 2006 13:35:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GRuME-0008H8-6F
	for grub-devel@gnu.org; Mon, 25 Sep 2006 13:35:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GRuMD-0008Gk-Gz
	for grub-devel@gnu.org; Mon, 25 Sep 2006 13:35:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GRuMD-0008Gh-DQ
	for grub-devel@gnu.org; Mon, 25 Sep 2006 13:35:05 -0400
Received: from [64.40.101.174] (helo=cyrand.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1GRuQf-0005lz-IA
	for grub-devel@gnu.org; Mon, 25 Sep 2006 13:39:41 -0400
Received: (qmail 32388 invoked from network); 25 Sep 2006 10:48:30 -0700
Received: from softdnserror (HELO ?192.168.1.20?) (82.247.14.149)
	by cyrand.com with (RC4-MD5 encrypted) SMTP; 25 Sep 2006 10:48:30 -0700
From: Gabriel Labelle <glabelle@optimized.org>
To: grub-devel@gnu.org
Content-Type: text/plain
Date: Mon, 25 Sep 2006 19:34:45 +0200
Message-Id: <1159205685.31046.15.camel@macbook>
Mime-Version: 1.0
X-Mailer: Evolution 2.8.0 
Content-Transfer-Encoding: 7bit
Subject: Booting Mac OS X with GRUB 0.97 on x86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Sep 2006 17:35:06 -0000

Hello,

I know this might not be the place to ask about problem related to GRUB
legacy but I didn't know where else to look for help.

I have tree 4 partitions my MacBook:

$ sudo parted /dev/sda
GNU Parted 1.7.1
Using /dev/sda
Welcome to GNU Parted! Type 'help' to view a list of commands.
(parted)
print                                                            

Disk /dev/sda: 80.0GB
Sector size (logical/physical): 512B/512B
Partition Table: msdos

Number  Start   End     Size    Type     File system  Flags
 1      32.3kB  5503MB  5503MB  primary  ext3              
 2      5503MB  68.1GB  62.6GB  primary  ext3              
 3      68.1GB  79.9GB  11.8GB  primary  hfs+         boot 
 4      79.9GB  80.0GB  132MB   primary  linux-swap        

So, to make a short story I dd the hfs+ partition and installed Ubuntu
after converting the partition type to MS-DOS, and then dd the hfs+
partition back to /dev/sda3. I'm now able to mount it and read its
content from within Ubuntu.

But I would like to boot it using GRUB when needed (if possible). So I
configured my /boot/grub/menu.lst file like this:

title           Mac OS X
root            (hd0,2)
chainloader     +1

But I get the Error 13: Invalid or unsupported executable format.

Any idea about how I could make this happen? Many thanks for your time
and help.

-- 
Gabriel Labelle <glabelle@optimized.org>



