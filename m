Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DFAMs-0000Ty-TY
	for mharc-grub-devel@gnu.org; Sat, 26 Mar 2005 07:26:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DFAMo-0000Sb-L4
	for grub-devel@gnu.org; Sat, 26 Mar 2005 07:26:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DFAMl-0000RL-4k
	for grub-devel@gnu.org; Sat, 26 Mar 2005 07:26:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DFAMk-0000RB-6c
	for grub-devel@gnu.org; Sat, 26 Mar 2005 07:26:10 -0500
Received: from [213.228.0.176] (helo=postfix4-2.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DFA6y-0001vd-Hn
	for grub-devel@gnu.org; Sat, 26 Mar 2005 07:09:52 -0500
Received: from imp6-q.free.fr (imp6-q.free.fr [212.27.42.6])
	by postfix4-2.free.fr (Postfix) with ESMTP id 9587B2EC974
	for <grub-devel@gnu.org>; Sat, 26 Mar 2005 13:09:51 +0100 (CET)
Received: by imp6-q.free.fr (Postfix, from userid 33)
	id 85ACD20D04; Sat, 26 Mar 2005 13:09:51 +0100 (MET)
Received: from m131.net81-67-132.noos.fr (m131.net81-67-132.noos.fr
	[81.67.132.131]) by imp6-q.free.fr (IMP) with HTTP 
	for <antoine.terrienne@imap.free.fr>; Sat, 26 Mar 2005 13:09:51 +0100
Message-ID: <1111838991.4245510f6e902@imp6-q.free.fr>
Date: Sat, 26 Mar 2005 13:09:51 +0100
From: Antoine Terrienne <antoine.terrienne@free.fr>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <74cfc9a471d7669b38b24a5a89f35538@free.fr>
	<200503232145.04398.okuji@enbug.org>
	<1111616923.4241ed9b706fe@imp5-q.free.fr>
	<200503260122.10488.okuji@enbug.org>
In-Reply-To: <200503260122.10488.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 81.67.132.131
Content-Transfer-Encoding: quoted-printable
Subject: Re: Grub2 on Mac OS X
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
X-List-Received-Date: Sat, 26 Mar 2005 12:26:16 -0000

Selon "Yoshinori K. Okuji" <okuji@enbug.org>:

> But you must still check if a pointer returned by malloc is aligned
> correctly.
>

Ok i'll make some checks to make it cleaner

>
> Necessary. It is not a big burden anyway.
>

Ok so I guess we should change the getopt method used by grub-mkimage to =
argp
too.

> > I found another glibc specific function : alloca. Used in cmain in
> > boot/powerpc/ieee1275/cmain.c. I repace it by declaring argv as an ar=
ray of
> > 64 elements : char *arg[64] (should be enouth ?). As the variables ar=
e
> > allocated in the stack just like alloca do it should work just the sa=
me.
>
> This kind of functions should be complemented by a library. Look at Gnu=
lib:
>
> http://www.gnu.org/software/gnulib/
>
> I think Gnulib contains argp as well.
>

Ok I'll look at this too

>
> I don't understand. Why is stdlib.h related to types?
>

Oop sory I mean stdint.h
Types like int32_t, uint32_t and intprt_t are defined from stdint.h


I try to send a new patch several times but it is too big for the mailing=
 list
size limit (100Kb) so I put it here :
http://antoine.terrienne.free.fr/grub2/grub2_on_macosx_20050326.patch

And the mail I sent with it :

Here is a new patch much cleaner (with -u).
Everything compiles now but I didn't test It yet. In fact I don't know ho=
w to
use and install grub2 on a drive. If you have and docs or info about inst=
alling
a binary to be open firmware bootable that could help me, thanks ;-)

The compilation is OK but this patch is still ugly : I left the getopt. I=
 add a
flag -DGRUB_HOST to make a distinction between the host and build parts. =
The
GRUB_HOST flag is only used in some specific powerpc include directories =
so it
shouldn't affect the i386 part. I also add a grub_machine_fini in
kern/powerpc/ieee1275/init.c needed by kern/loader.c. Right now
grub_machine_fini is empty but it should call for someting like
grub_console_fini (not present in powerpc part) and grub_ofdisk_fini (not
implemented). I left malloc as an alternative to memalign. As far as I lo=
ok in
the code memalign is used to align memory segment from elf files and ever=
y
usual cases in elf segments fits in the 16 byte alignment. So it should w=
ork
well for now waiting for a better implementation to support exotic segmen=
t
alignments.

Compilation and installation are OK. I get grub-emu grub-mkimage and ever=
y
modules in the share/grub/ directory and grub-mkimage can produce images.=
 Still
need test and improvements but it seems to work.


--
--
  ____
 /    \  / antoine.terrienne@free.fr
|  o o | - http://antoine.terrienne.free.fr
|   o  | \ #153026466
\  V V /
 \_/\_/


