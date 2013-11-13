Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vgb7q-0007KK-46
	for mharc-grub-devel@gnu.org; Wed, 13 Nov 2013 09:08:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44926)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vgb7g-0007K5-4O
	for grub-devel@gnu.org; Wed, 13 Nov 2013 09:08:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vgb7X-0006Zv-O2
	for grub-devel@gnu.org; Wed, 13 Nov 2013 09:08:48 -0500
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:44952)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vgb7X-0006Zj-I5
	for grub-devel@gnu.org; Wed, 13 Nov 2013 09:08:39 -0500
Received: by mail-wi0-f181.google.com with SMTP id f4so844486wiw.2
	for <grub-devel@gnu.org>; Wed, 13 Nov 2013 06:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=z7O+1AbxfLFI9ptmrlqM2instuw/PvZxJk1Jbyddnqo=;
	b=GvbbzuDc5/Sws6w90Sq5Gygqi50zbh/vfpTnd4c++xQRPSiKAqY9jVyuhrcz+oPWXN
	eDv6oAXxsFtDbmnt8QeIgciksc7hFqN9zFOoEOwpSIpkmaIQcQw5qz+RT/asixht4C1Z
	DOHr+7HJztYmOzwsVrf7i3SEFHSp13Wbl56jXj75fcZR9hPNGEsN9qX4m/3TjCVSktbq
	psLtv5VUoThveMetRvcAIT4hM28MA/yFyANEjKiQhTvwI51JiUL2wn9W/YqFiLZG31Ao
	p6hEQd/Rd2xQevuygHA1HBJtrNR+w+QKrovoIrNIvqvpVXUnBeWyzvK6LYaI0fNxR7A7
	iZXA==
X-Received: by 10.180.85.42 with SMTP id e10mr21088634wiz.1.1384351718116;
	Wed, 13 Nov 2013 06:08:38 -0800 (PST)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id hv5sm55398295wib.2.2013.11.13.06.08.37
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 13 Nov 2013 06:08:37 -0800 (PST)
Message-ID: <528387E3.9030703@gmail.com>
Date: Wed, 13 Nov 2013 15:08:35 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Division clash between core and libgcc on ARM
References: <20131113134253.GL16147@riva.ucam.org>
In-Reply-To: <20131113134253.GL16147@riva.ucam.org>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2TEQILKQPQGFPIPIFAGXH"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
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
X-List-Received-Date: Wed, 13 Nov 2013 14:08:56 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2TEQILKQPQGFPIPIFAGXH
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 13.11.2013 14:42, Colin Watson wrote:
> How does this look?
>=20
>         * grub-core/kern/misc.c: Don't redirect divisions in the
>         GRUB_UTIL case.
You also need similar adjustment to misc.h


------enig2TEQILKQPQGFPIPIFAGXH
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKDh+MACgkQmBXlbbo5nOvIJAD+M3sQ0WA1jniY2h8iZFShde7y
JPph3zMd1FgcfvYRyB0A/1CBnRXwrjODTU/mBKIXR3Bl52y/iUqf8BgW5yWPtzCz
=osh2
-----END PGP SIGNATURE-----

------enig2TEQILKQPQGFPIPIFAGXH--

