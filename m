Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1USqg5-0003dx-2W
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2013 11:23:13 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37762)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pullururajasekhar@gmail.com>) id 1USqfz-0003cL-B4
	for grub-devel@gnu.org; Thu, 18 Apr 2013 11:23:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pullururajasekhar@gmail.com>) id 1USqfu-0002tZ-Vd
	for grub-devel@gnu.org; Thu, 18 Apr 2013 11:23:07 -0400
Received: from mail-ie0-x235.google.com ([2607:f8b0:4001:c03::235]:57953)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pullururajasekhar@gmail.com>) id 1USqfu-0002tO-Lm
	for grub-devel@gnu.org; Thu, 18 Apr 2013 11:23:02 -0400
Received: by mail-ie0-f181.google.com with SMTP id tp5so987656ieb.40
	for <grub-devel@gnu.org>; Thu, 18 Apr 2013 08:23:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=oVw3OZR8oK2XwrP7V9FLmGzA7pnSQ779OKcdASjtNvk=;
	b=Qadbz8k4Ns9uxMC3R2cweoBIKGS7oI+q+FeZE7m6MiRCRwdd+Cw3/p9zTVsfZnTl1W
	4FKQNxnEdMW9F2TePFvu6rVKGQ9LiOeRtbxUQcdWrrJAdpEF6bepZCuALzbYFvf3U63N
	Wexcqgpman2+ALM39pdXLhjm0ISHFYTue4641/4oOscs7mGTWSX6xL8FG0pAoswIphVg
	ALE+BuZ2sLoeTrwmmULNg9xPWV/b7w1bz7H4/myaFZnBQNCoyWeDTz21+BZuisRVlBD3
	mVkTS4PG6oKvp6QHKRnxnbc22oc2Ef/G6gYguz/dbox02mEP+PcITJqFpgaq2pDzFVKc
	IBDg==
MIME-Version: 1.0
X-Received: by 10.50.135.100 with SMTP id pr4mr12882361igb.37.1366298581748;
	Thu, 18 Apr 2013 08:23:01 -0700 (PDT)
Received: by 10.50.40.194 with HTTP; Thu, 18 Apr 2013 08:23:01 -0700 (PDT)
In-Reply-To: <51700C9C.7020909@gmail.com>
References: <CAGA5_H6ay5WEiadZm_T6ruQk9K1viGaMw0W9D1-sO1UqX5CoXA@mail.gmail.com>
	<5166D311.3060606@gmail.com>
	<CAGA5_H4puAjg4uSFio0NuXpifYg1+_tAFpSxRKU2+t+FFQcLYA@mail.gmail.com>
	<CAGA5_H4db1MXxHAj8SjHm9U1tDJoQCy5V7T48stsoGxCGmd92w@mail.gmail.com>
	<51682E73.70502@gmail.com>
	<CAGA5_H45OL2hZ2HG+T-AYbu87UtG9FFGzjeKUp3Cy+ey+hFzGg@mail.gmail.com>
	<51700C9C.7020909@gmail.com>
Date: Thu, 18 Apr 2013 20:53:01 +0530
Message-ID: <CAGA5_H496+Vnpy+JjMrzHrvyCoirnvL2zHsEe-LjFzPLgoRmTA@mail.gmail.com>
Subject: Re: grub efi boot hangs
From: Rajasekhar Pulluru <pullururajasekhar@gmail.com>
To: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: multipart/alternative; boundary=e89a8f83ac2d9f538a04daa42d88
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::235
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 18 Apr 2013 15:23:11 -0000

--e89a8f83ac2d9f538a04daa42d88
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Used below commands to install grub:

1)
/usr/local/grub/sbin/grub-install --target=3Dx86_64-efi
--efi-directory=3D/boot/efi --boot-directory=3D/boot/efi/EFI

2) As mentioned in https://wiki.archlinux.org/index.php/GRUB2 Section:
Create GRUB2 Standalone UEFI Application:
/usr/local/grub/bin/grub-mkstandalone
--directory=3D"/usr/local/grub/lib/grub/x86_64-efi/" --format=3D"x86_64-efi=
"
--output=3D"/boot/efi/EFI/grub/grubx64_standalone.efi" "grub.cfg"

It would be helpful to know why netbsd partition is not readable though its
listed in ls.

Thanks & Regards,
Rajasekhar



On Thu, Apr 18, 2013 at 8:39 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko=
 <
phcoder@gmail.com> wrote:

> Keep list CC'ed
> On 18.04.2013 17:00, Rajasekhar Pulluru wrote:
>
> > Hi Vladimir,
> >
> > As you suggested, built grub efi from latest bzr grub and installed it.
> > when I execute grubx64.efi it complains "error: variable `prefix' isn't
> > set." and hangs.
> >
> > There was grub standalone image (grubx64_standalone.efi) that got
> > installed along with grubx64.efi, which when started doesn't report any
> > problem and could get to grub> prompt. With this, I could boot Linux
> > (from msdos partition) and could see kernel messages.
> >
>
> We don't install such a binary. How did you do an installation?
>
> > But, in this grub, I couldn't access netbsd partition even though
> > part_bsd module is loaded. It complains "error: no such partition." whe=
n
> > I try to execute grub> ls (hd1,netbsd1)/.
> > grub> ls (output of this displays (hd1,netbsd1), (hd1,msdos1) ...)
> > Does it required to load any other modules other than part_bsd to read
> > netbsd partiton?
> >
> > Appreciate your help.
> >
> > Thanks & Regards,
> > Rajasekhar
> >
> >
> >
> >
> >
> >
> > On Fri, Apr 12, 2013 at 9:25 PM, Vladimir '=CF=86-coder/phcoder' Serbin=
enko
> > <phcoder@gmail.com <mailto:phcoder@gmail.com>> wrote:
> >
> >
> >     Keep the list CC'ed
> >     On 12.04.2013 17:48, Rajasekhar Pulluru wrote:
> >
> >     > Hi Vladimir,
> >     >
> >     > I could boot linux using efi lilo and console messages are thrown
> from
> >     > linux on booting. I see issues  only with grub efi.
> >     > It would be really great if you could provide us a method to get
> >     kernel
> >     > messages on console with efi grub.
> >
> >     GRUB doesn't control linux messages. It's all in parameters
> >     (early_printk and console)
> >     Also it's strange to hear a feature request from someone who doesn'=
t
> ven
> >     use latest version.
> >
> >     >
> >     > Thanks & Regards,
> >     > Rajasekhar
> >     >
> >     >
> >     >
> >     > On Fri, Apr 12, 2013 at 1:56 PM, Rajasekhar Pulluru
> >     > <pullururajasekhar@gmail.com <mailto:pullururajasekhar@gmail.com>
> >     <mailto:pullururajasekhar@gmail.com
> >     <mailto:pullururajasekhar@gmail.com>>> wrote:
> >     >
> >     >     Hi Vladimir,
> >     >
> >     >     My system doesn't have video card. It only has serial console
> >     port.
> >     >     Would I be able to get kernel boot messages on serial console
> with
> >     >     grub-efi?
> >     >
> >     >     Thanks & Regards,
> >     >     Rajasekhar
> >     >
> >     >
> >     >     On Thu, Apr 11, 2013 at 8:43 PM, Vladimir '=CF=86-coder/phcod=
er'
> >     >     Serbinenko <phcoder@gmail.com <mailto:phcoder@gmail.com>
> >     <mailto:phcoder@gmail.com <mailto:phcoder@gmail.com>>> wrote:
> >     >
> >     >         On 11.04.2013 16:15, Rajasekhar Pulluru wrote:
> >     >
> >     >         > All,
> >     >         >
> >     >         > Booting netbsd & linux kernel from grub-efi-x86_64
> hangs. No
> >     >         messages
> >     >         > are seen in console after grub boot command .
> >     >         >
> >     >         > fs0:\efi\boot>bootx86_64.efi
> >     >         > /* skipped grub header */
> >     >         > grub> set root=3D"(hd0,netbsd1)"
> >     >         > grub> knetbsd (hd0,netbsd1)/netbsd --serial=3D0,9600
> >     >         > grub> boot
> >     >         >
> >     >         >
> >     >         > Tried booting 32bit and 64bit kernel, both of them
> doesn't
> >     >         boot. Grub
> >     >         > version is 1.99, haven't tried grub2. When grub is buil=
t
> for
> >     >         i386-pc
> >     >         > target, it boots the same kernel properly and kernel
> console
> >     >         messages
> >     >         > are seen.
> >     >         >
> >     >
> >     >         Try 2.00 or bzr.
> >     >
> >     >         > I tried below steps after checking on forums, but that
> >     didn't
> >     >         help.
> >     >         > insmod efi_gop #already loaded
> >     >         > insmod efi_uga #already loaded
> >     >         > insmod font #already loaded
> >     >         >
> >     >         > if loadfont ${prefix}/unicode.pf2
> >     >         > then
> >     >         >     insmod gfxterm
> >     >         >     set gfxmode=3Dauto
> >     >         >     set gfxpayload=3Dkeep
> >     >         >     terminal_output gfxterm
> >     >         > fi
> >     >         >
> >     >         > Would like to know if console used for i386-pc and
> >     x86_64-efi are
> >     >         > different?
> >     >
> >     >         on efi default and only option is gfx console. On i386-pc
> >     >         default is VGA
> >     >         text
> >     >
> >     >         > Would like to get help to boot kernel successfully with
> efi.
> >     >         Below is
> >     >         > the list of modules loaded in grub.
> >     >         >
> >     >         > grub> lsmod
> >     >         > Name    Ref Count       Dependencies
> >     >         > zfsinfo 1               zfs
> >     >         > zfs     2
> >     >         > xzio    1               gcry_crc
> >     >         > xnu_uuid        1               gcry_md5
> >     >         > xnu     1
> >     >         > relocator,bitmap,boot,video,normal,extcmd,bitmap_scale
> >     >         > xfs     1               fshelp
> >     >         > videotest       1               gfxmenu,video,font
> >     >         > videoinfo       1               video
> >     >         > video_cirrus    1               video_fb,pci,video
> >     >         > video_bochs     1               video_fb,pci,video
> >     >         > usbtest 1               usb
> >     >         > usbserial_pl2303        1
> >     >         usbserial_common,usb,serial
> >     >         > usbserial_ftdi  1
> usbserial_common,usb,serial
> >     >         > usbserial_common        3               usb,serial
> >     >         > usbms   1               usb,scsi
> >     >         > usb_keyboard    1               usb,keylayouts
> >     >         > uhci    1               pci,usb
> >     >         > ufs2    1
> >     >         > ufs1    1
> >     >         > udf     1               fshelp
> >     >         > true    1
> >     >         > tga     1               bitmap,bufio
> >     >         > test    1
> >     >         > testload        1
> >     >         > test_blockarg   1               normal,extcmd
> >     >         > tar     1
> >     >         > sleep   1               normal,extcmd
> >     >         > sfs     1               fshelp
> >     >         > setpci  1               pci,extcmd
> >     >         > setjmp  1
> >     >         > search  1
> >     >         search_label,extcmd,search_fs_file,search_fs_uuid
> >     >         > search_label    2
> >     >         > search_fs_uuid  2
> >     >         > search_fs_file  2
> >     >         > reiserfs        1               fshelp
> >     >         > regexp  1               normal,extcmd
> >     >         > reboot  1
> >     >         > read    1
> >     >         > raid6rec        1               raid
> >     >         > raid5rec        1               raid
> >     >         > probe   1               extcmd
> >     >         > png     1               bitmap,bufio
> >     >         > play    1
> >     >         > password_pbkdf2 1
> >     normal,pbkdf2,gcry_sha512,crypto
> >     >         > pbkdf2  2               crypto
> >     >         > password        1               normal,crypto
> >     >         > part_sunpc      1
> >     >         > part_sun        1
> >     >         > part_gpt        1
> >     >         > part_bsd        1               part_msdos
> >     >         > part_msdos      2
> >     >         > part_apple      1
> >     >         > part_amiga      1
> >     >         > part_acorn      1
> >     >         > ohci    1               pci,boot,usb,cs5536
> >     >         > usb     11              pci
> >     >         > ntfscomp        1               ntfs
> >     >         > ntfs    2               fshelp
> >     >         > nilfs2  1               fshelp
> >     >         > multiboot       1               mmap,relocator,boot,vid=
eo
> >     >         > multiboot2      1
> >     acpi,mmap,relocator,boot,video
> >     >         > msdospart       1               parttool
> >     >         > parttool        3               normal
> >     >         > minix   1
> >     >         > minix2  1
> >     >         > minicmd 1
> >     >         > memrw   1               extcmd
> >     >         > memdisk 1
> >     >         > mdraid1x        1               raid
> >     >         > mdraid09        1               raid
> >     >         > lvm     1
> >     >         > lssal   1
> >     >         > lspci   1               pci,extcmd
> >     >         > ls      1               normal,extcmd
> >     >         > lsmmap  1               mmap
> >     >         > lsefisystab     1
> >     >         > lsefimmap       1
> >     >         > lsacpi  1               acpi,extcmd
> >     >         > loopback        1               extcmd
> >     >         > loadenv 1               extcmd
> >     >         > loadbios        1               pci
> >     >         > linux   1               mmap,relocator,boot,video
> >     >         > keystatus       1               extcmd
> >     >         > jpeg    1               bitmap,bufio
> >     >         > jfs     1
> >     >         > iso9660 1               fshelp
> >     >         > iorw    1               extcmd
> >     >         > hfsplus 1               fshelp
> >     >         > hfs     1
> >     >         > hexdump 1               extcmd
> >     >         > help    1               normal,extcmd
> >     >         > hello   1               extcmd
> >     >         > hdparm  1               extcmd
> >     >         > hashsum 1               normal,extcmd,crypto
> >     >         > halt    1               acpi
> >     >         > gzio    1
> >     >         > gptsync 1
> >     >         > gfxmenu 2
> >     >         video,bitmap,normal,font,gfxterm,bitmap_scale,trig
> >     >         > trig    3
> >     >         > gfxterm 3
> >     video,bitmap,extcmd,font,bitmap_scale
> >     >         > gettext 1
> >     >         > gcry_whirlpool  1               crypto
> >     >         > gcry_twofish    1               crypto
> >     >         > gcry_tiger      1               crypto
> >     >         > gcry_sha512     2               crypto
> >     >         > gcry_sha256     1               crypto
> >     >         > gcry_sha1       1               crypto
> >     >         > gcry_serpent    1               crypto
> >     >         > gcry_seed       1               crypto
> >     >         > gcry_rmd160     1               crypto
> >     >         > gcry_rijndael   1               crypto
> >     >         > gcry_rfc2268    1               crypto
> >     >         > gcry_md5        2               crypto
> >     >         > gcry_md4        1               crypto
> >     >         > gcry_des        1               crypto
> >     >         > gcry_crc        2               crypto
> >     >         > gcry_cast5      1               crypto
> >     >         > gcry_camellia   1               crypto
> >     >         > gcry_blowfish   1               crypto
> >     >         > gcry_arcfour    1               crypto
> >     >         > font    7               video,bufio
> >     >         > fixvideo        1               pci
> >     >         > fat     1
> >     >         > ext2    1               fshelp
> >     >         > example_functional_test 1               functional_test
> >     >         > functional_test 2               extcmd
> >     >         > efi_uga 1               video_fb,pci,video
> >     >         > efi_gop 1               video_fb,video
> >     >         > video_fb        5               video
> >     >         > echo    1               extcmd
> >     >         > dm_nv   1               raid
> >     >         > raid    6
> >     >         > date    1               normal,datetime
> >     >         > datehook        1               normal,datetime
> >     >         > datetime        3
> >     >         > cs5536  2               pci
> >     >         > cpio    1
> >     >         > configfile      1               normal
> >     >         > normal  19              boot,extcmd,crypto,terminal
> >     >         > terminal        20
> >     >         > crypto  47
> >     >         > cmp     1
> >     >         > chain   1               boot
> >     >         > cat     1               extcmd
> >     >         > bufio   11
> >     >         > btrfs   1
> >     >         > bsd     1
> >     >         > mmap,relocator,cpuid,boot,aout,video,extcmd,serial,elf
> >     >         > elf     2
> >     >         > serial  7               terminfo,extcmd
> >     >         > terminfo        8               extcmd
> >     >         > video   29
> >     >         > cpuid   2               extcmd
> >     >         > relocator       6               mmap
> >     >         > blocklist       1
> >     >         > bitmap_scale    7               bitmap
> >     >         > bitmap  17
> >     >         > befs    1               fshelp
> >     >         > befs_be 1               fshelp
> >     >         > at_keyboard     1               boot,keylayouts
> >     >         > keylayouts      3
> >     >         > ata_pthru       1               ata
> >     >         > ata     2               pci,scsi
> >     >         > scsi    4
> >     >         > pci     25
> >     >         > appleldr        1               boot
> >     >         > boot    29
> >     >         > aout    2
> >     >         > afs     1               fshelp
> >     >         > afs_be  1               fshelp
> >     >         > affs    1               fshelp
> >     >         > fshelp  16
> >     >         > acpi    4               mmap,extcmd
> >     >         > extcmd  69
> >     >         > mmap    16
> >     >         >
> >     >         > Thanks & Regards,
> >     >         > Rajasekhar
> >     >         >
> >     >         >
> >     >         >
> >     >         > _______________________________________________
> >     >         > Grub-devel mailing list
> >     >         > Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     <mailto:Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>>
> >     >         > https://lists.gnu.org/mailman/listinfo/grub-devel
> >     >
> >     >
> >     >
> >     >
> >     >         _______________________________________________
> >     >         Grub-devel mailing list
> >     >         Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
> >     <mailto:Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>>
> >     >         https://lists.gnu.org/mailman/listinfo/grub-devel
> >     >
> >     >
> >     >
> >
> >
> >
> >
>
>
>
>

--e89a8f83ac2d9f538a04daa42d88
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Used below commands to install grub: <br><br>1) <br>/=
usr/local/grub/sbin/grub-install --target=3Dx86_64-efi --efi-directory=3D/b=
oot/efi --boot-directory=3D/boot/efi/EFI<br><br>2) As mentioned i<span styl=
e=3D"font-size:11pt;font-family:&quot;Calibri&quot;,&quot;sans-serif&quot;"=
>n <a href=3D"https://wiki.archlinux.org/index.php/GRUB2">https://wiki.arch=
linux.org/index.php/GRUB2</a>
Section: Create GRUB2 Standalone UEFI Application</span>: <br>/usr/local/gr=
ub/bin/grub-mkstandalone --directory=3D&quot;/usr/local/grub/lib/grub/x86_6=
4-efi/&quot; --format=3D&quot;x86_64-efi&quot;=A0 --output=3D&quot;/boot/ef=
i/EFI/grub/grubx64_standalone.efi&quot; &quot;grub.cfg&quot;<br>
<br></div><div>It would be helpful to know why netbsd partition is not read=
able though its listed in ls.<br><br></div>Thanks &amp; Regards,<br>Rajasek=
har<br><br></div><div class=3D"gmail_extra"><br><br><div class=3D"gmail_quo=
te">
On Thu, Apr 18, 2013 at 8:39 PM, Vladimir &#39;=F6-coder/phcoder&#39; Serbi=
nenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"=
_blank">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">
Keep list CC&#39;ed<br>
<div class=3D"im">On 18.04.2013 17:00, Rajasekhar Pulluru wrote:<br>
<br>
&gt; Hi Vladimir,<br>
&gt;<br>
</div><div class=3D"im">&gt; As you suggested, built grub efi from latest b=
zr grub and installed it.<br>
&gt; when I execute grubx64.efi it complains &quot;error: variable `prefix&=
#39; isn&#39;t<br>
&gt; set.&quot; and hangs.<br>
&gt;<br>
&gt; There was grub standalone image (grubx64_standalone.efi) that got<br>
&gt; installed along with grubx64.efi, which when started doesn&#39;t repor=
t any<br>
&gt; problem and could get to grub&gt; prompt. With this, I could boot Linu=
x<br>
&gt; (from msdos partition) and could see kernel messages.<br>
&gt;<br>
<br>
</div>We don&#39;t install such a binary. How did you do an installation?<b=
r>
<div class=3D"im"><br>
&gt; But, in this grub, I couldn&#39;t access netbsd partition even though<=
br>
&gt; part_bsd module is loaded. It complains &quot;error: no such partition=
.&quot; when<br>
&gt; I try to execute grub&gt; ls (hd1,netbsd1)/.<br>
&gt; grub&gt; ls (output of this displays (hd1,netbsd1), (hd1,msdos1) ...)<=
br>
&gt; Does it required to load any other modules other than part_bsd to read=
<br>
&gt; netbsd partiton?<br>
&gt;<br>
&gt; Appreciate your help.<br>
&gt;<br>
&gt; Thanks &amp; Regards,<br>
&gt; Rajasekhar<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; On Fri, Apr 12, 2013 at 9:25 PM, Vladimir &#39;=F6-coder/phcoder&#39; =
Serbinenko<br>
</div><div class=3D"im">&gt; &lt;<a href=3D"mailto:phcoder@gmail.com">phcod=
er@gmail.com</a> &lt;mailto:<a href=3D"mailto:phcoder@gmail.com">phcoder@gm=
ail.com</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt;<br>
&gt; =A0 =A0 Keep the list CC&#39;ed<br>
&gt; =A0 =A0 On 12.04.2013 17:48, Rajasekhar Pulluru wrote:<br>
&gt;<br>
&gt; =A0 =A0 &gt; Hi Vladimir,<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; I could boot linux using efi lilo and console messages ar=
e thrown from<br>
&gt; =A0 =A0 &gt; linux on booting. I see issues =A0only with grub efi.<br>
&gt; =A0 =A0 &gt; It would be really great if you could provide us a method=
 to get<br>
&gt; =A0 =A0 kernel<br>
&gt; =A0 =A0 &gt; messages on console with efi grub.<br>
&gt;<br>
&gt; =A0 =A0 GRUB doesn&#39;t control linux messages. It&#39;s all in param=
eters<br>
&gt; =A0 =A0 (early_printk and console)<br>
&gt; =A0 =A0 Also it&#39;s strange to hear a feature request from someone w=
ho doesn&#39;t ven<br>
&gt; =A0 =A0 use latest version.<br>
&gt;<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; Thanks &amp; Regards,<br>
&gt; =A0 =A0 &gt; Rajasekhar<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; On Fri, Apr 12, 2013 at 1:56 PM, Rajasekhar Pulluru<br>
&gt; =A0 =A0 &gt; &lt;<a href=3D"mailto:pullururajasekhar@gmail.com">pullur=
urajasekhar@gmail.com</a> &lt;mailto:<a href=3D"mailto:pullururajasekhar@gm=
ail.com">pullururajasekhar@gmail.com</a>&gt;<br>
</div>&gt; =A0 =A0 &lt;mailto:<a href=3D"mailto:pullururajasekhar@gmail.com=
">pullururajasekhar@gmail.com</a><br>
<div class=3D"im">&gt; =A0 =A0 &lt;mailto:<a href=3D"mailto:pullururajasekh=
ar@gmail.com">pullururajasekhar@gmail.com</a>&gt;&gt;&gt; wrote:<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 Hi Vladimir,<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 My system doesn&#39;t have video card. It only ha=
s serial console<br>
&gt; =A0 =A0 port.<br>
&gt; =A0 =A0 &gt; =A0 =A0 Would I be able to get kernel boot messages on se=
rial console with<br>
&gt; =A0 =A0 &gt; =A0 =A0 grub-efi?<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 Thanks &amp; Regards,<br>
&gt; =A0 =A0 &gt; =A0 =A0 Rajasekhar<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 On Thu, Apr 11, 2013 at 8:43 PM, Vladimir &#39;=
=F6-coder/phcoder&#39;<br>
&gt; =A0 =A0 &gt; =A0 =A0 Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.co=
m">phcoder@gmail.com</a> &lt;mailto:<a href=3D"mailto:phcoder@gmail.com">ph=
coder@gmail.com</a>&gt;<br>
</div><div><div class=3D"h5">&gt; =A0 =A0 &lt;mailto:<a href=3D"mailto:phco=
der@gmail.com">phcoder@gmail.com</a> &lt;mailto:<a href=3D"mailto:phcoder@g=
mail.com">phcoder@gmail.com</a>&gt;&gt;&gt; wrote:<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 On 11.04.2013 16:15, Rajasekhar Pulluru w=
rote:<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; All,<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; Booting netbsd &amp; linux kernel fr=
om grub-efi-x86_64 hangs. No<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 messages<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; are seen in console after grub boot =
command .<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; fs0:\efi\boot&gt;bootx86_64.efi<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; /* skipped grub header */<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; grub&gt; set root=3D&quot;(hd0,netbs=
d1)&quot;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; grub&gt; knetbsd (hd0,netbsd1)/netbs=
d --serial=3D0,9600<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; grub&gt; boot<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; Tried booting 32bit and 64bit kernel=
, both of them doesn&#39;t<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 boot. Grub<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; version is 1.99, haven&#39;t tried g=
rub2. When grub is built for<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 i386-pc<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; target, it boots the same kernel pro=
perly and kernel console<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 messages<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; are seen.<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 Try 2.00 or bzr.<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; I tried below steps after checking o=
n forums, but that<br>
&gt; =A0 =A0 didn&#39;t<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 help.<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; insmod efi_gop #already loaded<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; insmod efi_uga #already loaded<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; insmod font #already loaded<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; if loadfont ${prefix}/unicode.pf2<br=
>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; then<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; =A0 =A0 insmod gfxterm<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; =A0 =A0 set gfxmode=3Dauto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; =A0 =A0 set gfxpayload=3Dkeep<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; =A0 =A0 terminal_output gfxterm<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; fi<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; Would like to know if console used f=
or i386-pc and<br>
&gt; =A0 =A0 x86_64-efi are<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; different?<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 on efi default and only option is gfx con=
sole. On i386-pc<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 default is VGA<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 text<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; Would like to get help to boot kerne=
l successfully with efi.<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 Below is<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; the list of modules loaded in grub.<=
br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; grub&gt; lsmod<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; Name =A0 =A0Ref Count =A0 =A0 =A0 De=
pendencies<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; zfsinfo 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 zfs<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; zfs =A0 =A0 2<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; xzio =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 gcry_crc<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; xnu_uuid =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 gcry_md5<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; xnu =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; relocator,bitmap,boot,video,normal,e=
xtcmd,bitmap_scale<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; xfs =A0 =A0 1 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; videotest =A0 =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 gfxmenu,video,font<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; videoinfo =A0 =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 video<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; video_cirrus =A0 =A01 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 video_fb,pci,video<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; video_bochs =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 video_fb,pci,video<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; usbtest 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 usb<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; usbserial_pl2303 =A0 =A0 =A0 =A01<br=
>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 usbserial_common,usb,serial<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; usbserial_ftdi =A01 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 usbserial_common,usb,serial<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; usbserial_common =A0 =A0 =A0 =A03 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0 usb,serial<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; usbms =A0 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 usb,scsi<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; usb_keyboard =A0 =A01 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 usb,keylayouts<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; uhci =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 pci,usb<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; ufs2 =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; ufs1 =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; udf =A0 =A0 1 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; true =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; tga =A0 =A0 1 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 bitmap,bufio<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; test =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; testload =A0 =A0 =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; test_blockarg =A0 1 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 normal,extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; tar =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; sleep =A0 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 normal,extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; sfs =A0 =A0 1 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; setpci =A01 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 pci,extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; setjmp =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; search =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 search_label,extcmd,search_fs_file,search=
_fs_uuid<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; search_label =A0 =A02<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; search_fs_uuid =A02<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; search_fs_file =A02<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; reiserfs =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; regexp =A01 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 normal,extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; reboot =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; read =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; raid6rec =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 raid<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; raid5rec =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 raid<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; probe =A0 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; png =A0 =A0 1 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 bitmap,bufio<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; play =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; password_pbkdf2 1<br>
&gt; =A0 =A0 normal,pbkdf2,gcry_sha512,crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; pbkdf2 =A02 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; password =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 normal,crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; part_sunpc =A0 =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; part_sun =A0 =A0 =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; part_gpt =A0 =A0 =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; part_bsd =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 part_msdos<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; part_msdos =A0 =A0 =A02<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; part_apple =A0 =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; part_amiga =A0 =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; part_acorn =A0 =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; ohci =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 pci,boot,usb,cs5536<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; usb =A0 =A0 11 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0pci<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; ntfscomp =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 ntfs<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; ntfs =A0 =A02 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; nilfs2 =A01 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; multiboot =A0 =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 mmap,relocator,boot,video<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; multiboot2 =A0 =A0 =A01<br>
&gt; =A0 =A0 acpi,mmap,relocator,boot,video<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; msdospart =A0 =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 parttool<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; parttool =A0 =A0 =A0 =A03 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 normal<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; minix =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; minix2 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; minicmd 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; memrw =A0 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; memdisk 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; mdraid1x =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 raid<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; mdraid09 =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 raid<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; lvm =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; lssal =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; lspci =A0 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 pci,extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; ls =A0 =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 normal,extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; lsmmap =A01 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 mmap<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; lsefisystab =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; lsefimmap =A0 =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; lsacpi =A01 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 acpi,extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; loopback =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; loadenv 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; loadbios =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 pci<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; linux =A0 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 mmap,relocator,boot,video<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; keystatus =A0 =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; jpeg =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 bitmap,bufio<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; jfs =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; iso9660 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; iorw =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; hfsplus 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; hfs =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; hexdump 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; help =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 normal,extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; hello =A0 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; hdparm =A01 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; hashsum 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 normal,extcmd,crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; halt =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 acpi<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gzio =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gptsync 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gfxmenu 2<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 video,bitmap,normal,font,gfxterm,bitmap_s=
cale,trig<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; trig =A0 =A03<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gfxterm 3<br>
&gt; =A0 =A0 video,bitmap,extcmd,font,bitmap_scale<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gettext 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_whirlpool =A01 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_twofish =A0 =A01 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_tiger =A0 =A0 =A01 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_sha512 =A0 =A0 2 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_sha256 =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_sha1 =A0 =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_serpent =A0 =A01 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_seed =A0 =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_rmd160 =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_rijndael =A0 1 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_rfc2268 =A0 =A01 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_md5 =A0 =A0 =A0 =A02 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_md4 =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_des =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_crc =A0 =A0 =A0 =A02 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_cast5 =A0 =A0 =A01 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_camellia =A0 1 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_blowfish =A0 1 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; gcry_arcfour =A0 =A01 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 crypto<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; font =A0 =A07 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 video,bufio<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; fixvideo =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 pci<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; fat =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; ext2 =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; example_functional_test 1 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 functional_test<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; functional_test 2 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; efi_uga 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 video_fb,pci,video<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; efi_gop 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 video_fb,video<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; video_fb =A0 =A0 =A0 =A05 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 video<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; echo =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; dm_nv =A0 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 raid<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; raid =A0 =A06<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; date =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 normal,datetime<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; datehook =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 normal,datetime<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; datetime =A0 =A0 =A0 =A03<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; cs5536 =A02 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 pci<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; cpio =A0 =A01<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; configfile =A0 =A0 =A01 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 normal<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; normal =A019 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0boot,extcmd,crypto,terminal<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; terminal =A0 =A0 =A0 =A020<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; crypto =A047<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; cmp =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; chain =A0 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 boot<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; cat =A0 =A0 1 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; bufio =A0 11<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; btrfs =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; bsd =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; mmap,relocator,cpuid,boot,aout,video=
,extcmd,serial,elf<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; elf =A0 =A0 2<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; serial =A07 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 terminfo,extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; terminfo =A0 =A0 =A0 =A08 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; video =A0 29<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; cpuid =A0 2 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; relocator =A0 =A0 =A0 6 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 mmap<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; blocklist =A0 =A0 =A0 1<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; bitmap_scale =A0 =A07 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 bitmap<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; bitmap =A017<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; befs =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; befs_be 1 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; at_keyboard =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 boot,keylayouts<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; keylayouts =A0 =A0 =A03<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; ata_pthru =A0 =A0 =A0 1 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 ata<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; ata =A0 =A0 2 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 pci,scsi<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; scsi =A0 =A04<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; pci =A0 =A0 25<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; appleldr =A0 =A0 =A0 =A01 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 boot<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; boot =A0 =A029<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; aout =A0 =A02<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; afs =A0 =A0 1 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; afs_be =A01 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; affs =A0 =A01 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 fshelp<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; fshelp =A016<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; acpi =A0 =A04 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 mmap,extcmd<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; extcmd =A069<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; mmap =A0 =A016<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; Thanks &amp; Regards,<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; Rajasekhar<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; ____________________________________=
___________<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; Grub-devel mailing list<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; <a href=3D"mailto:Grub-devel@gnu.org=
">Grub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">G=
rub-devel@gnu.org</a>&gt;<br>
</div></div>&gt; =A0 =A0 &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">G=
rub-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub=
-devel@gnu.org</a>&gt;&gt;<br>
<div class=3D"im">&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 &gt; <a href=3D"https:/=
/lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_blank">https://lists=
.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 _________________________________________=
______<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 Grub-devel mailing list<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 <a href=3D"mailto:Grub-devel@gnu.org">Gru=
b-devel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub-d=
evel@gnu.org</a>&gt;<br>
</div>&gt; =A0 =A0 &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub-de=
vel@gnu.org</a> &lt;mailto:<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel=
@gnu.org</a>&gt;&gt;<br>
&gt; =A0 =A0 &gt; =A0 =A0 =A0 =A0 <a href=3D"https://lists.gnu.org/mailman/=
listinfo/grub-devel" target=3D"_blank">https://lists.gnu.org/mailman/listin=
fo/grub-devel</a><br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt;<br>
&gt; =A0 =A0 &gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
<br>
<br>
<br>
</blockquote></div><br></div>

--e89a8f83ac2d9f538a04daa42d88--

