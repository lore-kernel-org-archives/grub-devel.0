Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1isRdW-0007sT-RG
	for mharc-grub-devel@gnu.org; Fri, 17 Jan 2020 08:26:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:48189)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1isRdQ-0007rt-En
 for grub-devel@gnu.org; Fri, 17 Jan 2020 08:26:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1isRdM-0002N1-9r
 for grub-devel@gnu.org; Fri, 17 Jan 2020 08:26:00 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50750)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1isRdL-0002Jy-VH
 for grub-devel@gnu.org; Fri, 17 Jan 2020 08:25:56 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33718 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1936113AbgAQNZu convert rfc822-to-quoted-printable (ORCPT
 <rfc822;grub-devel@gnu.org>); Fri, 17 Jan 2020 14:25:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 17 Jan 2020 14:25:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Thomas Schmitt <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, phcoder@gmail.com
Subject: Re: grub-mkrescue: The blkid LABELs of its ISO 9660, HFS+, FAT
 filesystems
Message-ID: <20200117132547.elmaeehbyypwwznz@tomti.i.net-space.pl>
References: <1221694109649607190@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <1221694109649607190@scdbackup.webframe.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 17 Jan 2020 13:26:04 -0000

Hi,

CC-ing Vladimir...

On Wed, Dec 18, 2019 at 07:24:45PM +0100, Thomas Schmitt wrote:
> Hi,
>
> during tests about the changes in blkid which are still discussed in
>   https://github.com/karelzak/util-linux/pull/913
> i noted that a grub-mkrescue ISO for x86 BIOS and EFI shows the same
> filesystem label with its ISO 9660 and HFS+ filesystem superblocks.
>
>   # lsblk -o NAME,FSTYPE,LABEL /dev/sdd
>   NAME   FSTYPE  LABEL
>   sdd    iso9660 ISOIMAGE
>   =E2=94=9C=E2=94=80sdd1
>   =E2=94=9C=E2=94=80sdd2 vfat
>   =E2=94=9C=E2=94=80sdd3 hfsplus ISOIMAGE
>   =E2=94=94=E2=94=80sdd4
>
> On Linux this causes a name collision when udev creates /dev/disk/by-=
label
> links. Usually HFS+ wins. But that's not guaranteed.
>
> The label identity is currently hardcoded in libisofs. The code stems=
 from
> Vladimir Serbinenko. I am in charge of maintaining it, though.
> See
>   https://sources.debian.org/src/libisofs/1.5.2-1/libisofs/hfsplus.c/=
#L1632
>
>   ret =3D set_hfsplus_name (target, target->image->volume_id,
>                           &target->hfsp_leafs[target->hfsp_curleaf]);
>
> It looks like the Volume Id from the libisofs ISO 9660 model is set a=
s
> name of HFS+ node target->hfsp_leafs[0]. I guess this is the root nod=
e.
>
> Whatever, it is the only occurence of volume_id in Vladimir's code.
> Thus this line must be the gateway of "LABEL" between libisofs settin=
gs
> and HFS+ metadata production. ("ISOIMAGE" is the default Volume Id of
> xorriso.)
>
> ---------------------------------------------------------------------=
-----
>
> So what to do ?
>
> [ ] Leave both labels identical and continue to confuse users via ude=
v.

It does not seem like reasonable idea.

> [ ] Change HFS+ LABEL automatically by adding "_HFSPLUS" to the upto =
32
>     characters of Volume Id.

Where this automatic change should happen? grub-mkrescue or libisofs?

> [ ] Have independent setting and default of HFS+ LABEL in libisofs.
>     This is most flexible but also creates new duties for the users o=
f
>     grub-mkrescue, if both LABELs have to be unique in comparison to =
other
>     filesystems on other devices.

What kind of duties do you think about?

> I would vote for the middle alternative, if i had any experience with=
 HFS+
> beyond hosting Vladimir's code in libisofs.
>
> Vladimir ? Anybody else with HFS+ experience ?
>
> ---------------------------------------------------------------------=
-----
>
> Further:
>
> Should grub-mkrescue give the EFI FAT filesystem a LABEL, too ?
>
> man mformat says about option -v
>    v      Specifies the volume label. A volume label identifies  the =
 disk
>           and  can  be  a  maximum  of  11  characters. If you omit t=
he -v
>           switch, mformat will assign no label to the disk.
>
> "GRUBMKR_EFI" ?
>
> On the other hand, no LABEL means no label problems.

I do not see any reason to have labels for EFI FAT filesystem. Do you?

Daniel

