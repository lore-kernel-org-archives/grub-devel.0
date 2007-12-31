Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9FZ8-0002f5-Iy
	for mharc-grub-devel@gnu.org; Mon, 31 Dec 2007 03:00:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9FZ7-0002ey-7K
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:00:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9FZ5-0002ei-Rp
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:00:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9FZ5-0002ef-KO
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:00:03 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1J9FZ4-00034n-U8
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:00:03 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1J9FZ4-0002V2-5n
	for grub-devel@gnu.org; Mon, 31 Dec 2007 03:00:02 -0500
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 31 Dec 2007 02:59:59 -0500
Received: from pool-71-175-122-139.phlapa.east.verizon.net
	(pool-71-175-122-139.phlapa.east.verizon.net [71.175.122.139]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 31 Dec 2007
	02:59:59 -0500
Message-ID: <20071231025959.bl1lmk1q0wwosgg4@webmail.spamcop.net>
Date: Mon, 31 Dec 2007 02:59:59 -0500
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
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Treating .old Linux kernels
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
X-List-Received-Date: Mon, 31 Dec 2007 08:00:05 -0000

Hello!

I have adjusted grub-update to pick up initrd on Fedora.  Fedora uses =20
different filenames.  The version goes before ".img", not after, e.g. =20
initrd-2.6.24-rc3.img

I'd like to get an opinion on treating old kernels.  If the kernel is =20
installed and there is already a kernel with the same version, the =20
original kernel is renamed by adding ".old" to the filename.  The old =20
initrd is not preserved.

Currently, grub-update (more specifically, util/grub.d/10_linux.in) =20
treats ".old" as part of the kernel version, so it fails to find the =20
correspondent initrd.  Therefore, an entry is created without initrd.  =20
In case of Fedora, it won't boot unless the device files are present =20
on the root filesystem under /dev (they need to be copied).

I think ".old" kernels don't need to be in the menu. The existing =20
entry can be edited to use the old kernel if the new kernel fails to =20
boot.  It's not a normal situation, it's an emergence, and it's where =20
GTUB shines.  Another approach would be to use the new initrd if the =20
old initrd is not found.  Leaving things as is would be misleading, =20
because the old kernel would fail to boot on many systems, leaving a =20
wrong impression of safety.

Thus, I see such options:

1) Don't add old kernels to the menu

2) Keep adding old kernels to the menu, but try harder to find the =20
suitable initrd for them.

--=20
Regards,
Pavel Roskin


