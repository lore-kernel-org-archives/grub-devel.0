Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHWk7-0003JU-13
	for mharc-grub-devel@gnu.org; Sat, 31 Jan 2015 07:01:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44181)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHWk4-0003JO-HZ
	for grub-devel@gnu.org; Sat, 31 Jan 2015 07:01:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHWk3-0005xa-Ex
	for grub-devel@gnu.org; Sat, 31 Jan 2015 07:01:36 -0500
Received: from mail-wi0-x22e.google.com ([2a00:1450:400c:c05::22e]:39494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHWk3-0005xK-8e
	for grub-devel@gnu.org; Sat, 31 Jan 2015 07:01:35 -0500
Received: by mail-wi0-f174.google.com with SMTP id n3so8074597wiv.1
	for <grub-devel@gnu.org>; Sat, 31 Jan 2015 04:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=6/8oaMcFDjxk/BnYinPaB5wdo0jExSwOY+QE3stz/vE=;
	b=HmZjtTewC3WFCdTQw5d4mPvhiwd3OWWnW3dQZxHwrB9/Y6Vum8Mi9/IlBEa/G+E0zI
	G5i2fmlFCJr0AmsS+c/p1Uu0C1iib67Gbehb+Y75M0FMgyeRpIxMdHl7H7PkQrJbUGp+
	X2vKUDhAqW2Beq9SV8JF2my/axl6pxzcoVWTgUHe0UexjX3F8zYAT2FtAAz/hdLQDqV2
	4OdhoGbYj1VKMNezgM4BCf+nBJgFuxUrxKIuWbAlMXqu9Rgo/tcj8cjkaGoLcBQ5sRMt
	ks9TNa4zcfWtAU5deyvyhemtmI9vSguWXctMpg21W7zBZ0h9iePGbPZV4jQKdseUiYxt
	17Xw==
MIME-Version: 1.0
X-Received: by 10.195.17.137 with SMTP id ge9mr17286151wjd.44.1422705694489;
	Sat, 31 Jan 2015 04:01:34 -0800 (PST)
Received: by 10.194.205.200 with HTTP; Sat, 31 Jan 2015 04:01:34 -0800 (PST)
In-Reply-To: <CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
	<20150131114509.GN4278@bivouac.eciton.net>
	<CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
Date: Sat, 31 Jan 2015 13:01:34 +0100
Message-ID: <CAN9vWDJLYZrbWyqE3HKviiKDA98Ok0+DH_vZttWGmGZSFEAbsQ@mail.gmail.com>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22e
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
X-List-Received-Date: Sat, 31 Jan 2015 12:01:37 -0000

I forgot the Linux distro: (it doesn't matter since I'm cross
compiling) Ubuntu 14.10

On Sat, Jan 31, 2015 at 1:00 PM, Michael Zimmermann
<sigmaepsilon92@gmail.com> wrote:
> The configure line:
> ./configure --host arm-linux-gnueabihf CFLAGS='-static-libgcc
> -Wl,-static' TARGET_CFLAGS='-O3'
>
> My compiler is gcc-linaro-arm-linux-gnueabihf-4.9-2014.09 (
> http://releases.linaro.org/14.09/components/toolchain/binaries )
>
> gcc -v :
> Using built-in specs.
> COLLECT_GCC=./prebuilts/gcc/linux-x86/arm/arm-linux-gnueabihf-4.9/bin/arm-linux-gnueabihf-gcc
> COLLECT_LTO_WRAPPER=/media/Data/repositories/git/bigG/prebuilts/gcc/linux-x86/arm/arm-linux-gnueabihf-4.9/bin/../libexec/gcc/arm-linux-gnueabihf/4.9.2/lto-wrapper
> Target: arm-linux-gnueabihf
> Configured with:
> /cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/src/gcc-linaro-4.9-2014.09/configure
> --build=i686-build_pc-linux-gnu --host=i686-build_pc-linux-gnu
> --target=arm-linux-gnueabihf
> --prefix=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/install
> --with-sysroot=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/install/arm-linux-gnueabihf/libc
> --enable-languages=c,c++,fortran --disable-multilib --enable-multiarch
> --with-arch=armv7-a --with-tune=cortex-a9 --with-fpu=vfpv3-d16
> --with-float=hard --with-pkgversion='crosstool-NG
> linaro-1.13.1-4.9-2014.09 - Linaro GCC 4.9-2014.09'
> --with-bugurl=https://bugs.launchpad.net/gcc-linaro
> --enable-__cxa_atexit --enable-libmudflap --enable-libgomp
> --enable-libssp
> --with-gmp=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
> --with-mpfr=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
> --with-mpc=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
> --with-isl=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
> --with-cloog=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
> --with-libelf=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
> --enable-threads=posix --disable-libstdcxx-pch
> --enable-linker-build-id --enable-plugin --enable-gold
> --with-local-prefix=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/install/arm-linux-gnueabihf/libc
> --enable-c99 --enable-long-long --with-mode=thumb --disable-multilib
> --with-float=hard
> Thread model: posix
> gcc version 4.9.2 20140904 (prerelease) (crosstool-NG
> linaro-1.13.1-4.9-2014.09 - Linaro GCC 4.9-2014.09)
>
> Michael
>
> On Sat, Jan 31, 2015 at 12:45 PM, Leif Lindholm
> <leif.lindholm@linaro.org> wrote:
>> On Sat, Jan 31, 2015 at 12:35:34PM +0100, Michael Zimmermann wrote:
>>> when compiling grub with O2 or O3 on a ARM target mkimage fails with
>>> "error: relocation4 X is not implemented yet" for
>>> R_ARM_THM_MOVT_ABS and R_ARM_THM_MOVW_ABS_NC (thumb)
>>> or R_ARM_MOVW_ABS and R_ARM_MOVW_ABS_NC (arm)
>>
>> To help me try to reproduce:
>> What are your complete config options (how are you adding the -O2/O3)?
>> What toolchain version (output of gcc -v)?
>> And (for my own curiosity) which Linux distribution?
>>
>> /
>>     Leif
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel

