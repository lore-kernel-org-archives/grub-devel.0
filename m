Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agaPR-0001l0-Ro
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2016 12:04:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40077)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1agaPM-0001ai-Mr
	for grub-devel@gnu.org; Thu, 17 Mar 2016 12:04:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1agaPG-0003kK-L5
	for grub-devel@gnu.org; Thu, 17 Mar 2016 12:04:20 -0400
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:34402)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1agaPD-0003g9-GJ; Thu, 17 Mar 2016 12:04:11 -0400
Received: by mail-wm0-x231.google.com with SMTP id p65so32769987wmp.1;
	Thu, 17 Mar 2016 09:04:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=YqwxwjeD6r+9vhrskNOW3Ue9TJbbAxQgyoa8/8qACao=;
	b=K/sNy4TbcJD48+ljdQJJH1VXk4VL2luSRm0n0DwdMP9i7FKZV/Z5/eCSqBaHXRk7bm
	Ha6PUYeYXRWc/jLfxq/QUoF2Z60nXfs2VJ1QHyLt+jDJsZ2Fpjfu6obQmDFL58C880O4
	uAgdqoBbp/ofHbeur7R5H/qc0m5aVDW5yn3sWdTiNC6lyUMW7US5JrJj+/73xIj6TfQ7
	RQ5LYarI/zI0ONz2P2PUrEHb9iQiKwMGNXV4we8wTJQJR5m6X6rDh/r3Bmap1zeGsIkg
	ZQrwUSi3o+BEwSkPegXnsjogebE7x8dp3UloCmthNky/0UAq/PjrTiU7+m/4Y2r2EEoI
	526w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=YqwxwjeD6r+9vhrskNOW3Ue9TJbbAxQgyoa8/8qACao=;
	b=AkDkrtqxvRLQkyD2vheujcDATyn+yKfFD/gXmFuQqrYaf18ZCkIwGNzzSLmKFF5vU+
	InP5Z6/QQvoCnwBwlp3hfD4qCP6g+fznhuKNs6Eml35Y9vbQqUzp1i6vgMSk5eJwqa2b
	RzVBJovqiYFjNWoAgQV8wJUsoXwapxiVW18N/ZBgLfjH1XsCxTWV0NAWvdEsxTNhLhNS
	4pofP60P+ZbAAgQvRb9WtHfzUNjLpnN4hZkK3Ebho6Jh4RmzZEBvlDQQu0wEy4Tha/hl
	B4t8Gf6Cv6Wc5BEBxo7K8klcPiAUYsh2PCMqrN1+13OhvMKZ63oZ1l30/57zm5og7S2X
	TSyg==
X-Gm-Message-State: AD7BkJJdIXVBryG9urC+wVR0UwoGwdSysha1lM7Bzl5huCKzWPqWo3K2xghSzkqvOXIzrS4ePay//THYhy3gYQ==
X-Received: by 10.28.46.132 with SMTP id u126mr10319184wmu.67.1458230650013;
	Thu, 17 Mar 2016 09:04:10 -0700 (PDT)
MIME-Version: 1.0
References: <20160312165742.GR17281@wolfman.devio.us>
	<56E45FFB.3070807@gmail.com>
	<20160312195423.GS17281@wolfman.devio.us> <56E4FD87.1040009@gmail.com>
	<20160314181957.GV17281@wolfman.devio.us> <56E706FC.4000905@gmail.com>
	<20160317101239.GY17281@wolfman.devio.us> <56EAD33C.2020805@gmail.com>
In-Reply-To: <56EAD33C.2020805@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 17 Mar 2016 16:04:00 +0000
Message-ID: <CAEaD8JMs_H8bXes6jhKZ9NRvE5bo2g-V65enCcUZNotyoCQGsw@mail.gmail.com>
Subject: Re: [openbsd] 2.02-beta3: build fails - getroot.c:(.text+0x2b):
	undefined reference to `getrawpartition'
To: Andrei Borzenkov <arvidjaar@gmail.com>, Jiri B <jirib@devio.us>
Content-Type: multipart/alternative; boundary=001a11422830e53b58052e40c780
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
Cc: bug-grub@gnu.org, The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 17 Mar 2016 16:04:24 -0000

--001a11422830e53b58052e40c780
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

The real problem is .hash section. We need to strip it

Le jeu. 17 mars 2016 16:54, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=A9=
crit :

> 17.03.2016 13:12, Jiri B =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > On Mon, Mar 14, 2016 at 09:46:20PM +0300, Andrei Borzenkov wrote:
> >>>>> $ tar tzvf
> /home/jirib/openbsd/packages/amd64/all/grub-2.02-beta3.tgz | grep
> lzma_decompress
> >>>>> -r-xr-xr-x  1 root     bin           3904 Jan  1  1970
> lib/grub/i386-pc/lzma_decompress.image
> >>>>> -r--r--r--  1 root     bin      134480024 Jan  1  1970
> lib/grub/i386-pc/lzma_decompress.img
> >>>> [...]
> >>>> No. Something went wrong with section addresses/offsets. Please test
> >>>> 2.02~beta2 - do you observe the same problem? Please upload
> >>
> >> Did you test beta2?
> >
> > Hi, sorry for delay. Yes I tried beta2, same result.
> >
> >>>> lzma_decompress.image. Where obcopy comes from (obcopy --version)?
> What
> >>>> assembler is used?
> >>>
> >>> $ objcopy -V
> >>> GNU objcopy 2.17
> >>> Copyright 2005 Free Software Foundation, Inc.
> >>> This program is free software; you may redistribute it under the term=
s
> of
> >>> the GNU General Public License.  This program has absolutely no
> warranty.
> >>> [...]
> >>
> >> I asked lzma_decompress.image, not img. img is too late.
> >
> > I apologize, I missed valid filename. So here as lzma_decompress.image
> from beta3
> > (as beta2 got same huge img file).
> >
> > http://afterboot.cz/pub/lzma_decompress.image
> > SHA256 (lzma_decompress.image) =3D
> 3968a35c3fc2570cf1a888179433f23a7319d104c8622c71e501f4ba6ca38308
> >
>
> Well, your compiler managed to create shared library instead of
> executable file:
>
> bor@bor-Latitude-E5450:~$ LANG=3DC objdump -f =D0=97=D0=B0=D0=B3=D1=80=D1=
=83=D0=B7=D0=BA=D0=B8/lzma_decompress.image
>
> =D0=97=D0=B0=D0=B3=D1=80=D1=83=D0=B7=D0=BA=D0=B8/lzma_decompress.image:  =
   file format elf32-i386
> architecture: i386, flags 0x00000050:
> HAS_SYMS, DYNAMIC
> start address 0x00008200
>
> I get the same if I explicitly add -shared to linker flags.
>
> Could you test with
>
> ./configure TARGET_LDFLAGS=3D-static
>
> _______________________________________________
> Bug-grub mailing list
> Bug-grub@gnu.org
> https://lists.gnu.org/mailman/listinfo/bug-grub
>

--001a11422830e53b58052e40c780
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">The real problem is .hash section. We need to strip it</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le jeu. 17 mars 2016 16:54,=
 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmai=
l.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">1=
7.03.2016 13:12, Jiri B =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; On Mon, Mar 14, 2016 at 09:46:20PM +0300, Andrei Borzenkov wrote:<br>
&gt;&gt;&gt;&gt;&gt; $ tar tzvf /home/jirib/openbsd/packages/amd64/all/grub=
-2.02-beta3.tgz | grep lzma_decompress<br>
&gt;&gt;&gt;&gt;&gt; -r-xr-xr-x=C2=A0 1 root=C2=A0 =C2=A0 =C2=A0bin=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A03904 Jan=C2=A0 1=C2=A0 1970 lib/grub/i386=
-pc/lzma_decompress.image<br>
&gt;&gt;&gt;&gt;&gt; -r--r--r--=C2=A0 1 root=C2=A0 =C2=A0 =C2=A0bin=C2=A0 =
=C2=A0 =C2=A0 134480024 Jan=C2=A0 1=C2=A0 1970 lib/grub/i386-pc/lzma_decomp=
ress.img<br>
&gt;&gt;&gt;&gt; [...]<br>
&gt;&gt;&gt;&gt; No. Something went wrong with section addresses/offsets. P=
lease test<br>
&gt;&gt;&gt;&gt; 2.02~beta2 - do you observe the same problem? Please uploa=
d<br>
&gt;&gt;<br>
&gt;&gt; Did you test beta2?<br>
&gt;<br>
&gt; Hi, sorry for delay. Yes I tried beta2, same result.<br>
&gt;<br>
&gt;&gt;&gt;&gt; lzma_decompress.image. Where obcopy comes from (obcopy --v=
ersion)? What<br>
&gt;&gt;&gt;&gt; assembler is used?<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; $ objcopy -V<br>
&gt;&gt;&gt; GNU objcopy 2.17<br>
&gt;&gt;&gt; Copyright 2005 Free Software Foundation, Inc.<br>
&gt;&gt;&gt; This program is free software; you may redistribute it under t=
he terms of<br>
&gt;&gt;&gt; the GNU General Public License.=C2=A0 This program has absolut=
ely no warranty.<br>
&gt;&gt;&gt; [...]<br>
&gt;&gt;<br>
&gt;&gt; I asked lzma_decompress.image, not img. img is too late.<br>
&gt;<br>
&gt; I apologize, I missed valid filename. So here as lzma_decompress.image=
 from beta3<br>
&gt; (as beta2 got same huge img file).<br>
&gt;<br>
&gt; <a href=3D"http://afterboot.cz/pub/lzma_decompress.image" rel=3D"noref=
errer" target=3D"_blank">http://afterboot.cz/pub/lzma_decompress.image</a><=
br>
&gt; SHA256 (lzma_decompress.image) =3D 3968a35c3fc2570cf1a888179433f23a731=
9d104c8622c71e501f4ba6ca38308<br>
&gt;<br>
<br>
Well, your compiler managed to create shared library instead of<br>
executable file:<br>
<br>
bor@bor-Latitude-E5450:~$ LANG=3DC objdump -f =D0=97=D0=B0=D0=B3=D1=80=D1=
=83=D0=B7=D0=BA=D0=B8/lzma_decompress.image<br>
<br>
=D0=97=D0=B0=D0=B3=D1=80=D1=83=D0=B7=D0=BA=D0=B8/lzma_decompress.image:=C2=
=A0 =C2=A0 =C2=A0file format elf32-i386<br>
architecture: i386, flags 0x00000050:<br>
HAS_SYMS, DYNAMIC<br>
start address 0x00008200<br>
<br>
I get the same if I explicitly add -shared to linker flags.<br>
<br>
Could you test with<br>
<br>
./configure TARGET_LDFLAGS=3D-static<br>
<br>
_______________________________________________<br>
Bug-grub mailing list<br>
<a href=3D"mailto:Bug-grub@gnu.org" target=3D"_blank">Bug-grub@gnu.org</a><=
br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/bug-grub" rel=3D"noreferr=
er" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/bug-grub</a><b=
r>
</blockquote></div>

--001a11422830e53b58052e40c780--

