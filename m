Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LxldH-0001z0-K9
	for mharc-grub-devel@gnu.org; Sat, 25 Apr 2009 13:25:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LxldF-0001yY-Nf
	for grub-devel@gnu.org; Sat, 25 Apr 2009 13:25:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LxldB-0001xe-3i
	for grub-devel@gnu.org; Sat, 25 Apr 2009 13:25:41 -0400
Received: from [199.232.76.173] (port=37935 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LxldA-0001xb-Ut
	for grub-devel@gnu.org; Sat, 25 Apr 2009 13:25:36 -0400
Received: from elasmtp-mealy.atl.sa.earthlink.net ([209.86.89.69]:54129)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LxldA-0002um-Md
	for grub-devel@gnu.org; Sat, 25 Apr 2009 13:25:36 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-mealy.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LxldA-0002Pu-9o
	for grub-devel@gnu.org; Sat, 25 Apr 2009 13:25:36 -0400
Message-ID: <49F347E2.6060903@earthlink.net>
Date: Sat, 25 Apr 2009 13:26:58 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: Grub2 Development <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd48dfadbac7402b447048c30fa29e8eb2f8a8438e0f32a48e08350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Faulty grub-mkdevicemap file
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
X-List-Received-Date: Sat, 25 Apr 2009 17:25:42 -0000

BandiPat writes:
 > Oh, has anyone experienced any problems with grub-mkdevicemap when 
installing Grub2 or updating?  I had one user complain about it 
segfaulting on his machine, but I've not seen any problems.  This is 
with svn2137.
---------------
Andreas wrote:
I'm experiencing also problems using it, but it's not segfaulting. Using 
a svn2130 build grub-mkdevicemap --no-floppy create a device.map with 
proper content like this:
(hd0) /dev/sda
But a svn2137 build (exactly the same BandiPat uses) creates this 
content, which might not be wrong, but at least the most important part 
my HDD is missing:
(fd0) (null)

Probably this problem was introduced by revision 2133 and obviously 
wasn't fixed in rev 2134 - 2137 and in 2138 - 2140 I can see nothing 
which might fix this.

It would be great if somebody could have a look what could cause this 
problem. Maybe davem as the author of that revision.
If you need any additional information give me a yell and I'll try my 
best to provide it.
==============

Decided to start a new topic more fitting to this problem.  Sorry for 
what looks like a double posting.

I just tested on one machine, running grub-mkdevicemap -v from the 
shell, which resulted in a segfault and blank device.map file in /boot/grub!

Looks like some bug was introduced after svn2130 in the file.

Thanks devs for your attention to this one.

Pat


