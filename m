Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VcnNo-0003De-J5
	for mharc-grub-devel@gnu.org; Sat, 02 Nov 2013 22:25:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40974)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VcnNh-0003DE-RE
	for grub-devel@gnu.org; Sat, 02 Nov 2013 22:25:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VcnNc-0002st-Fv
	for grub-devel@gnu.org; Sat, 02 Nov 2013 22:25:37 -0400
Received: from mail-ee0-x22f.google.com ([2a00:1450:4013:c00::22f]:54431)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VcnNc-0002sm-67
	for grub-devel@gnu.org; Sat, 02 Nov 2013 22:25:32 -0400
Received: by mail-ee0-f47.google.com with SMTP id c13so445668eek.6
	for <grub-devel@gnu.org>; Sat, 02 Nov 2013 19:25:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type; bh=qbmvK2p0aDQfmSqptYF97Sqpzlu+3Lim9Aq9obE9DWo=;
	b=VsZFFZLRnaq5NbaJk52jQr477+S6kB2zvwD+MuX1Vm1GwXZZOnb7fzQUMJex4VIBuD
	d529TlBh+eL/+Pi28V4anUhjREHFevNobE7ZczBjdfWzgRDQDRmgBN9S2J6qd57NjKTa
	nTUXnW8oVE3kV+ZLfPOTKKOrIr78kpBfS4H2fGNhLib/gHjVdGTMSdpLhkX1Zc8EeVIB
	W9LcKKkzweHXKbLbmaV3PkaV70gHhhQwdXs2oPd8OWv1HXEAwn7vSLU5itR9q9TMUQEW
	AUD3xk/vwmLwfDkCHKN6g+bYXeE4/VkU+jvFMeugYPcR2WOM1WALKUbDYfbbsFXXUhiO
	EEPg==
X-Received: by 10.15.107.193 with SMTP id cb41mr1936656eeb.82.1383445531392;
	Sat, 02 Nov 2013 19:25:31 -0700 (PDT)
Received: from [192.168.1.16] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id
	x47sm27578546eea.16.2013.11.02.19.25.30 for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 02 Nov 2013 19:25:30 -0700 (PDT)
Message-ID: <5275B419.7010207@gmail.com>
Date: Sun, 03 Nov 2013 03:25:29 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131005 Icedove/17.0.9
MIME-Version: 1.0
To: attila.lendvai@gmail.com, The development of GRUB 2 <grub-devel@gnu.org>
Subject: [RFT] Truecrypt rescue image support
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2FALVMPELFSKISRFWCPGN"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22f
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
X-List-Received-Date: Sun, 03 Nov 2013 02:25:43 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2FALVMPELFSKISRFWCPGN
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello, all. Basing my code on the information about truecrypt rescue
image layout from Attila Lendvai's project I wrote its support in GRUB.
Now you can do
truecrypt <truecrypt ISO>
boot
instead of having to go through ruby converter.
Since I don't use truecrypt myself I couldn't test it.
Could someone test it?
It's available from
http://git.savannah.gnu.org/cgit/grub.git/log/?h=3Dtruecrypt
@Attila: Thanks for figuring out the protocol. Do you have any problems
with that information being used in that way?


------enig2FALVMPELFSKISRFWCPGN
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJ1tBkACgkQNak7dOguQgnM1AEArXgIF4tsUU6RS1qDiML+vVuS
SxFy/I0H9PBFxju9tEEA/3n0CRPW1EY/UHy2tAMe8oMLrDE2vWYbu9/teiyx2Tj2
=y+Sy
-----END PGP SIGNATURE-----

------enig2FALVMPELFSKISRFWCPGN--

