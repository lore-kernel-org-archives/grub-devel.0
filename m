Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKmVm-0002HC-O3
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 22:24:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKmVl-0002GI-Gu
	for grub-devel@gnu.org; Thu, 31 Jan 2008 22:24:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKmVh-0002CL-4C
	for grub-devel@gnu.org; Thu, 31 Jan 2008 22:24:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKmVg-0002CC-Uv
	for grub-devel@gnu.org; Thu, 31 Jan 2008 22:24:13 -0500
Received: from spamproxy.conntrust.com ([200.162.222.11]
	helo=srv001.conntrust.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gilberto@sistemafenix.com.br>) id 1JKmVg-0006O4-GQ
	for grub-devel@gnu.org; Thu, 31 Jan 2008 22:24:12 -0500
Received: (qmail 19623 invoked by uid 514); 1 Feb 2008 01:23:53 -0200
Received: from 127.0.0.1 by srv001.conntrust.com (envelope-from
	<gilberto@sistemafenix.com.br>,
	uid 512) with qmail-scanner-1.25-st-qms 
	(clamdscan: 0.91.2/5629. spamassassin: 3.2.3. perlscan: 1.25-st-qms. 
	Clear:RC:1(127.0.0.1):. 
	Processed in 0.341976 secs); 01 Feb 2008 03:23:53 -0000
X-Antivirus-MYDOMAIN-Mail-From: gilberto@sistemafenix.com.br via
	srv001.conntrust.com
X-Antivirus-MYDOMAIN: 1.25-st-qms (Clear:RC:1(127.0.0.1):. Processed in
	0.341976 secs Process 19616)
Received: from unknown (HELO webmail.sistemafenix.com.br)
	(gilberto@sistemafenix.com.br@127.0.0.1)
	by srv001.conntrust.com with SMTP; 1 Feb 2008 01:23:52 -0200
Received: from 201.21.145.69
	(SquirrelMail authenticated user gilberto@sistemafenix.com.br)
	by webmail.sistemafenix.com.br with HTTP;
	Fri, 1 Feb 2008 01:23:52 -0200 (BRST)
Message-ID: <60931.201.21.145.69.1201836232.squirrel@webmail.sistemafenix.com.br>
Date: Fri, 1 Feb 2008 01:23:52 -0200 (BRST)
From: gilberto@sistemafenix.com.br
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.5
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
X-Priority: 3 (Normal)
Importance: Normal
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: rmh@aybabtu.com
Subject: Re: Gilberto -Problem Grub2 compilation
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
X-List-Received-Date: Fri, 01 Feb 2008 03:24:17 -0000

Hi, I compiled with you teached. Compiltation is ok. But I have many
problems with installation of the grub2.The grub say unknow system file
problem with --modules I put --module ext2 and create the grub in my first
time. But didn't find the grub.cfg look like only grub-rescue em picture.
and now???

Because this I have been tring make others compilation, but I had problems.

libncurses5
The following NEW packages will be installed:
  libncurses5-dev
The following NEW packages will be installed:
  liblzo2-dev
 autoconf
 libzlo-dev
 bison



I have been instaling the packages above.
./configure pass
onfig.status: creating Makefile
config.status: creating gensymlist.sh
config.status: creating genkernsyms.sh
config.status: creating stamp-h
config.status: creating config.h
config.status: linking ./include/grub/i386 to include/grub/cpu
config.status: linking ./include/grub/i386/pc to include/grub/machine
root@fenix:/home/fenix/grub-1.95#

make
root@fenix:/home/fenix/grub-1.95# make
gcc -Iutil/i386/pc -I./util/i386/pc -I. -Iinclude -I./include -Wall -W
-DGRUB_LIBDIR=\"/usr/local/lib/grub/i386-pc\" -g -O2 -DGRUB_UTIL=1  -MD -c
-o grub_mkimage-util_i386_pc_grub_mkimage.o util/i386/pc/grub-mkimage.c
gcc -Iutil -I./util -I. -Iinclude -I./include -Wall -W
-DGRUB_LIBDIR=\"/usr/local/lib/grub/i386-pc\" -g -O2 -DGRUB_UTIL=1  -MD -c
-o grub_mkimage-util_misc.o util/misc.c
gcc -Iutil -I./util -I. -Iinclude -I./include -Wall -W
-DGRUB_LIBDIR=\"/usr/local/lib/grub/i386-pc\" -g -O2 -DGRUB_UTIL=1  -MD -c
-o grub_mkimage-util_resolve.o util/resolve.c
gcc -o grub-mkimage grub_mkimage-util_i386_pc_grub_mkimage.o
grub_mkimage-util_misc.o grub_mkimage-util_resolve.o  -llzo2
gcc -Iutil/i386/pc -I./util/i386/pc -I. -Iinclude -I./include -Wall -W
-DGRUB_LIBDIR=\"/usr/local/lib/grub/i386-pc\" -g -O2 -DGRUB_UTIL=1  -MD -c
-o grub_setup-util_i386_pc_grub_setup.o util/i386/pc/grub-setup.c
util/i386/pc/grub-setup.c: In function 'setup':
util/i386/pc/grub-setup.c:102: warning: 'root_dev' may be used
uninitialized in this function
make: *** No rule to make target `/usr/include/asm-i486/errno.h', needed
by `grub_setup-util_i386_pc_biosdisk.o'.  Stop.
root@fenix:/home/fenix/grub-1.95#

well I can compile one time, bet had problems with modules-- in grub
because this I make update in gcc and now I have problems, please see
above.

Regards

Gilberto




> On Thu, Jan 31, 2008 at 10:13:18PM -0200, gilberto@sistemafenix.com.br
> wrote:
>> People already can resolv the problem with compilatin. I only need
>> libncurses5-dev
>
> Does it work now?
>
> Anyway, you don't have to build with --enable-grub-emu, that's an optional
> feature.
>
> --
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call… if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>




