Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cskhw-0001cP-NB
	for mharc-grub-devel@gnu.org; Tue, 28 Mar 2017 02:34:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46448)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <weasel@debian.org>) id 1cskhu-0001cA-E2
	for grub-devel@gnu.org; Tue, 28 Mar 2017 02:34:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <weasel@debian.org>) id 1cskhr-00057P-8p
	for grub-devel@gnu.org; Tue, 28 Mar 2017 02:34:18 -0400
Received: from sarek.noreply.org ([213.235.231.205]:33077)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <weasel@debian.org>) id 1cskhq-00057F-Uy
	for grub-devel@gnu.org; Tue, 28 Mar 2017 02:34:15 -0400
Received: by sarek.noreply.org (Postfix, from userid 1000)
	id 4CE7EE01CB; Tue, 28 Mar 2017 06:34:11 +0000 (UTC)
Date: Tue, 28 Mar 2017 06:34:11 +0000
From: Peter Palfrader <weasel@debian.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	858832@bugs.debian.org
Subject: Re: [weasel@debian.org: Bug#858832: calls efibootmgr with invalid
	options]
Message-ID: <20170328063411.GJ10005@sarek.noreply.org>
References: <20170327124133.GG9002@riva.ucam.org>
	<77c9256a-784f-2063-86c4-afa3990f6155@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <77c9256a-784f-2063-86c4-afa3990f6155@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 213.235.231.205
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Mar 2017 06:34:19 -0000

On Mon, 27 Mar 2017, Andrei Borzenkov wrote:

> 27.03.2017 15:41, Colin Watson =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > I guess that the attached bug happens because grub_install_register_efi
> > is called on non-biosdisk-ish systems but uses
> > grub_util_biosdisk_get_osdev to get an OS device name for
> > efidir_grub_dev->disk, which isn't going to work so well.  I'm a bit
> > rusty here - would anyone care to venture a guess at suitable
> > replacement code that would work on devices other than biosdisk?
> >=20
>=20
> "biosdisk" here means "firmware device", not necessary BIOS.
>=20
> Where /boot/efi is located? Output of lsblk and "grub-probe -t device
> /boot/efi".

} acker:~# df -h /boot/efi
} Filesystem      Size  Used Avail Use% Mounted on
} /dev/md2        953M  176K  953M   1% /boot/efi
} acker:~# cat /proc/mdstat=20
} Personalities : [raid1] [linear] [multipath] [raid0] [raid6] [raid5] [rai=
d4] [raid10]=20
} md1 : active (auto-read-only) raid1 sda3[0] sdb3[1]
}       979565888 blocks super 1.2 [2/2] [UU]
}       bitmap: 0/8 pages [0KB], 65536KB chunk
}=20
} md0 : active raid1 sdb2[1] sda2[0]
}       19514368 blocks super 1.2 [2/2] [UU]
}      =20
} md2 : active raid1 sdb1[1] sda1[0]
}       975808 blocks super 1.0 [2/2] [UU]
}      =20
} unused devices: <none>
} acker:~# lsblk
} NAME                                 MAJ:MIN RM   SIZE RO TYPE  MOUNTPOINT
} sda                                    8:0    0 953.9G  0 disk =20
} =E2=94=9C=E2=94=80sda1                                 8:1    0   953M  0=
 part =20
} =E2=94=82 =E2=94=94=E2=94=80md2                                9:2    0  =
 953M  0 raid1 /boot/efi
} =E2=94=9C=E2=94=80sda2                                 8:2    0  18.6G  0=
 part =20
} =E2=94=82 =E2=94=94=E2=94=80md0                                9:0    0  =
18.6G  0 raid1 /
} =E2=94=94=E2=94=80sda3                                 8:3    0 934.3G  0=
 part =20
}   =E2=94=94=E2=94=80md1                                9:1    0 934.2G  0=
 raid1=20
}     =E2=94=9C=E2=94=80vg0-swap                       253:0    0    16G  0=
 lvm   [SWAP]
}     =E2=94=9C=E2=94=80vg0-OLD--arm--conova--02--root 253:1    0    20G  0=
 lvm  =20
}     =E2=94=9C=E2=94=80vg0-OLD--arm--conova--02--lvm  253:2    0    20G  0=
 lvm  =20
}     =E2=94=9C=E2=94=80vg0-OLD--arm--conova--02--swap 253:3    0    90G  0=
 lvm  =20
}     =E2=94=9C=E2=94=80vg0-arm--conova--02--root      253:4    0    20G  0=
 lvm  =20
}     =E2=94=9C=E2=94=80vg0-arm--conova--02--lvm       253:5    0    20G  0=
 lvm  =20
}     =E2=94=94=E2=94=80vg0-arm--conova--02--swap      253:6    0    90G  0=
 lvm  =20
} sdb                                    8:16   0 953.9G  0 disk =20
} =E2=94=9C=E2=94=80sdb1                                 8:17   0   953M  0=
 part =20
} =E2=94=82 =E2=94=94=E2=94=80md2                                9:2    0  =
 953M  0 raid1 /boot/efi
} =E2=94=9C=E2=94=80sdb2                                 8:18   0  18.6G  0=
 part =20
} =E2=94=82 =E2=94=94=E2=94=80md0                                9:0    0  =
18.6G  0 raid1 /
} =E2=94=94=E2=94=80sdb3                                 8:19   0 934.3G  0=
 part =20
}   =E2=94=94=E2=94=80md1                                9:1    0 934.2G  0=
 raid1=20
}     =E2=94=9C=E2=94=80vg0-swap                       253:0    0    16G  0=
 lvm   [SWAP]
}     =E2=94=9C=E2=94=80vg0-OLD--arm--conova--02--root 253:1    0    20G  0=
 lvm  =20
}     =E2=94=9C=E2=94=80vg0-OLD--arm--conova--02--lvm  253:2    0    20G  0=
 lvm  =20
}     =E2=94=9C=E2=94=80vg0-OLD--arm--conova--02--swap 253:3    0    90G  0=
 lvm  =20
}     =E2=94=9C=E2=94=80vg0-arm--conova--02--root      253:4    0    20G  0=
 lvm  =20
}     =E2=94=9C=E2=94=80vg0-arm--conova--02--lvm       253:5    0    20G  0=
 lvm  =20
}     =E2=94=94=E2=94=80vg0-arm--conova--02--swap      253:6    0    90G  0=
 lvm  =20
} acker:~# grub-probe -t device /boot/efi
} /dev/md2

Cheers,
--=20
                            |  .''`.       ** Debian **
      Peter Palfrader       | : :' :      The  universal
 https://www.palfrader.org/ | `. `'      Operating System
                            |   `-    https://www.debian.org/

