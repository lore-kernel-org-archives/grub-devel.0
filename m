Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dStse-00034G-IU
	for mharc-grub-devel@gnu.org; Wed, 05 Jul 2017 19:38:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48694)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dStsb-00033s-VI
	for grub-devel@gnu.org; Wed, 05 Jul 2017 19:38:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dStsa-0002xd-Bv
	for grub-devel@gnu.org; Wed, 05 Jul 2017 19:38:46 -0400
Received: from mail-yb0-x22a.google.com ([2607:f8b0:4002:c09::22a]:33838)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dStsa-0002uz-4r
	for grub-devel@gnu.org; Wed, 05 Jul 2017 19:38:44 -0400
Received: by mail-yb0-x22a.google.com with SMTP id e201so1195961ybb.1
	for <grub-devel@gnu.org>; Wed, 05 Jul 2017 16:38:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=HsLWACdsiAglaOZxO9qJmPHNKO8GrmAKJIW8ZBA7Zpw=;
	b=BeWCq07FocSdzJbxBJmvIqpkZpnF3t0YqpJ+UVpkdj35rmQWkhzSNoq7CxRa6PvGOz
	ivmZ6/FO0NaueRFH+GTLCRWpW8xVtfuzLxPoRpsbaAy8jWIiwzO9SC11i08jf6vGoDyJ
	c2GkygKU7YL6N0b8x5SlNpmp0Ee79wpwAuzuptdFpDYEc50tjPUf80Ave8uyv5SphAxr
	j29AtbvJirqU5gBT6EWtI2K6lLMPKOX6PTJFzTz2V9xHEd488FEzrb1zWYrFIU8P3qdQ
	BEujkhPKcMyfYOvW9Ij5rcwT0PhIao2HWZkHQQSSEyFYKoMCFP75QtqoGiAJc4QE4ZQk
	B/FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=HsLWACdsiAglaOZxO9qJmPHNKO8GrmAKJIW8ZBA7Zpw=;
	b=gCdzOwDTRIoJRvOOhER52jvffgYMwqzXmp2LLLDgoKVD7Tg4BEghY/Zopa3SArPyUR
	B+vARp2ZPWSmVviTRvnQcsTdx/D5YARy9Zo9BtHH161AmV4DdVtQmEcSrEhh4PXgPeBn
	4XnX8YPHZLeR5NpJaIXYwXSi4Yks4gypb+yDHHkyatNo8kzRZ0PdOUgKkVM0AsVh4ctD
	0q3MJXm8N39BM1cHp5TiVV3kyRtaEhd7Ep/+HTHM3nPE5sszQUFPJzzJdMKO86fCZT6p
	rtxh9SHcY6/SBMp/Na/KQV5dkz5w0bW5eBzWz3nfW/HzXPzjaFUhJ+iddw0d+7faErnN
	1gwg==
X-Gm-Message-State: AIVw112dTuHXo0f/zMPTyW57GTRFKBBhOnZd5dRnzKLPTsa+7gjDdnjL
	4CssdnhT5yB7pbhuY9OOG+Ro5CIEFJtR
X-Received: by 10.37.75.198 with SMTP id y189mr463994yba.225.1499297921367;
	Wed, 05 Jul 2017 16:38:41 -0700 (PDT)
MIME-Version: 1.0
References: <1498912865.1696.18.camel@users.sourceforge.net>
	<20170704174730.GU26676@bivouac.eciton.net>
In-Reply-To: <20170704174730.GU26676@bivouac.eciton.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 05 Jul 2017 23:38:30 +0000
Message-ID: <CAEaD8JP09zJ3-UZ=V_JEcdhFOccmsjJPoStRcopjQd1t2kYyjg@mail.gmail.com>
Subject: Re: Build failure on ppc64le
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c094476044ac105539a80a1"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::22a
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
X-List-Received-Date: Wed, 05 Jul 2017 23:38:47 -0000

--94eb2c094476044ac105539a80a1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 4, 2017, 19:48 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> On Sat, Jul 01, 2017 at 02:41:05PM +0200, Paul Menzel wrote:
> > Dear GRUB folks,
> >
> > Building GRUB at commit 7346682 (Allow GRUB to mount ext2/3/4
> > filesystems that have the encryption feature.) for the platform
> > `powerpc-ieee1275` with Ubuntu 16.04.02 LTS (Xenial Xerus) on such a
> > machine (ppc64le), fails with the error below.
> >
> > ```
> > $ ./autogen.sh
> > $ ./configure
> > $ make
> > [=E2=80=A6]
> > gcc -Os -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts
> -Wcomment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero
> -Wfloat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplic=
it
> -Wimplicit-function-declaration -Wimplicit-int -Wmain -Wmissing-braces
> -Wmissing-format-attribute -Wmultichar -Wparentheses -Wreturn-type
> -Wsequence-point -Wshadow -Wsign-compare -Wswitch -Wtrigraphs
> -Wunknown-pragmas -Wunused -Wunused-function -Wunused-label
> -Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-strings
> -Wnested-externs -Wstrict-prototypes -g -Wredundant-decls
> -Wmissing-prototypes -Wmissing-declarations -Wcast-align  -Wextra
> -Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast -Winvalid-p=
ch
> -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla
> -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros
> -Wvolatile-register-var -Wpointer-sign -Wmissing-include-dirs
> -Wmissing-prototypes -Wmissing-declarations -Wformat=3D2 -mbig-endian -m3=
2
> -freg-struct-return -msoft-float -fno-dwarf2-cfi-asm
> -fno-asynchronous-unwind-tables -fno-unwind-tables -Qn -fno-stack-protect=
or
> -Wtrampolines -Werror  -mcpu=3Dpowerpc -ffreestanding   -mbig-endian -m32
> -Wl,--build-id=3Dnone  -nostdlib -Wl,-N -Wl,-Ttext,0x200000   -o kernel.e=
xec
> kern/powerpc/ieee1275/kernel_exec-startup.o
> kern/powerpc/kernel_exec-cache.o kern/powerpc/kernel_exec-dl.o
> kern/powerpc/kernel_exec-compiler-rt.o disk/ieee1275/kernel_exec-ofdisk.o
> kern/ieee1275/kernel_exec-cmain.o kern/ieee1275/kernel_exec-ieee1275.o
> kern/ieee1275/kernel_exec-mmap.o kern/ieee1275/kernel_exec-openfw.o
> term/ieee1275/kernel_exec-console.o kern/ieee1275/kernel_exec-init.o
> term/kernel_exec-terminfo.o term/kernel_exec-tparm.o
> commands/kernel_exec-extcmd.o lib/kernel_exec-arg.o
> kern/kernel_exec-compiler-rt.o kern/kernel_exec-mm.o
> kern/kernel_exec-time.o kern/generic/kernel_exec-millisleep.o
> kern/kernel_exec-command.o kern/kernel_exec-corecmd.o
> kern/kernel_exec-device.o kern/kernel_exec-disk.o kern/kernel_exec-dl.o
> kern/kernel_exec-env.o kern/kernel_exec-err.o kern/kernel_exec-file.o
> kern/kernel_exec-fs.o kern/kernel_exec-list.o kern/kernel_exec-main.o
> kern/kernel_exec-misc.o kern/kernel_exec-parser.o
> kern/kernel_exec-partition.o kern/kernel_exec-rescue_parser.o
> kern/kernel_exec-rescue_reader.o kern/kernel_exec-term.o
> kernel_exec-symlist.o
> > kernel_exec-symlist.o:(.data+0x214): undefined reference to
> `grub_arch_sync_dma_caches'
> > collect2: error: ld returned 1 exit status
> > [=E2=80=A6]
> > ```
>
> Yeah, this is related to the same change that broke arm64:
> http://lists.gnu.org/archive/html/grub-devel/2017-05/msg00043.html
>
> If ppc64le does not require any manual DMA cache synchronization,
> you could probably just add something like:
>
> diff --git a/include/grub/cache.h b/include/grub/cache.h
> index 1c98ce270..c99316e09 100644
> --- a/include/grub/cache.h
> +++ b/include/grub/cache.h
> @@ -34,7 +34,8 @@ void EXPORT_FUNC(grub_arch_sync_caches) (void
> *address, grub_size_t len);
>  #endif
>
>  #ifndef GRUB_MACHINE_EMU
>  -#if defined (__i386__) || defined (__x86_64__)
>  +#if defined (__i386__) || defined (__x86_64__) || (defined (__PPC64__)
> && \
>  + defined (__LITTLE_ENDIAN__))
>
Grub core isn't built for ppc64le but ppc. So it needs to be __ppc__. But
better solution is not to attempt to export unused function

>    static inline void
>    grub_arch_sync_dma_caches (volatile void *address __attribute__
> ((unused)),
>                               grub_size_t len __attribute__ ((unused)))
>
> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c094476044ac105539a80a1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, Jul 4, 2017, 19=
:48 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.lind=
holm@linaro.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On S=
at, Jul 01, 2017 at 02:41:05PM +0200, Paul Menzel wrote:<br>
&gt; Dear GRUB folks,<br>
&gt;<br>
&gt; Building GRUB at commit 7346682 (Allow GRUB to mount ext2/3/4<br>
&gt; filesystems that have the encryption feature.)=C2=A0for the platform<b=
r>
&gt; `powerpc-ieee1275` with Ubuntu 16.04.02 LTS (Xenial Xerus) on such a<b=
r>
&gt; machine (ppc64le), fails with the error below.<br>
&gt;<br>
&gt; ```<br>
&gt; $ ./autogen.sh<br>
&gt; $ ./configure<br>
&gt; $ make<br>
&gt; [=E2=80=A6]<br>
&gt; gcc -Os -Wall -W -Wshadow -Wpointer-arith -Wundef -Wchar-subscripts -W=
comment -Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero -Wf=
loat-equal -Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit -W=
implicit-function-declaration -Wimplicit-int -Wmain -Wmissing-braces -Wmiss=
ing-format-attribute -Wmultichar -Wparentheses -Wreturn-type -Wsequence-poi=
nt -Wshadow -Wsign-compare -Wswitch -Wtrigraphs -Wunknown-pragmas -Wunused =
-Wunused-function -Wunused-label -Wunused-parameter -Wunused-value=C2=A0=C2=
=A0-Wunused-variable -Wwrite-strings -Wnested-externs -Wstrict-prototypes -=
g -Wredundant-decls -Wmissing-prototypes -Wmissing-declarations -Wcast-alig=
n=C2=A0=C2=A0-Wextra -Wattributes -Wendif-labels -Winit-self -Wint-to-point=
er-cast -Winvalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wv=
la -Wpointer-to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-reg=
ister-var -Wpointer-sign -Wmissing-include-dirs -Wmissing-prototypes -Wmiss=
ing-declarations -Wformat=3D2 -mbig-endian -m32 -freg-struct-return -msoft-=
float -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables -fno-unwind-table=
s -Qn -fno-stack-protector -Wtrampolines -Werror=C2=A0=C2=A0-mcpu=3Dpowerpc=
 -ffreestanding=C2=A0=C2=A0=C2=A0-mbig-endian -m32 -Wl,--build-id=3Dnone=C2=
=A0=C2=A0-nostdlib -Wl,-N -Wl,-Ttext,0x200000=C2=A0=C2=A0=C2=A0-o kernel.ex=
ec kern/powerpc/ieee1275/kernel_exec-startup.o kern/powerpc/kernel_exec-cac=
he.o kern/powerpc/kernel_exec-dl.o kern/powerpc/kernel_exec-compiler-rt.o d=
isk/ieee1275/kernel_exec-ofdisk.o kern/ieee1275/kernel_exec-cmain.o kern/ie=
ee1275/kernel_exec-ieee1275.o kern/ieee1275/kernel_exec-mmap.o kern/ieee127=
5/kernel_exec-openfw.o term/ieee1275/kernel_exec-console.o kern/ieee1275/ke=
rnel_exec-init.o term/kernel_exec-terminfo.o term/kernel_exec-tparm.o comma=
nds/kernel_exec-extcmd.o lib/kernel_exec-arg.o kern/kernel_exec-compiler-rt=
.o kern/kernel_exec-mm.o kern/kernel_exec-time.o kern/generic/kernel_exec-m=
illisleep.o kern/kernel_exec-command.o kern/kernel_exec-corecmd.o kern/kern=
el_exec-device.o kern/kernel_exec-disk.o kern/kernel_exec-dl.o kern/kernel_=
exec-env.o kern/kernel_exec-err.o kern/kernel_exec-file.o kern/kernel_exec-=
fs.o kern/kernel_exec-list.o kern/kernel_exec-main.o kern/kernel_exec-misc.=
o kern/kernel_exec-parser.o kern/kernel_exec-partition.o kern/kernel_exec-r=
escue_parser.o kern/kernel_exec-rescue_reader.o kern/kernel_exec-term.o ker=
nel_exec-symlist.o<br>
&gt; kernel_exec-symlist.o:(.data+0x214): undefined reference to `grub_arch=
_sync_dma_caches&#39;<br>
&gt; collect2: error: ld returned 1 exit status<br>
&gt; [=E2=80=A6]<br>
&gt; ```<br>
<br>
Yeah, this is related to the same change that broke arm64:<br>
<a href=3D"http://lists.gnu.org/archive/html/grub-devel/2017-05/msg00043.ht=
ml" rel=3D"noreferrer" target=3D"_blank">http://lists.gnu.org/archive/html/=
grub-devel/2017-05/msg00043.html</a><br>
<br>
If ppc64le does not require any manual DMA cache synchronization,<br>
you could probably just add something like:<br>
<br>
diff --git a/include/grub/cache.h b/include/grub/cache.h<br>
index 1c98ce270..c99316e09 100644<br>
--- a/include/grub/cache.h<br>
+++ b/include/grub/cache.h<br>
@@ -34,7 +34,8 @@ void EXPORT_FUNC(grub_arch_sync_caches) (void<br>
*address, grub_size_t len);<br>
=C2=A0#endif<br>
<br>
=C2=A0#ifndef GRUB_MACHINE_EMU<br>
=C2=A0-#if defined (__i386__) || defined (__x86_64__)<br>
=C2=A0+#if defined (__i386__) || defined (__x86_64__) || (defined (__PPC64_=
_) &amp;&amp; \<br>
=C2=A0+ defined (__LITTLE_ENDIAN__))<br></blockquote></div><div>Grub core i=
sn&#39;t built for ppc64le but ppc. So it needs to be __ppc__. But better s=
olution is not to attempt to export unused function</div><div class=3D"gmai=
l_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0static inline void<br>
=C2=A0 =C2=A0grub_arch_sync_dma_caches (volatile void *address __attribute_=
_ ((unused)),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_size_t len __attribute__ ((unused)))<b=
r>
<br>
/<br>
=C2=A0 =C2=A0 Leif<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c094476044ac105539a80a1--

