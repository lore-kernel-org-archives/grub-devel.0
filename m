Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vhlv6-0003Xx-MA
	for mharc-grub-devel@gnu.org; Sat, 16 Nov 2013 14:52:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38968)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vhluz-0003Si-MR
	for grub-devel@gnu.org; Sat, 16 Nov 2013 14:52:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vhluv-0004iP-52
	for grub-devel@gnu.org; Sat, 16 Nov 2013 14:52:33 -0500
Received: from mail-lb0-x230.google.com ([2a00:1450:4010:c04::230]:64669)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vhluu-0004iH-TD
	for grub-devel@gnu.org; Sat, 16 Nov 2013 14:52:29 -0500
Received: by mail-lb0-f176.google.com with SMTP id p9so3659717lbv.21
	for <grub-devel@gnu.org>; Sat, 16 Nov 2013 11:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type; bh=wgw5VYHieRjajJ66al9tjWOopnQhHRdIDIhKLfID2ic=;
	b=A7vfi4SfSkXI87fDVwAJxhw3RFX574hx2D2b1ccEvenXe7oNhP6OlEpxUWMenTQCy4
	eNeScVVxJqIMjHXSalZEZ8qq40U1Cv4QWROVDgnf//jbP5hq/DOJWn/4GA+R2Do7jm71
	sXmSjL/AFH4v+dM3+TSLFe6pdkRaWZxWy+tCNYHS5GMsKjPGrobZKO7YJgmG+aX921sW
	h0BcCNxnvaNHHxwYna1wqJULl4eH6ljulELdoS2b3eIIauv8gDzCQv2YHHYBDWDdxDee
	KKcWF9IsElKsV7mYfMTizY4FaOPxzKCk5AKH8cfBhsxPQOZOtVEYxwvcfD+WTPJ+7IPZ
	LOCw==
X-Received: by 10.152.18.201 with SMTP id y9mr64897lad.57.1384631546893;
	Sat, 16 Nov 2013 11:52:26 -0800 (PST)
Received: from opensuse.site (ppp91-76-174-89.pppoe.mtu-net.ru. [91.76.174.89])
	by mx.google.com with ESMTPSA id r7sm6514192lbo.5.2013.11.16.11.52.26
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 16 Nov 2013 11:52:26 -0800 (PST)
Date: Sat, 16 Nov 2013 23:52:25 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: Install_c merge intention
Message-ID: <20131116235225.133d6fcf@opensuse.site>
In-Reply-To: <527E2FBD.6060501@gmail.com>
References: <527E2FBD.6060501@gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/c2OfCAa8qCd5ub7lo+y5sDf";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::230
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
X-List-Received-Date: Sat, 16 Nov 2013 19:52:38 -0000

--Sig_/c2OfCAa8qCd5ub7lo+y5sDf
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

=D0=92 Sat, 09 Nov 2013 13:51:09 +0100
Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com> =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:

> Hello, all. install_c is feature complete and I intent to make it
> upstream unless issues are raised until 16 Nov. It's available under
> http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dphcoder/install_c
>=20

Hmm ... I noticed that you set quite a number of options as
OPTION_HIDDEN. That is fine, they are not meant for everyday use, but
how should users become aware of them? Read the source is not really the
option here (oops, pun unintended). They are not documented in grub.info
either.

I hoped arpg provides some way to show them (--help-all or similar) but
apparently not.

Those options were shown before so it can be considered regression.

Any ideas how to handle this?

--Sig_/c2OfCAa8qCd5ub7lo+y5sDf
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.19 (GNU/Linux)

iEYEARECAAYFAlKHzPkACgkQR6LMutpd94wymwCgsljHLktiVS8gVHZmZCi+0X6c
+VQAoKPzbyO5mZ4WJupfIs3rn+lfw5Fs
=uA0D
-----END PGP SIGNATURE-----

--Sig_/c2OfCAa8qCd5ub7lo+y5sDf--

