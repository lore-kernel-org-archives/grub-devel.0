Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OnuEJ-0002ty-CI
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 10:11:59 -0400
Received: from [140.186.70.92] (port=60779 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OnuEG-0002r4-21
	for grub-devel@gnu.org; Tue, 24 Aug 2010 10:11:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnuEE-00072s-P3
	for grub-devel@gnu.org; Tue, 24 Aug 2010 10:11:55 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:45178)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnuEE-00072c-KO
	for grub-devel@gnu.org; Tue, 24 Aug 2010 10:11:54 -0400
Received: by wwc33 with SMTP id 33so1115835wwc.30
	for <grub-devel@gnu.org>; Tue, 24 Aug 2010 07:11:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=vKVDE+Spag4Fh2bXvAVuQc7oR+egZdi7WQfs4KoukPs=;
	b=LlXmwVl76miYoNRicCyq/pgrj76769hgjbYOC20+UCbr5TRGPs25ZBx5S8lbGHDvJm
	CSa70YbTyJ5ToWG43z3LrpKhcQs/vTFir6Oo1PvHOXNoaJWZFjl2Kkp176Ids4m+mpFg
	Z8qeDrObMtw/7hOUuxSAe5nJYtBoR/9gm1u4A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=PTH6Q9u4QmSTy/cTGCms5tk8uXFqVlgfKq6WSUG+cwlnOe8MZ0GmFPqUGmOzF1H001
	bvrupnibVNxBkUygaFrCtyiDWW5DoRoiDLvGK3sjXSr6qqhBZyRgBlkGYy9FkVZB6P5l
	ARDxFrIHHkMisK2Ym3P5LHC8TL12dHfVznZNI=
Received: by 10.227.156.202 with SMTP id y10mr6044772wbw.48.1282659113935;
	Tue, 24 Aug 2010 07:11:53 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Tue, 24 Aug 2010 07:11:33 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 24 Aug 2010 19:41:33 +0530
Message-ID: <AANLkTin=6G8xiibdnUR9XzZH_v7Pv1p5ADKiUK33zL_m@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Completely disable graphics support in grub2 x86_64-efi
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
X-List-Received-Date: Tue, 24 Aug 2010 14:11:57 -0000

I am getting these errors when grub.efi is started but before the menu
comes up :-


error: no such device found
(3 times)
error: no suitable mode found
error: no video mode activated


using this config :-


insmod efi_gop
insmod efi_uga
insmod font

if loadfont ${prefix}/unifont.pf2
then
   insmod gfxterm
   set gfxmode="1280x800x32,1024x768x32,800x600x32,640x480x32,1280x800,1024x768,800x600,640x480"
   set gfxpayload=keep
   terminal_output gfxterm

   set color_normal=light-blue/black
   set color_highlight=light-cyan/blue

   insmod png
   background_image ${prefix}/archlinux.png
fi

insmod part_gpt
insmod fat
insmod ext2

set timeout=5
set default=0

search --file --set=arch64 --no-floppy /vmlinuz26

set _kernel_flags="nomodeset add_efi_memmap"
set _rootfstype="ext4"

menuentry "Arch Linux 2.6.35.3-ARCH" {
linux (${arch64})/vmlinuz26
root=/dev/disk/by-uuid/0cc6e472-7f98-42ff-b7f3-309b641377ad
rootfstype=${_rootfstype} ro ${_kernel_flags}
initrd (${arch64})/kernel26.img
}

menuentry  "Arch Linux 2.6.35.3-ARCH Fallback" {
linux (${arch64})/vmlinuz26
root=/dev/disk/by-uuid/0cc6e472-7f98-42ff-b7f3-309b641377ad
rootfstype=${_rootfstype} ro ${_kernel_flags}
initrd (${arch64})/kernel26-fallback.img
}


The menu colors come up properly but no background image is shown.
While booting no kernel boot messages are displayed.

Without the gfx related lines (config file starting from "insmod part_gpt" ),

(before menu)
error: no such device found
(3 times)

(while booting)
error: no suitable mode found
Booting however

No menu color change and no kernel boot messages. I am using 64-bit
UEFI 2.1 firmware (Tianocore EDK1 DUET UEFI64). How do I resolve this?
I want to see the kernel boot messages and be able to boot into
terminal (runlevel or init 3), not particular about grub2 menu colors
or background image. Thanks in advance.

