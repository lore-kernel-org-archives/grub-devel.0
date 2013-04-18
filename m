Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1USqSw-00012x-3M
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2013 11:09:38 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33174)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1USqSo-0000yc-KC
	for grub-devel@gnu.org; Thu, 18 Apr 2013 11:09:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1USqSk-0005sr-Lv
	for grub-devel@gnu.org; Thu, 18 Apr 2013 11:09:30 -0400
Received: from mail-ee0-f51.google.com ([74.125.83.51]:52187)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1USqSk-0005si-Bt
	for grub-devel@gnu.org; Thu, 18 Apr 2013 11:09:26 -0400
Received: by mail-ee0-f51.google.com with SMTP id c4so1315350eek.10
	for <grub-devel@gnu.org>; Thu, 18 Apr 2013 08:09:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=k2KORqgE1AzTu1xnCsWc3WiCIQYWcp4pTeRmB+RuUVQ=;
	b=hTJfI46EMM/s2f+MtWQHBYj7wsp1IYQal6BhmzzQ46qJibCa/Z/QAZRdtchfj2UBSt
	qRsgzzbyl9QfrdEtJERjSvdqDC7h+7gar6S6TyUFEhUBPMWXZx0BxAIjbqv1LlR7yT/7
	SDGCtlaqHO/ShjYbOs4PyU/eM9lmxBQyrAo4i2MroXt7Qn/BlRRWmyQ6cVYiOUmDXaK7
	4gbvDcXP0zXS6noO+8v5C0RwXkjMbzaReUEsgsoUx/ccoH3slBn/0IHhXh69UmR6oMIw
	lfA6ZFRqzKoobheAoaSSYNO7Df+stfKSm4CJx5kyosWikZ1X6iM1CoQeTBdgPD8Wl1Lk
	q+0A==
X-Received: by 10.14.87.199 with SMTP id y47mr31332955eee.17.1366297764981;
	Thu, 18 Apr 2013 08:09:24 -0700 (PDT)
Received: from debian.x201.phnet (67-235.197-178.cust.bluewin.ch.
	[178.197.235.67])
	by mx.google.com with ESMTPS id d47sm16495575eem.9.2013.04.18.08.09.18
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 18 Apr 2013 08:09:24 -0700 (PDT)
Message-ID: <51700C9C.7020909@gmail.com>
Date: Thu, 18 Apr 2013 17:09:16 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: Rajasekhar Pulluru <pullururajasekhar@gmail.com>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: grub efi boot hangs
References: <CAGA5_H6ay5WEiadZm_T6ruQk9K1viGaMw0W9D1-sO1UqX5CoXA@mail.gmail.com>
	<5166D311.3060606@gmail.com>
	<CAGA5_H4puAjg4uSFio0NuXpifYg1+_tAFpSxRKU2+t+FFQcLYA@mail.gmail.com>
	<CAGA5_H4db1MXxHAj8SjHm9U1tDJoQCy5V7T48stsoGxCGmd92w@mail.gmail.com>
	<51682E73.70502@gmail.com>
	<CAGA5_H45OL2hZ2HG+T-AYbu87UtG9FFGzjeKUp3Cy+ey+hFzGg@mail.gmail.com>
In-Reply-To: <CAGA5_H45OL2hZ2HG+T-AYbu87UtG9FFGzjeKUp3Cy+ey+hFzGg@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC075C0EBCAF1F8A0D0F5C358"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 74.125.83.51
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
X-List-Received-Date: Thu, 18 Apr 2013 15:09:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC075C0EBCAF1F8A0D0F5C358
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Keep list CC'ed
On 18.04.2013 17:00, Rajasekhar Pulluru wrote:

> Hi Vladimir,
>=20
> As you suggested, built grub efi from latest bzr grub and installed it.=

> when I execute grubx64.efi it complains "error: variable `prefix' isn't=

> set." and hangs.
>=20
> There was grub standalone image (grubx64_standalone.efi) that got
> installed along with grubx64.efi, which when started doesn't report any=

> problem and could get to grub> prompt. With this, I could boot Linux
> (from msdos partition) and could see kernel messages.
>=20

We don't install such a binary. How did you do an installation?

> But, in this grub, I couldn't access netbsd partition even though
> part_bsd module is loaded. It complains "error: no such partition." whe=
n
> I try to execute grub> ls (hd1,netbsd1)/.
> grub> ls (output of this displays (hd1,netbsd1), (hd1,msdos1) ...)
> Does it required to load any other modules other than part_bsd to read
> netbsd partiton?
>=20
> Appreciate your help.
>=20
> Thanks & Regards,
> Rajasekhar
>=20
>=20
>=20
>=20
>=20
>=20
> On Fri, Apr 12, 2013 at 9:25 PM, Vladimir '=CF=86-coder/phcoder' Serbin=
enko
> <phcoder@gmail.com <mailto:phcoder@gmail.com>> wrote:
>=20
>=20
>     Keep the list CC'ed
>     On 12.04.2013 17:48, Rajasekhar Pulluru wrote:
>=20
>     > Hi Vladimir,
>     >
>     > I could boot linux using efi lilo and console messages are thrown=
 from
>     > linux on booting. I see issues  only with grub efi.
>     > It would be really great if you could provide us a method to get
>     kernel
>     > messages on console with efi grub.
>=20
>     GRUB doesn't control linux messages. It's all in parameters
>     (early_printk and console)
>     Also it's strange to hear a feature request from someone who doesn'=
t ven
>     use latest version.
>=20
>     >
>     > Thanks & Regards,
>     > Rajasekhar
>     >
>     >
>     >
>     > On Fri, Apr 12, 2013 at 1:56 PM, Rajasekhar Pulluru
>     > <pullururajasekhar@gmail.com <mailto:pullururajasekhar@gmail.com>=

>     <mailto:pullururajasekhar@gmail.com
>     <mailto:pullururajasekhar@gmail.com>>> wrote:
>     >
>     >     Hi Vladimir,
>     >
>     >     My system doesn't have video card. It only has serial console=

>     port.
>     >     Would I be able to get kernel boot messages on serial console=
 with
>     >     grub-efi?
>     >
>     >     Thanks & Regards,
>     >     Rajasekhar
>     >
>     >
>     >     On Thu, Apr 11, 2013 at 8:43 PM, Vladimir '=CF=86-coder/phcod=
er'
>     >     Serbinenko <phcoder@gmail.com <mailto:phcoder@gmail.com>
>     <mailto:phcoder@gmail.com <mailto:phcoder@gmail.com>>> wrote:
>     >
>     >         On 11.04.2013 16:15, Rajasekhar Pulluru wrote:
>     >
>     >         > All,
>     >         >
>     >         > Booting netbsd & linux kernel from grub-efi-x86_64 hang=
s. No
>     >         messages
>     >         > are seen in console after grub boot command .
>     >         >
>     >         > fs0:\efi\boot>bootx86_64.efi
>     >         > /* skipped grub header */
>     >         > grub> set root=3D"(hd0,netbsd1)"
>     >         > grub> knetbsd (hd0,netbsd1)/netbsd --serial=3D0,9600
>     >         > grub> boot
>     >         >
>     >         >
>     >         > Tried booting 32bit and 64bit kernel, both of them does=
n't
>     >         boot. Grub
>     >         > version is 1.99, haven't tried grub2. When grub is buil=
t for
>     >         i386-pc
>     >         > target, it boots the same kernel properly and kernel co=
nsole
>     >         messages
>     >         > are seen.
>     >         >
>     >
>     >         Try 2.00 or bzr.
>     >
>     >         > I tried below steps after checking on forums, but that
>     didn't
>     >         help.
>     >         > insmod efi_gop #already loaded
>     >         > insmod efi_uga #already loaded
>     >         > insmod font #already loaded
>     >         >
>     >         > if loadfont ${prefix}/unicode.pf2
>     >         > then
>     >         >     insmod gfxterm
>     >         >     set gfxmode=3Dauto
>     >         >     set gfxpayload=3Dkeep
>     >         >     terminal_output gfxterm
>     >         > fi
>     >         >
>     >         > Would like to know if console used for i386-pc and
>     x86_64-efi are
>     >         > different?
>     >
>     >         on efi default and only option is gfx console. On i386-pc=

>     >         default is VGA
>     >         text
>     >
>     >         > Would like to get help to boot kernel successfully with=
 efi.
>     >         Below is
>     >         > the list of modules loaded in grub.
>     >         >
>     >         > grub> lsmod
>     >         > Name    Ref Count       Dependencies
>     >         > zfsinfo 1               zfs
>     >         > zfs     2
>     >         > xzio    1               gcry_crc
>     >         > xnu_uuid        1               gcry_md5
>     >         > xnu     1
>     >         > relocator,bitmap,boot,video,normal,extcmd,bitmap_scale
>     >         > xfs     1               fshelp
>     >         > videotest       1               gfxmenu,video,font
>     >         > videoinfo       1               video
>     >         > video_cirrus    1               video_fb,pci,video
>     >         > video_bochs     1               video_fb,pci,video
>     >         > usbtest 1               usb
>     >         > usbserial_pl2303        1
>     >         usbserial_common,usb,serial
>     >         > usbserial_ftdi  1               usbserial_common,usb,se=
rial
>     >         > usbserial_common        3               usb,serial
>     >         > usbms   1               usb,scsi
>     >         > usb_keyboard    1               usb,keylayouts
>     >         > uhci    1               pci,usb
>     >         > ufs2    1
>     >         > ufs1    1
>     >         > udf     1               fshelp
>     >         > true    1
>     >         > tga     1               bitmap,bufio
>     >         > test    1
>     >         > testload        1
>     >         > test_blockarg   1               normal,extcmd
>     >         > tar     1
>     >         > sleep   1               normal,extcmd
>     >         > sfs     1               fshelp
>     >         > setpci  1               pci,extcmd
>     >         > setjmp  1
>     >         > search  1
>     >         search_label,extcmd,search_fs_file,search_fs_uuid
>     >         > search_label    2
>     >         > search_fs_uuid  2
>     >         > search_fs_file  2
>     >         > reiserfs        1               fshelp
>     >         > regexp  1               normal,extcmd
>     >         > reboot  1
>     >         > read    1
>     >         > raid6rec        1               raid
>     >         > raid5rec        1               raid
>     >         > probe   1               extcmd
>     >         > png     1               bitmap,bufio
>     >         > play    1
>     >         > password_pbkdf2 1             =20
>     normal,pbkdf2,gcry_sha512,crypto
>     >         > pbkdf2  2               crypto
>     >         > password        1               normal,crypto
>     >         > part_sunpc      1
>     >         > part_sun        1
>     >         > part_gpt        1
>     >         > part_bsd        1               part_msdos
>     >         > part_msdos      2
>     >         > part_apple      1
>     >         > part_amiga      1
>     >         > part_acorn      1
>     >         > ohci    1               pci,boot,usb,cs5536
>     >         > usb     11              pci
>     >         > ntfscomp        1               ntfs
>     >         > ntfs    2               fshelp
>     >         > nilfs2  1               fshelp
>     >         > multiboot       1               mmap,relocator,boot,vid=
eo
>     >         > multiboot2      1             =20
>     acpi,mmap,relocator,boot,video
>     >         > msdospart       1               parttool
>     >         > parttool        3               normal
>     >         > minix   1
>     >         > minix2  1
>     >         > minicmd 1
>     >         > memrw   1               extcmd
>     >         > memdisk 1
>     >         > mdraid1x        1               raid
>     >         > mdraid09        1               raid
>     >         > lvm     1
>     >         > lssal   1
>     >         > lspci   1               pci,extcmd
>     >         > ls      1               normal,extcmd
>     >         > lsmmap  1               mmap
>     >         > lsefisystab     1
>     >         > lsefimmap       1
>     >         > lsacpi  1               acpi,extcmd
>     >         > loopback        1               extcmd
>     >         > loadenv 1               extcmd
>     >         > loadbios        1               pci
>     >         > linux   1               mmap,relocator,boot,video
>     >         > keystatus       1               extcmd
>     >         > jpeg    1               bitmap,bufio
>     >         > jfs     1
>     >         > iso9660 1               fshelp
>     >         > iorw    1               extcmd
>     >         > hfsplus 1               fshelp
>     >         > hfs     1
>     >         > hexdump 1               extcmd
>     >         > help    1               normal,extcmd
>     >         > hello   1               extcmd
>     >         > hdparm  1               extcmd
>     >         > hashsum 1               normal,extcmd,crypto
>     >         > halt    1               acpi
>     >         > gzio    1
>     >         > gptsync 1
>     >         > gfxmenu 2
>     >         video,bitmap,normal,font,gfxterm,bitmap_scale,trig
>     >         > trig    3
>     >         > gfxterm 3             =20
>     video,bitmap,extcmd,font,bitmap_scale
>     >         > gettext 1
>     >         > gcry_whirlpool  1               crypto
>     >         > gcry_twofish    1               crypto
>     >         > gcry_tiger      1               crypto
>     >         > gcry_sha512     2               crypto
>     >         > gcry_sha256     1               crypto
>     >         > gcry_sha1       1               crypto
>     >         > gcry_serpent    1               crypto
>     >         > gcry_seed       1               crypto
>     >         > gcry_rmd160     1               crypto
>     >         > gcry_rijndael   1               crypto
>     >         > gcry_rfc2268    1               crypto
>     >         > gcry_md5        2               crypto
>     >         > gcry_md4        1               crypto
>     >         > gcry_des        1               crypto
>     >         > gcry_crc        2               crypto
>     >         > gcry_cast5      1               crypto
>     >         > gcry_camellia   1               crypto
>     >         > gcry_blowfish   1               crypto
>     >         > gcry_arcfour    1               crypto
>     >         > font    7               video,bufio
>     >         > fixvideo        1               pci
>     >         > fat     1
>     >         > ext2    1               fshelp
>     >         > example_functional_test 1               functional_test=

>     >         > functional_test 2               extcmd
>     >         > efi_uga 1               video_fb,pci,video
>     >         > efi_gop 1               video_fb,video
>     >         > video_fb        5               video
>     >         > echo    1               extcmd
>     >         > dm_nv   1               raid
>     >         > raid    6
>     >         > date    1               normal,datetime
>     >         > datehook        1               normal,datetime
>     >         > datetime        3
>     >         > cs5536  2               pci
>     >         > cpio    1
>     >         > configfile      1               normal
>     >         > normal  19              boot,extcmd,crypto,terminal
>     >         > terminal        20
>     >         > crypto  47
>     >         > cmp     1
>     >         > chain   1               boot
>     >         > cat     1               extcmd
>     >         > bufio   11
>     >         > btrfs   1
>     >         > bsd     1
>     >         > mmap,relocator,cpuid,boot,aout,video,extcmd,serial,elf
>     >         > elf     2
>     >         > serial  7               terminfo,extcmd
>     >         > terminfo        8               extcmd
>     >         > video   29
>     >         > cpuid   2               extcmd
>     >         > relocator       6               mmap
>     >         > blocklist       1
>     >         > bitmap_scale    7               bitmap
>     >         > bitmap  17
>     >         > befs    1               fshelp
>     >         > befs_be 1               fshelp
>     >         > at_keyboard     1               boot,keylayouts
>     >         > keylayouts      3
>     >         > ata_pthru       1               ata
>     >         > ata     2               pci,scsi
>     >         > scsi    4
>     >         > pci     25
>     >         > appleldr        1               boot
>     >         > boot    29
>     >         > aout    2
>     >         > afs     1               fshelp
>     >         > afs_be  1               fshelp
>     >         > affs    1               fshelp
>     >         > fshelp  16
>     >         > acpi    4               mmap,extcmd
>     >         > extcmd  69
>     >         > mmap    16
>     >         >
>     >         > Thanks & Regards,
>     >         > Rajasekhar
>     >         >
>     >         >
>     >         >
>     >         > _______________________________________________
>     >         > Grub-devel mailing list
>     >         > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     <mailto:Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>>
>     >         > https://lists.gnu.org/mailman/listinfo/grub-devel
>     >
>     >
>     >
>     >
>     >         _______________________________________________
>     >         Grub-devel mailing list
>     >         Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     <mailto:Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>>
>     >         https://lists.gnu.org/mailman/listinfo/grub-devel
>     >
>     >
>     >
>=20
>=20
>=20
>=20




--------------enigC075C0EBCAF1F8A0D0F5C358
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFwDJwACgkQNak7dOguQgknEQD+J3ptPJ4CkCnPfCBF+p6RsB7T
W4Tpf/8CCw99yTW3CDMA/iqu5ecl9uvKpt2zApguzgGdxb/QWAf8y9QPhuyWEBJT
=2M1U
-----END PGP SIGNATURE-----

--------------enigC075C0EBCAF1F8A0D0F5C358--

