Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XcsVh-0003Fu-Av
	for mharc-grub-devel@gnu.org; Sat, 11 Oct 2014 04:58:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49781)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XcsVa-0003Fi-Aq
	for grub-devel@gnu.org; Sat, 11 Oct 2014 04:58:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XcsVU-00078N-Rz
	for grub-devel@gnu.org; Sat, 11 Oct 2014 04:58:38 -0400
Received: from mail-la0-x233.google.com ([2a00:1450:4010:c03::233]:36447)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XcsVU-00078F-K0
	for grub-devel@gnu.org; Sat, 11 Oct 2014 04:58:32 -0400
Received: by mail-la0-f51.google.com with SMTP id ge10so4449012lab.24
	for <grub-devel@gnu.org>; Sat, 11 Oct 2014 01:58:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type;
	bh=Oke/j5lBI3iMlc5GO00oshaICwiH9qvAjJpGI/B+VCs=;
	b=iGAGsYm2+yJUP8GyDzNvA9VyoqIOppOLO3XNORs1Bu6e1oBs1d/HlOqeRi84XY08Lb
	ok2fgpO26wWVBpVEmfxN3uN9JHi+HG5phArix0WxKGx0xn5TbUHd5e07qztLBQDlQxuL
	xg4SmUCeCX4cZzrB98vahdaJpHn31NgRzzCFk1rU7o6JmZGy8kCW1jaEB8mZmRvxLL6h
	5i9uj0effrspoJAZVHNOiJ1pcqUDTbcrTK76wGxCthaqM4k6CLLXI380YRP5qeaS0kjz
	I2nOTCrOWHgweWlzGzlF2z5OYGPM+zT7Al8KKlK5qhP4dQ9s/M7PwgVSAwFcSUbMrboH
	yPDA==
X-Received: by 10.112.134.229 with SMTP id pn5mr10131865lbb.22.1413017911359; 
	Sat, 11 Oct 2014 01:58:31 -0700 (PDT)
Received: from opensuse.site (ppp94-29-94-89.pppoe.spdop.ru. [94.29.94.89])
	by mx.google.com with ESMTPSA id iq1sm2500071lac.9.2014.10.11.01.58.29
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 11 Oct 2014 01:58:30 -0700 (PDT)
Date: Sat, 11 Oct 2014 12:58:29 +0400
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: How can I submit patch for bug #42944 ?
Message-ID: <20141011125829.1c9f737d@opensuse.site>
In-Reply-To: <5438EDE4.9070502@gmail.com>
References: <1695065850.111988.1412959479763.JavaMail.yahoo@jws100192.mail.ne1.yahoo.com>
	<20141010212345.GA23552@riva.ucam.org> <5438EDE4.9070502@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.23; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/gNRujh7kPbC8NHrWDXe8Bf_";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::233
Cc: phcoder@gmail.com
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
X-List-Received-Date: Sat, 11 Oct 2014 08:58:43 -0000

--Sig_/gNRujh7kPbC8NHrWDXe8Bf_
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sat, 11 Oct 2014 10:44:20 +0200
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> On 10.10.2014 23:23, Colin Watson wrote:
> > On Fri, Oct 10, 2014 at 04:44:39PM +0000, Rigoberto Corujo wrote:
> >> I attached a patch to bug #42944 and would like to know how I would go=
 about getting it committed to the source tree?
> >> https://savannah.gnu.org/bugs/?42944
> >=20
> > I'd suggest attaching the patch to a mail here (not encased in a zip
> > file).  It's usually easier to get public review that way.
> >=20
> I don't like to use EFI timers if we can avoid them, they've been known
> to hang. Attached is a patch to use pmtimer for calibration

What about systems without ACPI? Does it explicitly exclude them?

--Sig_/gNRujh7kPbC8NHrWDXe8Bf_
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEARECAAYFAlQ48TUACgkQR6LMutpd94xLogCeKKU7ULWssmG23MSBqamUXobh
Ix8An2fDJDs+/cQwAU3ggwFXZ3RztkCq
=6wDu
-----END PGP SIGNATURE-----

--Sig_/gNRujh7kPbC8NHrWDXe8Bf_--

