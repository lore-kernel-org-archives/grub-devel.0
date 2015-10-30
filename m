Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZsFwm-0007yy-Np
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2015 16:06:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37450)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZsFwl-0007yr-7H
	for grub-devel@gnu.org; Fri, 30 Oct 2015 16:06:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZsFwk-0001yW-5x
	for grub-devel@gnu.org; Fri, 30 Oct 2015 16:06:47 -0400
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:38442)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZsFwj-0001yR-SQ
	for grub-devel@gnu.org; Fri, 30 Oct 2015 16:06:46 -0400
Received: by wmeg8 with SMTP id g8so19987712wme.1
	for <grub-devel@gnu.org>; Fri, 30 Oct 2015 13:06:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=CePmUQXUEAudix+FcUlUKIyTv1aSh0Hoxl6Ln4GCiS0=;
	b=jmgrUWKDbI/5zFOTeImMxR+DlXs21TQd4Svv85qpe1thKILal0R1D5eH9tgoW5O4/b
	ZOFlccZ+PMoL/2S79eTzsx2IVXTP/tEmSGir5hZhXLWcq+KyCLkxMYeG5tcmtfaugzdg
	5u2tFQRY49oP7MGyUa3iu80uLAevVWWY1YnLoK9okStJIugoMVIHyb7csLLOz7CkRO7H
	/36u+X0N0C387o3+8vnG6FD4EC10ahYpdX0LhZKeZDa2vzjX5hsb+kYntSNIJCtcXcup
	zdyn1sLvYQzDpNZrf1ljjfOpWD4DxeNi5cq1yUoNQK7hvBS4maZrYsq4Fd/7MlErROPG
	qeZA==
X-Received: by 10.28.147.142 with SMTP id v136mr49557wmd.53.1446235605054;
	Fri, 30 Oct 2015 13:06:45 -0700 (PDT)
Received: from ?IPv6:2a02:1205:34c8:dc00:863a:4bff:fe50:abc4?
	([2a02:1205:34c8:dc00:863a:4bff:fe50:abc4])
	by smtp.gmail.com with ESMTPSA id
	s127sm4488469wmb.8.2015.10.30.13.06.43 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 30 Oct 2015 13:06:43 -0700 (PDT)
Subject: Re: Anonymous commit (empty Author and Committer)
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <56337DF8.5050802@gmail.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <5633CDCD.10004@gmail.com>
Date: Fri, 30 Oct 2015 21:06:37 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.3.0
MIME-Version: 1.0
In-Reply-To: <56337DF8.5050802@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="iKQQMPsjKiQnfMndaQL1ckVuLABsCr0H8"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Fri, 30 Oct 2015 20:06:48 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--iKQQMPsjKiQnfMndaQL1ckVuLABsCr0H8
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 30.10.2015 15:26, Andrei Borzenkov wrote:
> See
> http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D206676601eb853fc=
319df14cd3398fbdfde665ac
>=20
>=20
> I was not even aware that this is possible. Is there anything on server=

> side that can prevent it?
>=20
> Would be good if commit were amended and force pushed to fix it.
>=20
It is a bug in SGit. I'll investigate how it happened
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> .
>=20



--iKQQMPsjKiQnfMndaQL1ckVuLABsCr0H8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlYzzc0ACgkQmBXlbbo5nOsoLwEAnNnac6X79TNFnRSlKVzxN82d
uT5SrZzOPqFk1QMAnhEA/jWh/JnhvtB/v/s8dBr4/dwoU9ha061GuD4eEEaKJ9tk
=+oPe
-----END PGP SIGNATURE-----

--iKQQMPsjKiQnfMndaQL1ckVuLABsCr0H8--

