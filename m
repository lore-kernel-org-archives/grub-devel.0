Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxTqy-0001aP-Ox
	for mharc-grub-devel@gnu.org; Sun, 29 Dec 2013 22:49:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34984)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VxTqw-0001Vy-Cc
	for grub-devel@gnu.org; Sun, 29 Dec 2013 22:49:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VxTqv-0003hc-Hz
	for grub-devel@gnu.org; Sun, 29 Dec 2013 22:49:18 -0500
Received: from mail-wg0-x230.google.com ([2a00:1450:400c:c00::230]:54025)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VxTqv-0003hV-AI
	for grub-devel@gnu.org; Sun, 29 Dec 2013 22:49:17 -0500
Received: by mail-wg0-f48.google.com with SMTP id z12so9810949wgg.27
	for <grub-devel@gnu.org>; Sun, 29 Dec 2013 19:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=8EwAylO43KNzcHzN5sdhDFOfXIfjiQZUJjWKrS/+sVg=;
	b=J1YOourvkDBj4g4ZG3JQ6rHqhi+2eRSBiT8wwjYvvkaWo2DzOF57Hv14XLsJ2ZNYGm
	2HDZQSaX+1ijVqfonrndFv9JvploEkcnTrVsVv88IrTO3yfUrRpeS1vuvJz8JsMP+lt2
	cbZN6ambl9c3kBPQJiLxZHot0wzW6rh4VsG9qxilst7Sf0okG9SLvqXNlP5ScKyUBJXY
	d+6SXffg4d9O6UQ/qQXOoGDVXiQ9mwMYJLF89c0FDUKhmSWg2HFuAJOS6uB+iP4udMjH
	z9YBdLmaLlMM/2OATrOlJ2F2XcDdxURjmmXCnLpvYyUsRWM6eIrYcG+kR4aQNytb+Agk
	jXaw==
X-Received: by 10.180.38.35 with SMTP id d3mr41723335wik.2.1388375355928;
	Sun, 29 Dec 2013 19:49:15 -0800 (PST)
Received: from ?IPv6:2001:67c:20a1:1068:3e97:eff:fe6a:16ab?
	([2001:67c:20a1:1068:3e97:eff:fe6a:16ab])
	by mx.google.com with ESMTPSA id j3sm65007170wiy.3.2013.12.29.19.49.15
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 29 Dec 2013 19:49:15 -0800 (PST)
Message-ID: <52C0ED3A.3080308@gmail.com>
Date: Mon, 30 Dec 2013 04:49:14 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: Leif Lindholm <leif.lindholm@linaro.org>
Subject: Re: [PATCH 6/7] mkimage: support images which require full relocation
	at mkimage time.
References: <1388342839.32105.25.camel@hastur.hellion.org.uk>
	<1388342856-18317-6-git-send-email-ijc@hellion.org.uk>
	<20131229225300.GA29433@bivouac.eciton.net>
In-Reply-To: <20131229225300.GA29433@bivouac.eciton.net>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="cxMlsOer6hFNPl53LXLsLi6qdusjMMPST"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::230
Cc: grub-devel@gnu.org, Ian Campbell <ijc@hellion.org.uk>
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
X-List-Received-Date: Mon, 30 Dec 2013 03:49:19 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--cxMlsOer6hFNPl53LXLsLi6qdusjMMPST
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 29.12.2013 23:53, Leif Lindholm wrote:
> For this to actually print a default value, you need to also update
> the help_filter function. Also, you probably want a %p here.

This is not a pointer in the address space of running process, so %p is
not the right qualifier for it. 0x%x if needed only on 32-bit arch or
0x%llx if on 64-bit as well would be a better alternative.



--cxMlsOer6hFNPl53LXLsLi6qdusjMMPST
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLA7ToACgkQmBXlbbo5nOsbOwD/TeBeBZ0pP/xSnWto0ioQOokS
tHh11+3tmMbSnYjzXTQBAI7j9F1dhHCF1lJVFioR3xx2AZMIBnmEhW0xT1mr6ZaY
=sbmS
-----END PGP SIGNATURE-----

--cxMlsOer6hFNPl53LXLsLi6qdusjMMPST--

