Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UbANR-0001yT-97
	for mharc-grub-devel@gnu.org; Sat, 11 May 2013 10:02:21 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43010)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UbANO-0001wr-La
	for grub-devel@gnu.org; Sat, 11 May 2013 10:02:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UbANN-0001Ra-Rx
	for grub-devel@gnu.org; Sat, 11 May 2013 10:02:18 -0400
Received: from mail-ee0-f47.google.com ([74.125.83.47]:40772)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1UbANN-0001RW-LY
	for grub-devel@gnu.org; Sat, 11 May 2013 10:02:17 -0400
Received: by mail-ee0-f47.google.com with SMTP id t10so72195eei.6
	for <grub-devel@gnu.org>; Sat, 11 May 2013 07:02:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:x-enigmail-version:content-type;
	bh=BEEFBQ1WADUMkYd0FU6mqwehmcUnDtYEvRsDI7a7eGI=;
	b=kPdMcK/WGD8lFBLP9BYipXYBdJZQa5qsJBkC1syIcZFlU4tfonCe/1fHgoRVSkPhLR
	QktyfJKyvt3yvBXoUSm7njYv0S2dVXhoIxe1zzm9QEURXxr8TW77nxvUfq+5oP4L+3sO
	9OzbuCiFi9uQmJJpMTmMSbLQa4B31BQV2YlKaS0jVAhzqnYxCFlnIoB7flXCz5hlhP/k
	9AUu4NwCmFD09I8fJe/YXBQt0Fexd9nWrjYHF45R6GmnbCyqAoVH/3NZNYOkr/MXyZgN
	LRMPx/tFWQoITufKOLYnWVloOCbthXDHvyv3mExq/Ba6kEqiptdC/wW/pPmvZPg88S4z
	QYTQ==
X-Received: by 10.14.111.129 with SMTP id w1mr54138835eeg.13.1368280936863;
	Sat, 11 May 2013 07:02:16 -0700 (PDT)
Received: from debian.x201.phnet (vpn-global-dhcp1-19.ethz.ch.
	[129.132.208.19])
	by mx.google.com with ESMTPSA id s8sm10165419eeo.4.2013.05.11.07.02.14
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 11 May 2013 07:02:16 -0700 (PDT)
Message-ID: <518E4F62.4000004@gmail.com>
Date: Sat, 11 May 2013 16:02:10 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: Leif Lindholm <leif.lindholm@linaro.org>, 
	The development of GRUB 2 <grub-devel@gnu.org>
Subject: ARM automated testing
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1DCCDBE2830E6D1540B24677"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.83.47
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
X-List-Received-Date: Sat, 11 May 2013 14:02:19 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1DCCDBE2830E6D1540B24677
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Which QEMU target would be the most appropriate for automated testing?
What is the matching u-boot target?
What about arm-efi in qemu?


--------------enig1DCCDBE2830E6D1540B24677
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlGOT2IACgkQNak7dOguQglEOgD/ZQaT3AUlv5CevKh5+lAQiHDY
lKNh76DQ/kiRjNuzPmcA/jzi9j88mZWWHlZbum0J8pCj7Xt6IuE1vvxmt6ym9Cw4
=bMlD
-----END PGP SIGNATURE-----

--------------enig1DCCDBE2830E6D1540B24677--

