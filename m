Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JehYv-0006yI-Aj
	for mharc-grub-devel@gnu.org; Wed, 26 Mar 2008 22:09:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JehYt-0006xP-Jv
	for grub-devel@gnu.org; Wed, 26 Mar 2008 22:09:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JehYs-0006wm-QQ
	for grub-devel@gnu.org; Wed, 26 Mar 2008 22:09:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JehYs-0006wd-Ik
	for grub-devel@gnu.org; Wed, 26 Mar 2008 22:09:50 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JehYs-0006zj-51
	for grub-devel@gnu.org; Wed, 26 Mar 2008 22:09:50 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 26 Mar 2008 22:09:49 -0400
Received: from pool-96-227-100-231.phlapa.east.verizon.net
	(pool-96-227-100-231.phlapa.east.verizon.net [96.227.100.231]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 26 Mar 2008
	22:09:48 -0400
Message-ID: <20080326220948.xw0fmregqocog0s0@webmail.spamcop.net>
Date: Wed, 26 Mar 2008 22:09:48 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Native CD test results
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
X-List-Received-Date: Thu, 27 Mar 2008 02:09:51 -0000

Hello!

I was installing Fedora 9 Beta on several systems and used that =20
opportunity to test current GRUB as well.  I've found several issues, =20
and it's easier for me to put them into one message, so that it's a =20
single story, but please feel free to change subject to discuss =20
particular issues.

I remastered the network install CD to use GRUB.  To do that, I =20
extracted the disk contents to a separate directory, added =20
/boot/grub/grub.cfg to it.  I tried to emulate all functionality =20
present in the isolinux menu.

It turned out that the splash image called isolinux/splash.jpg is =20
actually a png file.  What's worse, GRUB won't use it because it's not =20
8-bit:

$ identify splash.jpg
splash.jpg PNG 640x480 640x480+0+0 DirectClass 16-bit 436.441kb

If we want to support fancy Fedora logos with their subtle color =20
changes across the screen, we may need to support 16-bit PNG images.  =20
I ended up converting that file to tga (which is always 8-bit), but I =20
see now that converting to 8-bit PNG would work too.  My monitors are =20
not to good to see the difference, but some designers won't =20
compromise, I'm afraid.  While at that, It would be great to support =20
XPM as well, as it's used in the patched GRUB 1 installed by Fedora.

To make the CD image, I used grub-mkrescue with the --overlay option.  =20
I tested the image on several machines, and it would boot with only =20
one exception.  One rather old system with a Syntax SV266A motherboard =20
and 800 MHz AMD Duron would hang while showing "Welcome to GRUB!"  =20
That system is also unique for having 3 IDE CD drives (2 CD-RWs and =20
one DVD+-RW), and GRUB would hang regardless of which drive the CD is =20
in.

Other systems would boot.  Older systems were showing large drive =20
numbers for the CD, like hd37 or hd59 (I don't remember exact =20
numbers), whereas newer systems would show the CD as hd2.

I was surprised to see that "ls" would not show partitions on the hard =20
drives.  It turns out the "pc" module wasn't loaded.  Perhaps it =20
should be preloaded, or maybe it would be autoloaded when a PC style =20
partition table is detected.

Once I had Fedora 9 installed, I tried to install the latest GRUB on =20
it.  But I would get a strange message: "Warning: syntax error =20
(missing slash) in `'"

It turned out that grub_parse_color_name_pair() was called from =20
normal/menu.c, which didn't know a prototype for that function.  Even =20
though NULL was passed as the "name" argument, =20
grub_parse_color_name_pair() would see some non-zero value.  Adding =20
the declaration to normal.h fixed the problem.

It's a 32-bit system (AMD 1.1 GHz) running 32-bit Fedora, and I'm =20
surprised that lack of declaration caused such problem when no floats =20
or 64-bit integers were involved.  It's probably a bug in gcc 4.3.0 =20
since it's essentially a silent change in the calling convention for =20
the most popular architecture.  But it's a bug I like to have, as it =20
forces us to pay attention to function declarations.  This would be =20
much more important on 64-bit systems, such as IA-64.

Perhaps we should enable more warnings.  Also, it would be great to =20
make the build system less noisy by default, so that the warnings =20
stand out as they should.  And I'd like to be able to check GRUB with =20
sparse one day.

--=20
Regards,
Pavel Roskin


