Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W5e23-00066J-I7
	for mharc-grub-devel@gnu.org; Tue, 21 Jan 2014 11:18:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46186)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W5e1u-0005wI-F3
	for grub-devel@gnu.org; Tue, 21 Jan 2014 11:18:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W5e1m-0005gV-2O
	for grub-devel@gnu.org; Tue, 21 Jan 2014 11:18:22 -0500
Received: from mail-lb0-x234.google.com ([2a00:1450:4010:c04::234]:34857)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W5e1l-0005gM-Jk
	for grub-devel@gnu.org; Tue, 21 Jan 2014 11:18:13 -0500
Received: by mail-lb0-f180.google.com with SMTP id n15so5951386lbi.25
	for <grub-devel@gnu.org>; Tue, 21 Jan 2014 08:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=bQpvaJJbMMgchyd5e6EFGlZ3lqDwhX6oWTMoadm7GHk=;
	b=UE4J+QKM08L4HkbnFHmt058pbyS5D14Lda4hd9com6c2Wc7v92g18XzWGGCRUppFRv
	sl+kDKppxckhMbnbal7yUxWLz34td62lduYr/Kl9DOrt78K6QJhR7n8ilCv889Qm/XP3
	o5hxA2d2xSDqBQjrnH2JFfqSzvjFYi+x9Tuep4t+c7ctawYL/gxJ+4YO62unyZECx5cN
	c4ivakmqFkVKR2RU8NGBSzQCoA3Cyo/uAI0/TFAUuAuFA/hMAIylHsZrEC8vThrqcBYW
	z6mVwkm+hv+TkNDT1logF64JQjMrfO8UpcoVXqZaLDpn1G0uPDiPE354kVtfd9J1WTI9
	0b/w==
X-Received: by 10.152.197.67 with SMTP id is3mr163097lac.61.1390321086442;
	Tue, 21 Jan 2014 08:18:06 -0800 (PST)
Received: from opensuse.site (ppp91-76-154-95.pppoe.mtu-net.ru. [91.76.154.95])
	by mx.google.com with ESMTPSA id np10sm4523853lbb.7.2014.01.21.08.18.05
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Tue, 21 Jan 2014 08:18:05 -0800 (PST)
Date: Tue, 21 Jan 2014 20:18:05 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Improve DejaVuSans detection
Message-ID: <20140121201805.6477c8e1@opensuse.site>
In-Reply-To: <52DE2477.3040209@gmail.com>
References: <1389528954-24812-1-git-send-email-arvidjaar@gmail.com>
	<1390060691-9862-1-git-send-email-arvidjaar@gmail.com>
	<52DAAB28.7060606@gmail.com>
	<20140118210438.43692ccb@opensuse.site>
	<52DE2477.3040209@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/MuDh44J_aoCcQ25cgFEj1ob";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::234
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
X-List-Received-Date: Tue, 21 Jan 2014 16:18:31 -0000

--Sig_/MuDh44J_aoCcQ25cgFEj1ob
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Tue, 21 Jan 2014 08:40:39 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> > --- a/themes/starfield/theme.txt
> > +++ b/themes/starfield/theme.txt
> > @@ -25,7 +25,7 @@ message-font: "DejaVu Sans Regular 12"
> >  message-color: "#000"
> >  message-bg-color: "#fff"
> >  terminal-box: "terminal_box_*.png"
> > -terminal-font: "DejaVu Sans Regular 12"
> > +terminal-font: "Gnu Unifont Mono Regular 16"
> >  desktop-image: "starfield.png"
> > =20
> On my system I get name "Unifont Regular 16". Did you check unicode.pf2
> to get this string?

Of course.

bor@opensuse:~/build/grub> ./build-grub-mkfont -o /tmp/foo.pf2 -v /usr/shar=
e/fonts/uni/unifont.pcf.gz=20
Font name: Gnu Unifont Mono Regular 16
Max width: 16
Max height: 16
Font ascent: 14
Font descent: 2
Number of glyph: 34813

But as I said in another mail, this is not quite correct also as we are
not guaranteed to have it available.

--Sig_/MuDh44J_aoCcQ25cgFEj1ob
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlLenb0ACgkQR6LMutpd94xiUQCghKc7orDkbcEddHrrWJUDjJMy
MgoAmQHK8jq3hBmpHrsSi/5eVFZBrIv3
=DKgj
-----END PGP SIGNATURE-----

--Sig_/MuDh44J_aoCcQ25cgFEj1ob--

