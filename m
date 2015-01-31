Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHWj5-0002s1-RY
	for mharc-grub-devel@gnu.org; Sat, 31 Jan 2015 07:00:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43607)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHWj1-0002rR-K9
	for grub-devel@gnu.org; Sat, 31 Jan 2015 07:00:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHWj0-0005Xu-Ab
	for grub-devel@gnu.org; Sat, 31 Jan 2015 07:00:31 -0500
Received: from mail-wg0-x232.google.com ([2a00:1450:400c:c00::232]:36902)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YHWiz-0005Xb-Uu
	for grub-devel@gnu.org; Sat, 31 Jan 2015 07:00:30 -0500
Received: by mail-wg0-f50.google.com with SMTP id b13so31015954wgh.9
	for <grub-devel@gnu.org>; Sat, 31 Jan 2015 04:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=t0wBObL/vrnkzDBILgFoZPvf807zzF3fbPCFeBb7HL8=;
	b=v4Rt8gAZLGq8rz5UVbZZVPk5yfHMC5eLe2tDojcjFOSbU15FKCZlCmIGHq/TULVx00
	p0j3UERJL/LUeD37xpKP5ttDGd1pszxiETvTgzsJid76zrxZ4na2OFwEHH7ARhys5eYK
	uZ+uxlk5KPt8WCMruJa2rYJjcADXNZhWmy9qa96v1Gr3f1FOdfKitzXQyRcNdl3xrkcG
	cnNALxWm6qSlxbPdN0PKNGHzKnLjSTYxX/gZ6PoMCvBmfbPUIaZIG5dMSdy91demWBz4
	FfV7gLOzUHrG501ofNkm2xAdFmqUmoEsOg042dzfIlR0LA5WLOcnubNGoYx/DJh9FLag
	Jt5Q==
MIME-Version: 1.0
X-Received: by 10.180.74.205 with SMTP id w13mr4775959wiv.1.1422705629131;
	Sat, 31 Jan 2015 04:00:29 -0800 (PST)
Received: by 10.194.205.200 with HTTP; Sat, 31 Jan 2015 04:00:29 -0800 (PST)
In-Reply-To: <20150131114509.GN4278@bivouac.eciton.net>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
	<20150131114509.GN4278@bivouac.eciton.net>
Date: Sat, 31 Jan 2015 13:00:29 +0100
Message-ID: <CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::232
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
X-List-Received-Date: Sat, 31 Jan 2015 12:00:33 -0000

The configure line:
./configure --host arm-linux-gnueabihf CFLAGS='-static-libgcc
-Wl,-static' TARGET_CFLAGS='-O3'

My compiler is gcc-linaro-arm-linux-gnueabihf-4.9-2014.09 (
http://releases.linaro.org/14.09/components/toolchain/binaries )

gcc -v :
Using built-in specs.
COLLECT_GCC=./prebuilts/gcc/linux-x86/arm/arm-linux-gnueabihf-4.9/bin/arm-linux-gnueabihf-gcc
COLLECT_LTO_WRAPPER=/media/Data/repositories/git/bigG/prebuilts/gcc/linux-x86/arm/arm-linux-gnueabihf-4.9/bin/../libexec/gcc/arm-linux-gnueabihf/4.9.2/lto-wrapper
Target: arm-linux-gnueabihf
Configured with:
/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/src/gcc-linaro-4.9-2014.09/configure
--build=i686-build_pc-linux-gnu --host=i686-build_pc-linux-gnu
--target=arm-linux-gnueabihf
--prefix=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/install
--with-sysroot=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/install/arm-linux-gnueabihf/libc
--enable-languages=c,c++,fortran --disable-multilib --enable-multiarch
--with-arch=armv7-a --with-tune=cortex-a9 --with-fpu=vfpv3-d16
--with-float=hard --with-pkgversion='crosstool-NG
linaro-1.13.1-4.9-2014.09 - Linaro GCC 4.9-2014.09'
--with-bugurl=https://bugs.launchpad.net/gcc-linaro
--enable-__cxa_atexit --enable-libmudflap --enable-libgomp
--enable-libssp
--with-gmp=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
--with-mpfr=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
--with-mpc=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
--with-isl=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
--with-cloog=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
--with-libelf=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/.build/arm-linux-gnueabihf/build/static
--enable-threads=posix --disable-libstdcxx-pch
--enable-linker-build-id --enable-plugin --enable-gold
--with-local-prefix=/cbuild/slaves/oorts/crosstool-ng/builds/arm-linux-gnueabihf-linux/install/arm-linux-gnueabihf/libc
--enable-c99 --enable-long-long --with-mode=thumb --disable-multilib
--with-float=hard
Thread model: posix
gcc version 4.9.2 20140904 (prerelease) (crosstool-NG
linaro-1.13.1-4.9-2014.09 - Linaro GCC 4.9-2014.09)

Michael

On Sat, Jan 31, 2015 at 12:45 PM, Leif Lindholm
<leif.lindholm@linaro.org> wrote:
> On Sat, Jan 31, 2015 at 12:35:34PM +0100, Michael Zimmermann wrote:
>> when compiling grub with O2 or O3 on a ARM target mkimage fails with
>> "error: relocation4 X is not implemented yet" for
>> R_ARM_THM_MOVT_ABS and R_ARM_THM_MOVW_ABS_NC (thumb)
>> or R_ARM_MOVW_ABS and R_ARM_MOVW_ABS_NC (arm)
>
> To help me try to reproduce:
> What are your complete config options (how are you adding the -O2/O3)?
> What toolchain version (output of gcc -v)?
> And (for my own curiosity) which Linux distribution?
>
> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

