Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oy0cw-0003Qw-BG
	for mharc-grub-devel@gnu.org; Tue, 21 Sep 2010 07:03:10 -0400
Received: from [140.186.70.92] (port=38334 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oy0cp-0003PK-0O
	for grub-devel@gnu.org; Tue, 21 Sep 2010 07:03:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Oy0ci-0005hs-Nj
	for grub-devel@gnu.org; Tue, 21 Sep 2010 07:03:02 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:49943)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1Oy0ci-0005ho-IQ
	for grub-devel@gnu.org; Tue, 21 Sep 2010 07:02:56 -0400
Received: by wyb36 with SMTP id 36so6827812wyb.0
	for <grub-devel@gnu.org>; Tue, 21 Sep 2010 04:02:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=7u/AQfUay3Kco5/XWeGJpTCjRYypKlosj2imXElCywI=;
	b=v+oJtwqKj/O/EzPkSDtrpupfwAqFCQIkCG4KmOqcmZnM/6IhqFs2Y9V3oXJOhX2vqF
	lP5icOfT80+HT7xYhuqR45VHIyiV6MEwyVWrIUu2QDDGxXtdp/mudNRmXD+qwIaGfTl8
	OiFn2d1l7aEcT34trLdRLo3K/cqS0Atrsv314=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=s35ap9dbX/fZG+LKTWPeuG3ULPKH1e1SSaML8NwTDhfegzyaREcIQ/wdft6YVsYfu+
	Kjb0FbfXM1ZnqzvOvobmeM0Kpv3lcx7QbEv8yBes6+IKAuyUouZJVExSobD8opx8Le3i
	t3JV3GAmu8paQWZdCmFlWZ+TwgKdXyn7iFvyw=
Received: by 10.227.145.203 with SMTP id e11mr3129660wbv.134.1285066975635;
	Tue, 21 Sep 2010 04:02:55 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.157.145 with HTTP; Tue, 21 Sep 2010 04:02:35 -0700 (PDT)
In-Reply-To: <4C98854C.6030002@zetam.org>
References: <AANLkTinSRiV-4Jz34-S-jwLr6yPheo=Q==mOTLFz5eZF@mail.gmail.com>
	<4C98854C.6030002@zetam.org>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 21 Sep 2010 16:32:35 +0530
Message-ID: <AANLkTinTYFrij1QiE95EXE+DT7AB7DUWeXdzvKeHGc3-@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 bzr mainline make error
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
X-List-Received-Date: Tue, 21 Sep 2010 11:03:08 -0000

On Tue, Sep 21, 2010 at 15:43, Yves Blusseau <blusseau@zetam.org> wrote:
>
>
> Le 21/09/2010 10:38, KESHAV P.R. a =C3=A9crit :
>>
>> Grub2 bzr mainline rev 2830 does not compile for both x86_64-efi and
>> i386-pc. Seems like some error due to gnulib. I have attached the
>> output while compiling for x86_64-efi.
>
> One include what wrong. Corrected in revision 2835.
>

New error

bison -d -p grub_script_yy -b grub_script ../grub-core/script/parser.y
flex -o grub_script.yy.c --header-file=3Dgrub_script.yy.h
../grub-core/script/yylex.l
gcc -E -DHAVE_CONFIG_H -I. -I..  -Wall -W -I./include -DGRUB_UTIL=3D1
-DGRUB_LIBDIR=3D\"/usr/lib/grub\" -DLOCALEDIR=3D\"/usr/share/locale\"
-DGRUB_MACHINE_EFI=3D1 -DGRUB_MACHINE=3DX86_64_EFI
-DGRUB_FILE=3D\"grub_script.tab.h\" -I. -I.. -I. -I.. -I../include
-I./include -I./grub-core/gnulib -I../grub-core/lib/libgcrypt_wrap   \
  -D'GRUB_MOD_INIT(x)=3D@MARKER@x@' grub_script.tab.h grub_script.yy.h
../util/misc.c ../grub-core/kern/misc.c ../grub-core/kern/emu/mm.c
../grub-core/kern/emu/misc.c ../grub-core/kern/emu/getroot.c
../grub-core/kern/emu/hostdisk.c ../grub-core/commands/blocklist.c
../grub-core/commands/extcmd.c ../grub-core/commands/ls.c
../grub-core/disk/dmraid_nvidia.c ../grub-core/disk/loopback.c
../grub-core/disk/lvm.c ../grub-core/disk/mdraid_linux.c
../grub-core/disk/mdraid1x_linux.c ../grub-core/disk/raid5_recover.c
../grub-core/disk/raid6_recover.c ../grub-core/disk/raid.c
../grub-core/fs/affs.c ../grub-core/fs/afs_be.c ../grub-core/fs/afs.c
../grub-core/fs/befs_be.c ../grub-core/fs/befs.c
../grub-core/fs/btrfs.c ../grub-core/fs/cpio.c ../grub-core/fs/ext2.c
../grub-core/fs/fat.c ../grub-core/fs/fshelp.c ../grub-core/fs/hfs.c
../grub-core/fs/hfsplus.c ../grub-core/fs/iso9660.c
../grub-core/fs/jfs.c ../grub-core/fs/minix.c ../grub-core/fs/minix2.c
../grub-core/fs/nilfs2.c ../grub-core/fs/ntfs.c
../grub-core/fs/ntfscomp.c ../grub-core/fs/reiserfs.c
../grub-core/fs/sfs.c ../grub-core/fs/tar.c ../grub-core/fs/udf.c
../grub-core/fs/ufs2.c ../grub-core/fs/ufs.c ../grub-core/fs/xfs.c
../grub-core/kern/command.c ../grub-core/kern/device.c
../grub-core/kern/disk.c ../grub-core/kern/env.c
../grub-core/kern/err.c ../grub-core/kern/file.c
../grub-core/kern/fs.c ../grub-core/kern/list.c
../grub-core/kern/partition.c ../grub-core/lib/arg.c
../grub-core/lib/crypto.c ../grub-core/lib/envblk.c
../grub-core/lib/hexdump.c
../grub-core/lib/libgcrypt-grub/cipher/sha512.c
../grub-core/lib/libgcrypt-grub/cipher/crc.c ../grub-core/lib/LzFind.c
../grub-core/lib/LzmaEnc.c ../grub-core/lib/pbkdf2.c
../grub-core/normal/datetime.c ../grub-core/normal/misc.c
../grub-core/partmap/acorn.c ../grub-core/partmap/amiga.c
../grub-core/partmap/apple.c ../grub-core/partmap/gpt.c
../grub-core/partmap/msdos.c ../grub-core/partmap/sun.c
../grub-core/partmap/sunpc.c ../grub-core/partmap/bsdlabel.c
../grub-core/script/function.c ../grub-core/script/lexer.c
../grub-core/script/main.c ../grub-core/script/script.c
../grub-core/script/argv.c > libgrub.pp || (rm -f libgrub.pp; exit 1)
../util/misc.c:47:22: fatal error: progname.h: No such file or directory
compilation terminated.
make: *** [libgrub.pp] Error 1

and a minor issue in util/grub-install.in

--bootloader_id=3D*)
      bootloader_id=3D`echo "$option" | sed 's/--bootloader_id=3D//'` ;;

should be --bootloader-id not --bootloader_id .

Regards.

Keshav

