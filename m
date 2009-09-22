Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqBiq-0000fd-5B
	for mharc-grub-devel@gnu.org; Tue, 22 Sep 2009 16:12:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqBio-0000ee-S1
	for grub-devel@gnu.org; Tue, 22 Sep 2009 16:12:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqBik-0000dr-Bq
	for grub-devel@gnu.org; Tue, 22 Sep 2009 16:12:22 -0400
Received: from [199.232.76.173] (port=50238 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqBik-0000do-9x
	for grub-devel@gnu.org; Tue, 22 Sep 2009 16:12:18 -0400
Received: from rzaixsrv2.rrz.uni-hamburg.de ([134.100.32.71]:36304)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <bienert@zbh.uni-hamburg.de>) id 1MqBij-00027h-KS
	for grub-devel@gnu.org; Tue, 22 Sep 2009 16:12:18 -0400
Received: from wendelstein.zbh.uni-hamburg.de (wendelstein.zbh.uni-hamburg.de
	[134.100.209.3])
	by rzaixsrv2.rrz.uni-hamburg.de (8.13.6/8.12.9) with ESMTP id
	n8MKCEOH050092
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 22:12:14 +0200
Received: from localhost (localhost [127.0.0.1])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 43BC6164D08
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 22:12:14 +0200 (CEST)
Received: from wendelstein.zbh.uni-hamburg.de ([127.0.0.1])
	by localhost (wendelstein [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 15214-10 for <grub-devel@gnu.org>;
	Tue, 22 Sep 2009 22:12:09 +0200 (CEST)
Received: from lausanne.zbh.uni-hamburg.de (lausanne.zbh.uni-hamburg.de
	[134.100.209.143])
	by wendelstein.zbh.uni-hamburg.de (Postfix) with ESMTP id 91939164D1F
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 22:12:09 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by lausanne.zbh.uni-hamburg.de (Postfix) with ESMTP id 54F1C1C06D9
	for <grub-devel@gnu.org>; Tue, 22 Sep 2009 22:12:09 +0200 (CEST)
Message-ID: <4AB92F99.3020302@zbh.uni-hamburg.de>
Date: Tue, 22 Sep 2009 22:12:09 +0200
From: Stefan Bienert <bienert@zbh.uni-hamburg.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090912)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>	<4AB7ECDD.8030007@zbh.uni-hamburg.de>	<a5d587fb0909220701x20395bd9k2917cbc9b9a43a5c@mail.gmail.com>	<4AB8E0DE.4040908@zbh.uni-hamburg.de>	<a5d587fb0909220741x17843680p11ddcab190ca4e64@mail.gmail.com>	<4AB8EA28.5010209@zbh.uni-hamburg.de>	<a5d587fb0909220829g6ba446d7p20f8dd67291d4467@mail.gmail.com>	<4AB90A90.7000703@zbh.uni-hamburg.de>	<1253641375.2840.32.camel@fz.local>	<4AB90F3F.7020904@zbh.uni-hamburg.de>
	<ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>
In-Reply-To: <ca0f59980909221127l44459a9fucbf4730b08fe1d70@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: AIX 4.3.2 and earlier
Subject: Re: Grub2 and Efi (MacBook 5,1)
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
X-List-Received-Date: Tue, 22 Sep 2009 20:12:23 -0000

> Hi,
> 
> You can try my repo at at http://github.com/bean123/grub/, I believe
> it has some uncommitted patches for the EFI platform.
> 
> You can use the following menuentry:
> 
> menuentry "Gentoo Linux 3 NOAGB NOEFI"
> {
>     root=(hd1,3)
>     fakebios
>     linux /boot/kernel-2.6.27-gentoo-r8-n root=/dev/sda4 video=efifb
> noefi acpi=force
>     initrd /boot/...
> }
> 
> loadbios is only useful if you want to use accelerated graphic driver
> for some ati or intel card, mb 5.1 has nvidia card, so fakebios would
> do.
> 
> noefi is used to work around a bug in 2.6.27-2.6.28 amd64 kernel.
> However, if you use noefi, you must also use fakebios/loadbios
> otherwise the keyboard is not responsive after boot. But
> fakebios/loadbios would cause problem in some new mb model. If that's
> the case, you can try the 2.6.26 amd64 kernel without fakebios and
> noefi option.
> 

Thanks for the reply. I cloned your repo to my hard disk, compiled and
now I'm at image generation:

grub-mkimage -o grub.efi acpi affs afs_be afs appleldr befs_be befs
bitmap blocklist boot bufio cat chain cmp configfile cpio crc datehook
date dm_nv echo efi_fb elf ext2 extcmd fat fixvideo font fs_file fshelp
fs_uuid gfxmenu gfxterm gptsync gzio halt handler hello help hexdump hfs
hfspbless hfsplus iso9660 jfs jpeg keystatus linux loadbios loadenv
loopback ls lspci lua lvm mdraid memrw minicmd minix mmap msdospart
normal ntfscomp ntfs part_acorn part_amiga part_apple part_bsd part_gpt
part_msdos part_sun part_sunpc parttool password pci png probe raid5rec
raid6rec raid read reboot reiserfs scsi search setjmp sfs sh sleep tar
terminfo test tga trig true udf ufs1 ufs2 utf video_fb video videotest
xfs xnu xnu_uuid zfsinfo zfs

But I get an error message:

grub-mkimage: error: unresolved symbol grub_get_datetime

Any suggestions?

greetings,

Stefan


