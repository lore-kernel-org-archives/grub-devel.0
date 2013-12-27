Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vwc8y-0002rv-6b
	for mharc-grub-devel@gnu.org; Fri, 27 Dec 2013 13:28:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53453)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vwc8o-0002ro-R3
	for grub-devel@gnu.org; Fri, 27 Dec 2013 13:28:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vwc8g-0003nN-Ef
	for grub-devel@gnu.org; Fri, 27 Dec 2013 13:28:10 -0500
Received: from mail-lb0-x235.google.com ([2a00:1450:4010:c04::235]:64181)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vwc8g-0003nG-6h
	for grub-devel@gnu.org; Fri, 27 Dec 2013 13:28:02 -0500
Received: by mail-lb0-f181.google.com with SMTP id q8so4346297lbi.26
	for <grub-devel@gnu.org>; Fri, 27 Dec 2013 10:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:subject:from:to:date:in-reply-to:references:content-type
	:mime-version; bh=buTZAnXbxp9JxOwzvr3TK4H6omO7tmFBZDoen4v1KTY=;
	b=vFWbPMtJMRiEv+l1lcuNIq+1FGHQcrm55R3XiyAGwZHnuyZq/Mb87/Lik/MvQ6r5Eg
	x6SqVWna/ORuuOHeUoipQFOiaHYpY8rJQjtg4BT/XOz7hIF6MZFMPESluJb0x/pxlMQn
	zztb1TUv1qlsWuuuniT1uBeXWL2mJXiHwIjsIu3U7kMWMJTTiRA4poA1JfJh5BkI9xq3
	aJ2+WdqX9xtaZ4ms/QJooMkoQOMToid4jbcBkLqU5AWxbLj5d/OSIC0PZYfpdljv3mDq
	vrGr/boXOhCDy7dyx0G9NApd3lnhsB3hUYbN39xItkL3s9aLij5/RiaPHgJhLG/SHpoy
	bJRA==
X-Received: by 10.112.134.9 with SMTP id pg9mr28969lbb.96.1388168881154;
	Fri, 27 Dec 2013 10:28:01 -0800 (PST)
Received: from [192.168.1.44] (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134]) by mx.google.com with ESMTPSA id
	c15sm21590221lbq.11.2013.12.27.10.27.59 for <grub-devel@gnu.org>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Fri, 27 Dec 2013 10:28:00 -0800 (PST)
Message-ID: <1388168879.918.76.camel@opensuse.site>
Subject: Re: [PATCH] do not reset console font when running utils on Windows
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Date: Fri, 27 Dec 2013 22:27:59 +0400
In-Reply-To: <52BDC380.3070206@gmail.com>
References: <1388166132-10890-1-git-send-email-arvidjaar@gmail.com>
	<52BDC380.3070206@gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-cEuq27fypZ2mz/s0Nudx"
X-Mailer: Evolution 3.10.2 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::235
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
X-List-Received-Date: Fri, 27 Dec 2013 18:28:19 -0000


--=-cEuq27fypZ2mz/s0Nudx
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=92 =D0=9F=D1=82, 27/12/2013 =D0=B2 19:14 +0100, Vladimir '=CF=86-coder/=
phcoder' Serbinenko
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> On 27.12.2013 18:42, Andrey Borzenkov wrote:
> > This is not required as utilities provide just simple text output. This
> > avoids surprising unexpected change of window look'n'feel.
> >=20
> Without it windows is unable to output any character outside of default
> character set.

I was not able to make any grub utility to output anything beyond
standard English messages. Does l10n work for you on Windows?


--=-cEuq27fypZ2mz/s0Nudx
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)

iEYEABECAAYFAlK9xq8ACgkQR6LMutpd94w3YgCglGDDc2QbXSSHX6Afdiua6/l2
frMAnitY0IdJ0ChUTiXKXMWRKrfbrEXQ
=JIqH
-----END PGP SIGNATURE-----

--=-cEuq27fypZ2mz/s0Nudx--


