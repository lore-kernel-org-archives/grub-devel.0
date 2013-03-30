Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ULrRC-0007EJ-Um
	for mharc-grub-devel@gnu.org; Sat, 30 Mar 2013 04:46:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:42198)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ULrR9-0007Dv-7f
	for grub-devel@gnu.org; Sat, 30 Mar 2013 04:46:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ULrR8-0001nf-6C
	for grub-devel@gnu.org; Sat, 30 Mar 2013 04:46:55 -0400
Received: from mail-la0-x235.google.com ([2a00:1450:4010:c03::235]:35063)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ULrR7-0001n8-Ur
	for grub-devel@gnu.org; Sat, 30 Mar 2013 04:46:54 -0400
Received: by mail-la0-f53.google.com with SMTP id fr10so990510lab.26
	for <grub-devel@gnu.org>; Sat, 30 Mar 2013 01:46:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type;
	bh=uVBVL0Mmtrqzh1z7sLFx26VSoGLlT86mJaqWM7u2Nek=;
	b=TcH4AmFK08XUfa6TBtURI0Tjce9rzIL9cEmpZdC0PrM0d9WrsxoD9s6YyBg8JLWQXR
	OkAQiPlrFfgH5oLKOzUjVDUGggs1Th5TPuCygau24xWkv3LS9EwH0wOMGyErTbBrSlGR
	LBiib3yKmndEZ3gLH9usTJooWqiUwJQ2pE+piVpXbmFmnBSKVnb3GY0V5RTaBid4bMHL
	chkSluWDIgoGJnVxz2CUcaehp4GUoySFvmVHTHOkRKDLwbawhnvZfhsYuVYxBRLnMqTy
	bH5tjlrXan/rm4gD/c2KCmRu10webw0oEX8zDxU5W3rQvB6qIuXzfxIoLIBdRSrqSmpj
	AVRA==
X-Received: by 10.112.58.232 with SMTP id u8mr2606059lbq.96.1364633212784;
	Sat, 30 Mar 2013 01:46:52 -0700 (PDT)
Received: from opensuse.site (ppp79-139-243-180.pppoe.spdop.ru.
	[79.139.243.180])
	by mx.google.com with ESMTPS id sl5sm2285093lbb.10.2013.03.30.01.46.52
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 30 Mar 2013 01:46:52 -0700 (PDT)
Date: Sat, 30 Mar 2013 12:46:48 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: Command documentation part 1.
Message-ID: <20130330124648.41c13002@opensuse.site>
In-Reply-To: <51517D05.10306@gmail.com>
References: <20130122170851.1bb50f87@opensuse.site>
	<20130122171218.GA9543@riva.dynamic.greenend.org.uk>
	<20130129142517.44838703@opensuse.site>
	<51163783.7030006@gmail.com>
	<20130224114056.4cd4a5b0@opensuse.site>
	<513874D0.7090306@gmail.com>
	<20130310204523.78d800fe@opensuse.site> <51517D05.10306@gmail.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/9qJv3F.+6.2m6ZWSzaZc6y=";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::235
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
X-List-Received-Date: Sat, 30 Mar 2013 08:46:57 -0000

--Sig_/9qJv3F.+6.2m6ZWSzaZc6y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Tue, 26 Mar 2013 11:48:37 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> > +@deffn Command background_color color
> > +Set background color for active terminal. For valid color specificatio=
ns see
> > +@pxref{Theme file format, ,Colors}. Background color can be changed on=
ly when
> > +using @samp{gfxterm} for terminal output.
> > +@end deffn
>=20
> There is a confusion between the background behind the letters
> (background_color_normal/_highlight variables) and solid color used as
> background image (background_color command). This description would
> probably suggest former rather than the latter.
>=20

I'm afraid this exceeds my language skills. This is called background
color for what I know. Any native English speaker to chime in?

--Sig_/9qJv3F.+6.2m6ZWSzaZc6y=
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlFWpnsACgkQR6LMutpd94y2qgCgn8qSnPfCzjNEKlmhXODHBDIg
bt4An3TTXZHqqc5+CiAeJuu42f8vE3VK
=e58A
-----END PGP SIGNATURE-----

--Sig_/9qJv3F.+6.2m6ZWSzaZc6y=--

