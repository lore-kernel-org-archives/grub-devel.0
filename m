Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OTfiS-00016h-AX
	for mharc-grub-devel@gnu.org; Tue, 29 Jun 2010 14:39:28 -0400
Received: from [140.186.70.92] (port=38355 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OTfiN-00014S-TC
	for grub-devel@gnu.org; Tue, 29 Jun 2010 14:39:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <Elliott@hp.com>) id 1OTfiM-0008Gp-8i
	for grub-devel@gnu.org; Tue, 29 Jun 2010 14:39:23 -0400
Received: from g4t0016.houston.hp.com ([15.201.24.19]:29921)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <Elliott@hp.com>) id 1OTfiM-0008Gd-3z
	for grub-devel@gnu.org; Tue, 29 Jun 2010 14:39:22 -0400
Received: from G3W0630.americas.hpqcorp.net (g3w0630.americas.hpqcorp.net
	[16.233.58.74]) (using TLSv1 with cipher RC4-MD5 (128/128 bits))
	(No client certificate requested)
	by g4t0016.houston.hp.com (Postfix) with ESMTPS id 74ECF1441D
	for <grub-devel@gnu.org>; Tue, 29 Jun 2010 18:39:20 +0000 (UTC)
Received: from G3W0058.americas.hpqcorp.net (16.232.1.3) by
	G3W0630.americas.hpqcorp.net (16.233.58.74) with Microsoft SMTP Server
	(TLS) id 8.2.176.0; Tue, 29 Jun 2010 18:37:32 +0000
Received: from GVW1095EXB.americas.hpqcorp.net ([16.234.97.238]) by
	G3W0058.americas.hpqcorp.net ([16.232.1.3]) with mapi; Tue, 29 Jun 2010
	18:37:31 +0000
From: "Elliott, Robert (Server Storage)" <Elliott@hp.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Date: Tue, 29 Jun 2010 18:37:29 +0000
Thread-Topic: grub2 and hybrid MBR booting
Thread-Index: AcsXuiDqfelFkO74TVaPfNfUr8AFRQ==
Message-ID: <63A4C2F2B04E2948B033568534F6C9C578E3D737EE@GVW1095EXB.americas.hpqcorp.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-cr-hashedpuzzle: wn0= zRw= B8So CHr5 DI8F FGTF F7zk GuxU G92g HYCq ILB9
	ItfI JWZz JXBQ J9+c
	LbGR; 1; ZwByAHUAYgAtAGQAZQB2AGUAbABAAGcAbgB1AC4AbwByAGcA; Sosha1_v1; 7;
	{603077D5-7A6D-42DF-B7AA-C5AC0D1EDF6A};
	ZQBsAGwAaQBvAHQAdABAAGgAcAAuAGMAbwBtAA==; Tue,
	29 Jun 2010 18:37:29 GMT;
	ZwByAHUAYgAyACAAYQBuAGQAIABoAHkAYgByAGkAZAAgAE0AQgBSACAAYgBvAG8AdABpAG4AZwA=
x-cr-puzzleid: {603077D5-7A6D-42DF-B7AA-C5AC0D1EDF6A}
acceptlanguage: en-US
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: grub2 and hybrid MBR booting
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Jun 2010 18:39:25 -0000

I successfully ran ubuntu 10.04 (which uses grub2) on a 4 TB drive=20
(presented by a RAID controller) on a system with legacy BIOS.=A0 The=20
drive got partitioned as GPT; a BIOS boot partition was installed;=20
and grub stage 1 contains the 8-byte LBA of the BIOS boot partition=20
hardcoded into its 440 bytes of x86 boot code, so it can load the=20
code in that BIOS boot partition.

That works pretty well, but requires any program that moves the BIOS=20
boot partition to know that grub is pointing to it and also adjust=20
that 8-byte LBA value stored in LBA 0.

In the UEFI Working Group (which defines GPT) and the T13 (ATA) standards=20
bodies, we defined a slightly different method:=A0 the GPT partition record=
=20
now includes a Legacy BIOS Bootable bit that can be set for a partition=20
like the BIOS boot partition, and the x86 boot code in LBA 0 can search=20
through the GPT partition table for a partition with that bit set to 1=20
(rather than contain a hardcoded LBA).=A0 The algorithm is documented in=20
T13 EDD-4 revision 2 and later (see
http://t13.org/Documents/MinutesDefault.aspx?DocumentType=3D4&DocumentStage=
=3D1).

Would grub2 consider switching to that modified algorithm?

H Peter Anvin has implemented it in syslinux-4.00-pre48 (see
http://syslinux.zytor.com/wiki/index.php/The_Syslinux_Project).=A0The boot =
code=20
doesn't have enough room to verify the GPT CRC and perform all the possible=
=20
GPT verification checks, but it can definitely walk through the structure=20
and find the boot partition.


I got some initial offline replies from Colin Watson, who suggested=20
forwarding our thread to the list:

Colin:
> I'm just one GRUB 2 developer, but I'm certainly interested in things
> that improve standards-compliance and make things more reliable.  I like
> the look of this new scheme.

> Right now, the GRUB 2 boot code has no bytes free (well, it has eight
> bytes free upstream and no bytes free in Ubuntu, so I'm rather conscious
> of that).  I notice that syslinux uses a separate chunk of boot code for
> this new algorithm, so we could do that in GRUB 2 as well.

> Would you agree that the right way to decide whether to use the new boot
> code is to check whether the BIOS Boot Partition has the Legacy BIOS
> Bootable bit set?  I assume it was previously reserved and always 0.

RE: Correct.

> Do you know if anyone has contacted the GNU Parted developers about
> implementing support for this?  We'd need that in order to use it in
> Debian and Ubuntu, and I guess most other GNU/Linux distributions would
> need this too.  I can do this if nobody else has.

RE: H. Peter recently said he would bring it up with them. =20

Colin:
> The specification doesn't seem to say anything about what happens in the
> event of multiple partition entries having the Legacy BIOS Bootable bit
> set.  syslinux simply bails out with the error "Multiple active
> partitions".  Is this as envisioned by the standards bodies?

RE: No, more than partition could have the bit set to one.  I=20
envisioned the boot code starting with the first such partition, then=20
looping back to the next if there is an error reading from the=20
first partition.

---
Rob Elliott    HP ISS Platform Technology - Server Storage



