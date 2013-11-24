Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VkV7k-0007uD-UJ
	for mharc-grub-devel@gnu.org; Sun, 24 Nov 2013 03:33:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36014)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VkV7a-0007tR-Th
	for grub-devel@gnu.org; Sun, 24 Nov 2013 03:32:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VkV7S-0004iQ-Du
	for grub-devel@gnu.org; Sun, 24 Nov 2013 03:32:50 -0500
Received: from mail-ea0-x22e.google.com ([2a00:1450:4013:c01::22e]:54488)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VkV7S-0004iK-74
	for grub-devel@gnu.org; Sun, 24 Nov 2013 03:32:42 -0500
Received: by mail-ea0-f174.google.com with SMTP id b10so1567027eae.19
	for <grub-devel@gnu.org>; Sun, 24 Nov 2013 00:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=sFWOLGEg8Ui9B6ma59uRXMKfv6C3dQ1wLppeh8Gxmf0=;
	b=XoRCSgwjF+x+9kvPItpR/Ln84EbbGGtGdtM6TJ+Mj+hDKX2/ACFDQSPPRWsfXzfIy/
	CWp0KV0ShioqptSu/OoAlSp02FZrccBSht7Gz2ejhYWAgCkglGbfLSFn72WMV89tO3lH
	WcbIXaydJeLDTSn/Gh/Nw/mhtqgOZQyea7hZQAzubZ8Gy4SOz8dYUUr1IGIFW28FcZAF
	DKxZbX5oBCOnWXURNdovKoLu9gPcudJEnpVxbt2m80l9eHaLKvtcU8EtqcW+wbNGtLpw
	pv2yyCjYwmA4R7KuQpIbC7BRh9YofO68QY4wATyH4V9WfqzZlvvI0UuZiVCNI3IN4g0T
	qFww==
X-Received: by 10.14.101.4 with SMTP id a4mr28113720eeg.28.1385281960959;
	Sun, 24 Nov 2013 00:32:40 -0800 (PST)
Received: from [192.168.1.121] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id o1sm33272989eea.10.2013.11.24.00.32.39
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 24 Nov 2013 00:32:40 -0800 (PST)
Message-ID: <5291B99E.20806@gmail.com>
Date: Sun, 24 Nov 2013 09:32:30 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Configure grub for pxe boot and nfs-mounted root
References: <CAPSTskt19WDELzTM230a2-JWJQycKPTWgag4UqJEckzvZ6vFLA@mail.gmail.com>
In-Reply-To: <CAPSTskt19WDELzTM230a2-JWJQycKPTWgag4UqJEckzvZ6vFLA@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2GETATSPDJIEGNHDKPBLU"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22e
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
X-List-Received-Date: Sun, 24 Nov 2013 08:32:59 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2GETATSPDJIEGNHDKPBLU
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 24.11.2013 09:14, Beeblebrox wrote:
> d version:
> grub-mkimage --format=3Di386-pc-pxe --output=3Dgrub.pxe
> --prefix=3D'(192.168.2.1)/data/amd64/boot/grub' pxe pxecmd
No, use grub-mknetdir.


------enig2GETATSPDJIEGNHDKPBLU
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlKRuaYACgkQmBXlbbo5nOuNJAD+OSXlz3OjMTMMfSdN04/qSMME
3BAkiGaERwAI1m+o0TQBAJzrORtk5tZC9uXe4o03vinRJtQDLNh9lswgc+trRlf1
=nI/m
-----END PGP SIGNATURE-----

------enig2GETATSPDJIEGNHDKPBLU--

