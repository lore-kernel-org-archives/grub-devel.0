Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yhtni-0001Xs-UO
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2015 01:54:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33560)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Yhtng-0001XR-PE
	for grub-devel@gnu.org; Tue, 14 Apr 2015 01:54:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Yhtnd-0004Tz-I8
	for grub-devel@gnu.org; Tue, 14 Apr 2015 01:54:20 -0400
Received: from nk11p03mm-asmtp001.mac.com ([17.158.232.236]:54580)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Yhtnd-0004Tv-9r
	for grub-devel@gnu.org; Tue, 14 Apr 2015 01:54:17 -0400
Received: from nazgul.lan (187-89-235-80.dyn.estpak.ee [80.235.89.187])
	by nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NMS003ON8D8V240@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Tue, 14 Apr 2015 05:53:35 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-14_02:2015-04-10, 2015-04-14,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=2 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504140053
Content-type: text/plain; charset=utf-8
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
Subject: Re: [PATCH] zfs module update
From: Toomas Soome <tsoome@me.com>
In-reply-to: <20150414073415.3af557e5@opensuse.site>
Date: Tue, 14 Apr 2015 08:53:32 +0300
Content-transfer-encoding: quoted-printable
Message-id: <4B6D7EDB-AEAC-49F3-8A8E-F11031CEEE95@me.com>
References: <FCE85E9D-543B-4BAC-BAEE-8D86CF4C7ADD@me.com>
	<20150414073415.3af557e5@opensuse.site>
To: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.236
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Apr 2015 05:54:22 -0000


> On 14.04.2015, at 7:34, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>=20
> =D0=92 Tue, 14 Apr 2015 02:17:43 +0300
> Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>=20
>> hi!
>>=20
>> this is the major update to grub2 zfs module; the work is based on =
Oracle code drops from Solaris 11, and Illumos.
>=20
> IANAL but I suspect such changes require at least submission from
> someone with Oracle E-Mail
>=20
> + *  Copyright (c) 2010, 2012, Oracle and/or its affiliates. All =
rights reserved

the oracle related bits are from:
=
http://www.oracle.com/technetwork/opensource/systems-solaris-1562786.html

which states clearly:=20
"The source code for open source software and firmware components, as =
licensed under the applicable open source licenses, may be found by =
following the links below.=E2=80=9D

And grub code has open source license and is included in links provided =
by this page. Therefore I see no problem using this published source =
just as well as grub is using for example, the libgcrypt from gnupg  or =
using bits from illumos - which is just as open source as grub. The =
copyright lines added by Oracle are preserved, just as well as for other =
entities who have contributed updates to openzfs.


>=20
>> I am including here two separate patch sets, first is zfs itself, =
second one is update to allow embedding.
>>=20
>> supports:
>> - all current OpenZFS features
>> - Solaris 11 zpool versions (including reading encrypted datasets)
>> - can recognise and boot all pool configurations with exception that =
log device is not inspected (thats something to be investigated in =
future, while this code does not mind log device, its still probably not =
good idea to actually have one).
>> - pool is readable as long as there is enough parity to reconstruct =
data from
>> - supports multiple vdevs
>> - supports both mirror and raidz
>> - supports bootloader embedding as long as it will fit to 3.5MB space =
reserved for bootblock.
>> - using negative cache for non-zfs devices
>>=20
>> limitations:=20
>> - no writes. at all. never will be;)
>> - actual pool configuration is limited by disks visibility for grub, =
and that depends on actual system. if grub can see 4 disks, that will =
set the limit.
>> - browsing encryped datasets by tree levels is not supported, full =
path needs to be used; as writing the encrypred datasets is possible =
only with solaris 11 and it has its own grub implementation, I just left =
encryption support as is, at least for now.
>> - mount cache code is there but not enabled; enabling it did trigger =
artefacts with grub graphical menu, reasons yet unknown - so far all =
checks with libumem for memory usage and integrity have been all OK.
>>=20
>> tests done: booting with different zpool configurations, single disk, =
mirror, raidz, multiple vdev, 512B and 4096B sector sizes, missing disks =
(zpool offline and physically removed), tests are performed on illumos =
and unknown amount of linux systems - this code is already used by =
debian grub2 packages.
>>=20
>> the embedding support adds zfs GPT partition tag to allow grub to be =
embedded directly to zfs partition, without the need for BIOS boot =
partition. If BIOS boot partition exists, it will be used. This =
functionality is already implemented in Illumos (with legacy grub), so, =
there is no reason not to support his with grub 2 as well.=20
>=20
> GRUB already has embedding support for ZFS; why second patch is =
needed?

to support install using GPT labeled whole disk devices such as /dev/sda =
in linux. without it, the bios boot partition would be needed - which is =
in turn, unnecessary in case of zfs.

>=20
>>=20
>> as zfs update is pretty large, i include it compressed=E2=80=A6
>>=20
>=20
> Any chance to split it in series of incremental self-contained =
patches?

technically I guess it may be, but it would require so much time that it =
would make whole process unreasonably long that I see no practical =
purpose - all the testing required in between steps etc=E2=80=A6  the =
background of this submission is really simple one - I have been working =
to build grub2 support for illumos based systems for about year now, and =
one part of this work was to get up to date zfs support in grub itself. =
since zfs on linux project has reached to the state they are able to use =
the recent zfs features, i started to receive more and more requests for =
zfs update, and to reduce burden, I did guess the most reasonable thing =
to do was to set up this submission;)

rgds,
toomas


