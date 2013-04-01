Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UMUIH-0004x9-AF
	for mharc-grub-devel@gnu.org; Sun, 31 Mar 2013 22:16:21 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36730)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMUIC-0004wx-GR
	for grub-devel@gnu.org; Sun, 31 Mar 2013 22:16:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMUIA-0005f2-G3
	for grub-devel@gnu.org; Sun, 31 Mar 2013 22:16:16 -0400
Received: from mail-ea0-x233.google.com ([2a00:1450:4013:c01::233]:38078)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UMUIA-0005ew-9y
	for grub-devel@gnu.org; Sun, 31 Mar 2013 22:16:14 -0400
Received: by mail-ea0-f179.google.com with SMTP id f15so846973eak.24
	for <grub-devel@gnu.org>; Sun, 31 Mar 2013 19:16:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=Rgr8fv2c5U2NO1aR4pGkpwAP5nvtdIWZ6HmizgmiU7E=;
	b=MHB8hCDihxftZFUL1SEoaSegrxF3B1oCvMADNETJtncQfZ55600mEYpV/ugTsQLMcp
	OFvYZBHS53PiNUMc/vgMtuleV5di39HUsisoNouo6mvh3GvigXQ0yUrGaElQnRARIIXv
	qvGohA8v6pTkrZvauyd2IpfjzwwvjY8K9rZt+Q3s7nPhnyM8oi9mTDPoYFBLU5V21Isc
	1StEJMJeFSeaRlEXwi+R8WqonSra2vcwAC1kd4vRG7G4kV/jUiaAE1sQh+jSKht5sv1g
	nuakKFT+6NLjpZza0btXsYK4d9uUulpzTR5dRqAI2FOEOWkVdUOhrNOhERzHa7rJe8pL
	z36Q==
X-Received: by 10.14.0.73 with SMTP id 49mr32733656eea.21.1364782573518;
	Sun, 31 Mar 2013 19:16:13 -0700 (PDT)
Received: from debian.x201.phnet (245-188.1-85.cust.bluewin.ch. [85.1.188.245])
	by mx.google.com with ESMTPS id r4sm18523448eeo.12.2013.03.31.19.16.12
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 31 Mar 2013 19:16:13 -0700 (PDT)
Message-ID: <5158EDEC.1030606@gmail.com>
Date: Mon, 01 Apr 2013 04:16:12 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 5/7] add imported "FDT" module for flattened device tree
	operations
References: <CAF7UmSz+Fz0ZNhK_UKGZefe=W0qJVEsK0SKrTJwqm_4-F8g5Tw@mail.gmail.com>
In-Reply-To: <CAF7UmSz+Fz0ZNhK_UKGZefe=W0qJVEsK0SKrTJwqm_4-F8g5Tw@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB52A910DE04B8C62B1F4B526"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::233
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
X-List-Received-Date: Mon, 01 Apr 2013 02:16:20 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB52A910DE04B8C62B1F4B526
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Could you put the library itself into a separate tar rather than patch?


--------------enigB52A910DE04B8C62B1F4B526
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlFY7ewACgkQNak7dOguQgkBpwD/WxD63L4MCIVSylBzpM81/RBn
5OPlc6CJMJ+GdTsO2z4A/23S1pG2uWVLmI4eGqC7JfCFOXcEhIPqW2qfUw5jViDY
=AP5u
-----END PGP SIGNATURE-----

--------------enigB52A910DE04B8C62B1F4B526--

