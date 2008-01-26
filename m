Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIuQp-000766-R3
	for mharc-grub-devel@gnu.org; Sat, 26 Jan 2008 18:27:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIuQn-00074y-Cw
	for grub-devel@gnu.org; Sat, 26 Jan 2008 18:27:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIuQl-00074K-QN
	for grub-devel@gnu.org; Sat, 26 Jan 2008 18:27:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIuQl-00074H-NO
	for grub-devel@gnu.org; Sat, 26 Jan 2008 18:27:23 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JIuQl-0006jh-Hf
	for grub-devel@gnu.org; Sat, 26 Jan 2008 18:27:23 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 26 Jan 2008 18:27:22 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sat, 26 Jan 2008
	18:27:22 -0500
Message-ID: <20080126182722.5igh2tnxewwooo0c@webmail.spamcop.net>
Date: Sat, 26 Jan 2008 18:27:22 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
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
Subject: PowerPC patches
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
X-List-Received-Date: Sat, 26 Jan 2008 23:27:25 -0000

Hello!

I'm going to send the remaining patches for PowerPC to the list.  I =20
don't want to spend more time on it, and I don't want to sit on those =20
patches.  If any of them are good, I'll apply then.  If not, somebody =20
could fix them later.  I don't want to spend more time on them.

I added completely untested CHRP support to grub-mkrescue and updated =20
the copyright.  I don't want to add PREP support blindly, without =20
hardware to test it on.  Besides, PREP would probably need serial =20
console.

Open Hack'Ware used as the firmware by QEMU on PowerPC lacks =20
/memory/available.  I don't know what Linux does to find the memory, =20
but it fails to boot anyway when loaded from GRUB under qemu.  I think =20
either /memory/available should be implemented in Open Hack'Ware or =20
qemu should switch to another Openfirmware implementation.

Anyway, I made a patch that allocates memory between 3Mb and 4Mb.  =20
That's what yaboot would do.  Actually, yaboot would scan for a 1Mb =20
chunk from 3Mb to 16Mb, but it's an overkill for a simple hack.

Finally, I made a patch that restores a gap between the end of the =20
core code and the beginning of the modules in the image created by =20
grub-mkimage.  I realize that making the resulting image a valid ELF =20
file would likely achieve the same goal, but I don't have time for that.

--=20
Regards,
Pavel Roskin


