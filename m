Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vx5bj-0007Ba-Jl
	for mharc-grub-devel@gnu.org; Sat, 28 Dec 2013 20:55:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58988)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vx5bb-0007B1-I4
	for grub-devel@gnu.org; Sat, 28 Dec 2013 20:55:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vx5bV-0000er-H9
	for grub-devel@gnu.org; Sat, 28 Dec 2013 20:55:51 -0500
Received: from mail-ig0-f173.google.com ([209.85.213.173]:60293)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1Vx5bV-0000en-CG
	for grub-devel@gnu.org; Sat, 28 Dec 2013 20:55:45 -0500
Received: by mail-ig0-f173.google.com with SMTP id uq10so32836703igb.0
	for <grub-devel@gnu.org>; Sat, 28 Dec 2013 17:55:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=CzRtesLpnVtxOIDP9eWWdtA/5A+LkpWeK+WLDlxkxPM=;
	b=HvXZnCuqBqr+dKlLqXigm9T1kUbS/jbuo29yJx7fjF94iJeop4UtH/53ITd2sC2hwk
	9WUcKfMHc6klAJjR6wOkSLGWfAGtnC3FYOy5EzJzTmOxPjVkRjpJ2ra+PTWqubV6eABl
	F+2w9ZlNDepDA6gPaHj7bbH+/9QyNNeJErwkYXY2sRMbwS+hwXHA5ERoU6UtZr+AS6oS
	amrXMU3BEmP4Zyy5j9v876b8VK8FV7HOYyE8rNL8Lai45S7uUK7GfViNdiKFiBj9aUxf
	JRXczq+i8b1vLqOwPCXSATm44DBEFKnVFGluQnmp7eLgGK/lTp7g0yNOqWnlWwgb1Fhp
	Z96Q==
X-Gm-Message-State: ALoCoQkg1/DqtzkbBfe4c1Cb058sBqGNug0Z+sX3dPIYOJnHpn/Wd1VltXZj+8RZWn6pn9I6eOwv
MIME-Version: 1.0
X-Received: by 10.50.227.139 with SMTP id sa11mr30820354igc.46.1388282144239; 
	Sat, 28 Dec 2013 17:55:44 -0800 (PST)
Received: by 10.64.172.133 with HTTP; Sat, 28 Dec 2013 17:55:44 -0800 (PST)
In-Reply-To: <1388257239.918.92.camel@opensuse.site>
References: <1388171255.918.80.camel@opensuse.site> <52BF0657.806@gmail.com>
	<1388252883.918.88.camel@opensuse.site>
	<1388257239.918.92.camel@opensuse.site>
Date: Sun, 29 Dec 2013 01:55:44 +0000
Message-ID: <CAF7UmSxjGcM5EQ8emMAaoQ8f_Cb7Qrf51k5vkuQzAWS0Sj8qkg@mail.gmail.com>
Subject: Re: aarch64: relocation 0x105 is not implemented yet.
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.213.173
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
X-List-Received-Date: Sun, 29 Dec 2013 01:55:57 -0000

Hi Andrey,

On 28 December 2013 19:00, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
>> > On 27.12.2013 20:07, Andrey Borzenkov wrote:
>> > > I tried to build RPM for aarch64; it fails building image with
>> > >
>> > > [ 1273s] + ./grub-mkimage -O arm64-efi -o grub.efi --prefix= -d
>> > > grub-core all_video boot cat chain configfile echo efinet font gfxmenu
>> > > gfxterm gzio halt iso9660 jpeg minicmd normal part_apple part_msdos
>> > > part_gpt password_pbkdf2 png reboot search search_fs_uuid search_fs_file
>> > > search_label sleep test video fat loadenv linux ext2 btrfs ext2 xfs jfs
>> > > reiserfs efinet tftp mdraid09 mdraid1x lvm
>> > > [ 1273s] ./grub-mkimage: error: relocation 0x105 is not implemented yet.
>> > >
>> > This shouldn't happen as those relocation assume 32-bit range. Is
>> > -mcmodel=large properly passed?
>>
>> Looks like some files are compiled without it
>>
>> [  992s] gcc -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W
>> -I../../include -I../include  -DGRUB_MACHINE_EFI=1
>> -DGRUB_MACHINE=ARM64_EFI -nostdinc
>> -isystem /usr/lib64/gcc/aarch64-suse-linux/4.8/include -DGRUB_FILE=
>> \"lib/setjmp.S\" -I. -I../../grub-core -I.. -I../.. -I../../include
>> -I../include -I../../grub-core/lib/libgcrypt-grub/src/     -g
>> -DGRUB_FILE=\"lib/setjmp.S\" -I. -I../../grub-core -I.. -I../..
>> -I../../include -I../include -I../../grub-core/lib/libgcrypt-grub/src/
>> -DASM_FILE=1    -fno-strict-aliasing -fno-inline-functions-called-once
>> -MT lib/setjmp_module-setjmp.o -MD -MP -MF
>> lib/.deps-core/setjmp_module-setjmp.Tpo -c -o lib/setjmp_module-setjmp.o
>> `test -f 'lib/setjmp.S' || echo '../../grub-core/'`lib/setjmp.S
>>
>> [ 1161s] gcc -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W
>> -I../../include -I../include  -DGRUB_MACHINE_EFI=1
>> -DGRUB_MACHINE=ARM64_EFI -nostdinc
>> -isystem /usr/lib64/gcc/aarch64-suse-linux/4.8/include -DGRUB_FILE=
>> \"kern/arm64/efi/startup.S\" -I. -I../../grub-core -I.. -I../..
>> -I../../include -I../include -I../../grub-core/lib/libgcrypt-grub/src/
>> -DGRUB_KERNEL=1   -g -DGRUB_FILE=\"kern/arm64/efi/startup.S\" -I.
>> -I../../grub-core -I.. -I../.. -I../../include -I../include
>> -I../../grub-core/lib/libgcrypt-grub/src/ -DASM_FILE=1
>> -fno-strict-aliasing -fno-inline-functions-called-once  -MT
>> kern/arm64/efi/kernel_exec-startup.o -MD -MP -MF
>> kern/arm64/efi/.deps-core/kernel_exec-startup.Tpo -c -o
>> kern/arm64/efi/kernel_exec-startup.o `test -f 'kern/arm64/efi/startup.S'
>> || echo '../../grub-core/'`kern/arm64/efi/startup.S
>>
>> [ 1163s] gcc -DHAVE_CONFIG_H -I. -I../../grub-core -I..  -Wall -W
>> -I../../include -I../include  -DGRUB_MACHINE_EFI=1
>> -DGRUB_MACHINE=ARM64_EFI -nostdinc
>> -isystem /usr/lib64/gcc/aarch64-suse-linux/4.8/include -DGRUB_FILE=
>> \"kern/arm64/cache_flush.S\" -I. -I../../grub-core -I.. -I../..
>> -I../../include -I../include -I../../grub-core/lib/libgcrypt-grub/src/
>> -DGRUB_KERNEL=1   -g -DGRUB_FILE=\"kern/arm64/cache_flush.S\" -I.
>> -I../../grub-core -I.. -I../.. -I../../include -I../include
>> -I../../grub-core/lib/libgcrypt-grub/src/ -DASM_FILE=1
>> -fno-strict-aliasing -fno-inline-functions-called-once  -MT
>> kern/arm64/kernel_exec-cache_flush.o -MD -MP -MF
>> kern/arm64/.deps-core/kernel_exec-cache_flush.Tpo -c -o
>> kern/arm64/kernel_exec-cache_flush.o `test -f 'kern/arm64/cache_flush.S'
>> || echo '../../grub-core/'`kern/arm64/cache_flush.S
>>
>
> Still the same even after adding -mcmodel=large to CCASFLAGS.

This shouldn't matter for asm though: it's a compiler option instructing the
compiler what code sequences to use for indirect calls/accesses.

> Is it
> possible that compiler generates small relocation where appropriate even
> with -mcmodel=large?

It shouldn't, but difficult to say without knowing more details.
Can you run the mkimage with -v and pinpoint the triggering module?

/
   Leif

