Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlDWG-0007oG-VV
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 02:57:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57633)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlDWA-0007o6-3F
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:57:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlDW4-0007LX-Ow
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:57:10 -0500
Received: from mail-ea0-x236.google.com ([2a00:1450:4013:c01::236]:48420)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlDW4-0007LM-H6
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:57:04 -0500
Received: by mail-ea0-f182.google.com with SMTP id o10so4439746eaj.41
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 23:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=BMntBu7RNGWprOE6rQriatPmv1oQ8lRDdFqn7oMvJ8Q=;
	b=k+UQY/ttzXoYEp/Sp6c3q7J4MO5+oeVRI218oyQIkdpO/M1YdhWCxiIhwgYJiP2BNh
	IhEM9GCj8PnNOAzSMZz8WOJWrRTJkqn1CYqmm40eUMI/XYoozv/e2RHbtgMKvYQaXFJ7
	8ZLfiziQMT9qKBgQBmwWWTi+9hzerTJZkaz1hzDsfPjTVAIxyLgK7MoGY+nro+GD3bad
	4/zRfvEwKoMpIgF6BCAYNXPbj6qcFiSGvt4W18kAI63OVVSV2Kk9cMfwojzG9uCFRFQq
	AYGJiorhuYMNpUHyBkWEMTQmPWCVirdElzAGRFSvpsYkbmlP7VdSTgEBkltlBwg5/3f0
	7PQA==
X-Received: by 10.14.182.199 with SMTP id o47mr39464313eem.7.1385452623609;
	Mon, 25 Nov 2013 23:57:03 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id g47sm6342823eeo.19.2013.11.25.23.57.01
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 25 Nov 2013 23:57:02 -0800 (PST)
Message-ID: <52945445.30403@gmail.com>
Date: Tue, 26 Nov 2013 08:56:53 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Configure grub for pxe boot and nfs-mounted root
References: <CAPSTskt19WDELzTM230a2-JWJQycKPTWgag4UqJEckzvZ6vFLA@mail.gmail.com>
	<CAPSTskuBvdaVH=WPHcaKLTC_9czPk4hxEwvo_ETahJ8i-SePvQ@mail.gmail.com>
	<CAPSTskunuaq8X6zaphbOS8qrC5qLDR2pE24XiPmxEPfOuqEhZw@mail.gmail.com>
In-Reply-To: <CAPSTskunuaq8X6zaphbOS8qrC5qLDR2pE24XiPmxEPfOuqEhZw@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2PJJPIAAXAUJCUQRLGJPN"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::236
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
X-List-Received-Date: Tue, 26 Nov 2013 07:57:15 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2PJJPIAAXAUJCUQRLGJPN
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.11.2013 08:22, Beeblebrox wrote:
>>> Found the problem. Either use -d or upgrade.
> The -d flag did not work (gave error), so I I upgraded. Works now!
>=20
-d requires an argument (consult --help)
> # grub-mknetdir  --net-directory=3D/data/tftp --subdir=3Dboot
> Netboot directory for i386-pc created. Configure your DHCP server to
> point to /data/tftp/boot/i386-pc/core.0
>=20
> The DHCP message (where to point) is also very helpful and important.
> A big hank-you to all of you.
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2PJJPIAAXAUJCUQRLGJPN
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKUVE0ACgkQmBXlbbo5nOumAgD7BLTbnUJodgxSZXACBB+iwEkW
AmghIM/EM37yWmeSPgYBAKP0LPjO1TYKrDrxcFxc6DV/t4TyA2qs+C7VvmztYEol
=hF0o
-----END PGP SIGNATURE-----

------enig2PJJPIAAXAUJCUQRLGJPN--

