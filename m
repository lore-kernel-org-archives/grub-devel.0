Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JcFpl-0002Jh-Vs
	for mharc-grub-devel@gnu.org; Thu, 20 Mar 2008 04:09:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JcFpk-0002Jc-Ii
	for grub-devel@gnu.org; Thu, 20 Mar 2008 04:09:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JcFpj-0002JB-51
	for grub-devel@gnu.org; Thu, 20 Mar 2008 04:09:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JcFpi-0002J8-Vo
	for grub-devel@gnu.org; Thu, 20 Mar 2008 04:09:07 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JcFpi-000780-J3
	for grub-devel@gnu.org; Thu, 20 Mar 2008 04:09:06 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 20 Mar 2008 04:09:06 -0400
Received: from pool-96-227-21-83.phlapa.east.verizon.net
	(pool-96-227-21-83.phlapa.east.verizon.net [96.227.21.83]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 20 Mar 2008
	04:09:05 -0400
Message-ID: <20080320040905.9tndjqzqf4so880g@webmail.spamcop.net>
Date: Thu, 20 Mar 2008 04:09:05 -0400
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
Subject: Proposal for savedefault implementation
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
X-List-Received-Date: Thu, 20 Mar 2008 08:09:08 -0000

Hello!

I cannot promise I'll do the coding myself, but I've been thinking of =20
a safe approach to savedefault implementation, and I'd like to share =20
some of my thoughts.

GRUB should support only one kind of writing to the disk, namely =20
writing to one sector at a specified offset.  Even that is not =20
trivial, as we should try to support BIOS, openfirmware and ATA.  And =20
maybe we should try to support RAID at some point.

There should be a utility capable of creating a "blessed sector" where =20
GRUB would be allowed to write.  Choosing the location is up to that =20
utility and the user running it.  It could be a bootloader area of a =20
partition, a sector on the first track of the hard drive or a file on =20
the filesystem.

The utility must ensure that GRUB can write to that sector safely at =20
the boot time.  In particular, it should be indeed aligned at the =20
sector boundary, it should not be compressed or fragmented.  If it's =20
on RAID, the bootloader should know what to do.  Only GRUB and the =20
utility should ever write to that sector.  Using any other tools =20
should be discouraged.

What could be in the "blessed sector":

version of the utility that created it
minimal version of GRUB allowed to write
sector size
sector number on the drive
data length
modification time?
counter, which is incremented on write?
drives and sectors to write copies to?
settings, perhaps stored as 0-terminated strings in the format key=3Dvalue

GRUB should read the sector first, perhaps using the filesystem.  It =20
should check that its version is at least the required one.  Then it =20
should re-read the sector by the sector number.  The data should be =20
exactly the same.  That should allow writing by the sector number.

The command for writing should save variables from the environment.  =20
Likewise, reading from the file should copy variables to the =20
environment.

--=20
Regards,
Pavel Roskin


