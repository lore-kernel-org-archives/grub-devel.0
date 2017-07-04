Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dSRvH-0006eR-FM
	for mharc-grub-devel@gnu.org; Tue, 04 Jul 2017 13:47:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50868)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dSRvE-0006eL-In
	for grub-devel@gnu.org; Tue, 04 Jul 2017 13:47:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dSRvD-0001dG-Aa
	for grub-devel@gnu.org; Tue, 04 Jul 2017 13:47:36 -0400
Received: from mail-wr0-x22b.google.com ([2a00:1450:400c:c0c::22b]:34806)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dSRvD-0001af-1p
	for grub-devel@gnu.org; Tue, 04 Jul 2017 13:47:35 -0400
Received: by mail-wr0-x22b.google.com with SMTP id 77so252331495wrb.1
	for <grub-devel@gnu.org>; Tue, 04 Jul 2017 10:47:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=XuqNn1nbipptsl5RMKlvlqC2CMit8jgC4kDWNIMl9FI=;
	b=HWW4fsFvgd/MQEaoJ9U3PERTJN1K3VjSJ3qzmEcXVROzoE4Ce81UyZihxHsV0OSFWy
	iDmKpn90UcBlTL1Jvxz4hMNzM+P3rY5rTEqGdN+jJh36HGxr62nz+XulrvSnpSWQX2HQ
	yT2aLXQhXZW+RLlfM+QsSrV372MiqnkDICODU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=XuqNn1nbipptsl5RMKlvlqC2CMit8jgC4kDWNIMl9FI=;
	b=DbxpWgxH338X46k6mjebZUvw3SclAVUlcYYyp6pk9azi1exYi5GhSSJ3K5zvSiEQ0o
	nJZR56+xc5glMCvcjymM8MSUtwtFtaGoB0hgN+QFyYvjrV+47ax5MjHiWLtzswtlr1It
	wNkE+039/nw5eZmC/jiTqYAkkDv70NDiJVd+pYx/jtYbLS+cROix0Z3fYRpmUmlbS485
	+3Dvulw9jhXP+c93vF+OWQveeiSXbUhr0qUazyU4eoKImLTC4xzzoM7r7taUxGTKvROb
	8JFhURg6aMdqWNeL4IOoz+tro2DLGuSeoOxUio4wIWGYeayf7lYbaPNnQsadp/he/ZEO
	qctA==
X-Gm-Message-State: AKS2vOy9F9sJEHA/Bgo1kkJd+ThXokSfeBMqvEnTa+Oc7209b+dAZdeQ
	VCziokpIUS7/+EFhpIMSDg==
X-Received: by 10.223.174.147 with SMTP id y19mr40445900wrc.155.1499190452169; 
	Tue, 04 Jul 2017 10:47:32 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	k45sm21246380wrk.45.2017.07.04.10.47.31
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 04 Jul 2017 10:47:31 -0700 (PDT)
Date: Tue, 4 Jul 2017 18:47:30 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Paul Menzel <paulepanter@users.sourceforge.net>
Subject: Re: Build failure on ppc64le
Message-ID: <20170704174730.GU26676@bivouac.eciton.net>
References: <1498912865.1696.18.camel@users.sourceforge.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <1498912865.1696.18.camel@users.sourceforge.net>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22b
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
X-List-Received-Date: Tue, 04 Jul 2017 17:47:37 -0000

On Sat, Jul 01, 2017 at 02:41:05PM +0200, Paul Menzel wrote:
> Dear GRUB folks,
>=20
> Building GRUB at commit 7346682 (Allow GRUB to mount ext2/3/4
> filesystems that have the encryption feature.)=C2=A0for the platform
> `powerpc-ieee1275` with Ubuntu 16.04.02 LTS (Xenial Xerus) on such a
> machine (ppc64le), fails with the error below.
>=20
> ```
> $ ./autogen.sh
> $ ./configure
> $ make
> [=E2=80=A6]
> gcc -Os -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts -Wcom=
ment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wfloa=
t-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit -Wimp=
licit-function-declaration -Wimplicit-int -Wmain -Wmissing-braces -Wmissing=
-format-attribute -Wmultichar -Wparentheses -Wreturn-type -Wsequence-point =
-Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pragmas -Wunused -Wu=
nused-function -Wunused-label -Wunused-parameter -Wunused-value=C2=A0=C2=A0=
-Wunused-variable -Wwrite-strings -Wnested-externs -Wstrict-prototypes -g -=
Wredundant-decls -Wmissing-prototypes -Wmissing-declarations -Wcast-align=
=C2=A0=C2=A0-Wextra -Wattributes -Wendif-labels -Winit-self -Wint-to-pointe=
r-cast -Winvalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvl=
a -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-regi=
ster-var -Wpointer-sign -Wmissing-include-dirs -Wmissing-prototypes -Wmissi=
ng-declarations -Wformat=3D2 -mbig-endian -m32 -freg-struct-return -msoft-f=
loat -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables -fno-unwind-tables=
 -Qn -fno-stack-protector -Wtrampolines -Werror=C2=A0=C2=A0-mcpu=3Dpowerpc =
-ffreestanding=C2=A0=C2=A0=C2=A0-mbig-endian -m32 -Wl,--build-id=3Dnone=C2=
=A0=C2=A0-nostdlib -Wl,-N -Wl,-Ttext,0x200000=C2=A0=C2=A0=C2=A0-o kernel.ex=
ec kern/powerpc/ieee1275/kernel_exec-startup.o kern/powerpc/kernel_exec-cac=
he.o kern/powerpc/kernel_exec-dl.o kern/powerpc/kernel_exec-compiler-rt.o d=
isk/ieee1275/kernel_exec-ofdisk.o kern/ieee1275/kernel_exec-cmain.o kern/ie=
ee1275/kernel_exec-ieee1275.o kern/ieee1275/kernel_exec-mmap.o kern/ieee127=
5/kernel_exec-openfw.o term/ieee1275/kernel_exec-console.o kern/ieee1275/ke=
rnel_exec-init.o term/kernel_exec-terminfo.o term/kernel_exec-tparm.o comma=
nds/kernel_exec-extcmd.o lib/kernel_exec-arg.o kern/kernel_exec-compiler-rt=
=2Eo kern/kernel_exec-mm.o kern/kernel_exec-time.o kern/generic/kernel_exec=
-millisleep.o kern/kernel_exec-command.o kern/kernel_exec-corecmd.o kern/ke=
rnel_exec-device.o kern/kernel_exec-disk.o kern/kernel_exec-dl.o kern/kerne=
l_exec-env.o kern/kernel_exec-err.o kern/kernel_exec-file.o kern/kernel_exe=
c-fs.o kern/kernel_exec-list.o kern/kernel_exec-main.o kern/kernel_exec-mis=
c.o kern/kernel_exec-parser.o kern/kernel_exec-partition.o kern/kernel_exec=
-rescue_parser.o kern/kernel_exec-rescue_reader.o kern/kernel_exec-term.o k=
ernel_exec-symlist.o
> kernel_exec-symlist.o:(.data+0x214): undefined reference to `grub_arch_sy=
nc_dma_caches'
> collect2: error: ld returned 1 exit status
> [=E2=80=A6]
> ```

Yeah, this is related to the same change that broke arm64:
http://lists.gnu.org/archive/html/grub-devel/2017-05/msg00043.html

If ppc64le does not require any manual DMA cache synchronization,
you could probably just add something like:

diff --git a/include/grub/cache.h b/include/grub/cache.h
index 1c98ce270..c99316e09 100644
--- a/include/grub/cache.h
+++ b/include/grub/cache.h
@@ -34,7 +34,8 @@ void EXPORT_FUNC(grub_arch_sync_caches) (void
*address, grub_size_t len);
 #endif

 #ifndef GRUB_MACHINE_EMU
 -#if defined (__i386__) || defined (__x86_64__)
 +#if defined (__i386__) || defined (__x86_64__) || (defined (__PPC64__) &&=
 \
 + defined (__LITTLE_ENDIAN__))
   static inline void
   grub_arch_sync_dma_caches (volatile void *address __attribute__ ((unused=
)),
                              grub_size_t len __attribute__ ((unused)))

/
    Leif

