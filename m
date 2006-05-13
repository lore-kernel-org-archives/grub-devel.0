Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Femfw-0001IL-J4
	for mharc-grub-devel@gnu.org; Sat, 13 May 2006 01:28:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Femfu-0001I1-HG
	for grub-devel@gnu.org; Sat, 13 May 2006 01:28:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Femfs-0001Hh-37
	for grub-devel@gnu.org; Sat, 13 May 2006 01:28:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Femfr-0001He-U6
	for grub-devel@gnu.org; Sat, 13 May 2006 01:28:19 -0400
Received: from [212.27.42.35] (helo=smtp5-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Femhl-0005hA-9F
	for grub-devel@gnu.org; Sat, 13 May 2006 01:30:17 -0400
Received: from yoda (std93-4-82-229-216-106.fbx.proxad.net [82.229.216.106])
	by smtp5-g19.free.fr (Postfix) with ESMTP id 813AA253C5
	for <grub-devel@gnu.org>; Sat, 13 May 2006 07:28:15 +0200 (CEST)
From: =?iso-8859-1?Q?Eric_Salom=E9?= <esalome@ctx.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Sat, 13 May 2006 07:28:13 +0200
Message-ID: <000f01c6764e$090c1030$0b00a8c0@yoda>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.2627
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.2869
In-Reply-To: <20060512132007.GA88582@meta.morph.sk>
Importance: Normal
Subject: RE : Debugging GRUB2 with GDB and QEMU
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
X-List-Received-Date: Sat, 13 May 2006 05:28:22 -0000

Hi Lubomir,

Thanks for the scripts. It is just what I was looking for.
Meanwhile, since my last email, I have done something foolish.=20
I've coded in grub's sources just the same algorithm you provide but
I've clumbered the sources with new functions those purpose is only for
debugging while you are doing all the job outside of the sources, and
one might think it's better the way you do.

1) Got Ruby and change the makefiles just the way you do to get .elf
files with debugging info. (I've setup for a different extension but
I'll change for .elf)

2) Added a very few lines to grub_load_segments() to get the name of the
section along with its load address in mod->segment.
(You might want that to get ride of the readelf and perl script)

3) Build in a buffer, during build_load_core() and grub_load_segments()
processing, the string=20
"filename.elf load_addr -s .text 0x23888 ... "
print it on the screen with grub_dprintf.

4) Call a function with that string argument to be caught by a .gdbinit
script to launch the add-symbol-file command before the call to
(mod->init(mod)).

I first thought I could just get along with add-symbol-file command to
gdb, but I was frustrated I could not set breakpoint ahead of time and
then have it resolved when the module is loaded .... I was in the mood
of doing C development so I've been overkilling again :
Before I even finished the .gdbinit script, I've changed my mind and
done "one" step further :=20

5) Added the "filename.elf -s .text 0x23234 ... " to the list of
link_maps maintained by ld.so (actually ld.so complains a little but
I'll fix that later) and do the call to _ld_debug_state() to generate a
shlib event in gdb.

6) Changed the solib-svr4.c in gdb 6.1 so that it can handle loading ELF
file with instructions to load each segment separately at the right
place.

So I am running with a modified gdb that understand grub's way of
loading modules on the fly.

If you think it can be of general interest, we can start from here to
define a GDB interface to Grub 2. Otherwise, I'll use Ludomir external
scripts since I don't want to maintain separate source files from the
official delivery.

Note that if we change somewhat the way grub load modules and allocate
first the memory to contain all the segments, lying right one after
another in memory, we won't have to change gdb anymore (step 6).

Best regards,

_________________________________________
Eric Salom=E9 - Paris, France






