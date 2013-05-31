Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UiSuR-0004jG-GX
	for mharc-grub-devel@gnu.org; Fri, 31 May 2013 13:14:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49977)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UiSuP-0004j8-Ox
	for grub-devel@gnu.org; Fri, 31 May 2013 13:14:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UiSuO-0002qe-Nk
	for grub-devel@gnu.org; Fri, 31 May 2013 13:14:33 -0400
Received: from mail-lb0-f180.google.com ([209.85.217.180]:55241)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UiSuO-0002qU-F5
	for grub-devel@gnu.org; Fri, 31 May 2013 13:14:32 -0400
Received: by mail-lb0-f180.google.com with SMTP id r10so1896394lbi.25
	for <grub-devel@gnu.org>; Fri, 31 May 2013 10:14:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type;
	bh=vuV56LTuQrAHEeRPv8R8QigG4llCagQTNNJvKvgPGw4=;
	b=JF8uoQur2aMkztV9syfrd2zfa5Hqv4+x/8tWtKog7TcU/dAWhzTHI1jlWUVlP5qcwj
	zAqsMWWYT4GARMgXEuzlSvKgV5/G5cB+YZKLtxANOphcDHCfvGLGHuXR3xfDwO/h4zzz
	HopXxfykuFZMfyK5HvoqAB4QB3qH06oXLVDJn4tmJJMlogCj0OJ8xIYoysaBGUF2gEmI
	s8wONsJ6MIGHucoJkv/BA7azdbiaQwqQJs+zpgbBqUtXIGpNlMn8TItUSPDY96/18UwR
	SyxU9uOkOwBbSQMuxIMft0KUVeTmKiV089TmdG2jTi1SKBxdTgjch6chuudqLmhuloSS
	an0g==
X-Received: by 10.112.140.69 with SMTP id re5mr6429072lbb.0.1370020471514;
	Fri, 31 May 2013 10:14:31 -0700 (PDT)
Received: from opensuse.site (ppp79-139-160-84.pppoe.spdop.ru. [79.139.160.84])
	by mx.google.com with ESMTPSA id a5sm19842407laa.2.2013.05.31.10.14.30
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 31 May 2013 10:14:30 -0700 (PDT)
Date: Fri, 31 May 2013 21:14:29 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] define rs_decoder.S and sm712_start.S as nodist header
	files
Message-ID: <20130531211429.21a1ebec@opensuse.site>
In-Reply-To: <20130502162041.5e63c621@opensuse.site>
References: <1367495553-19655-1-git-send-email-arvidjaar@gmail.com>
	<518256D0.40107@gmail.com> <20130502162041.5e63c621@opensuse.site>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/pFwoeUCTQolCEXbABdUfUED";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.180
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
X-List-Received-Date: Fri, 31 May 2013 17:14:34 -0000

--Sig_/pFwoeUCTQolCEXbABdUfUED
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Thu, 2 May 2013 16:20:41 +0400
Andrey Borzenkov <arvidjaar@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> =D0=92 Thu, 02 May 2013 14:06:40 +0200
> Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:
>=20
> > On 02.05.2013 13:52, Andrey Borzenkov wrote:
> >=20
> > > =20
> > > -boot/i386/pc/startup_raw.S: $(builddir)/rs_decoder.S
> > > -boot/mips/loongson/fwstart.S: $(builddir)/sm712_start.S
> > > -
> >=20
> > Did you check that after your patch touching rs_decoder.h/sm712_start.h
> > or their respective dependencies triggers relevant rebuild?
> >=20
>=20
> Yes for i386-pc. In both cases lzma_decompress.img is regenerated. I do
> not have MIPS environment to test, unfortunately.

Ping? It actually makes it impossible to run "make dist" on x86_64
platform.

--Sig_/pFwoeUCTQolCEXbABdUfUED
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlGo2nUACgkQR6LMutpd94zAJACgj+DP9EOFhzYIydixOtIbVaIG
UxEAoICzKsEDeTdjbAxjijDZL5AmueHs
=FZ2b
-----END PGP SIGNATURE-----

--Sig_/pFwoeUCTQolCEXbABdUfUED--

