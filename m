Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jNdky-0005LH-QO
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2020 10:38:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34870)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <eric@metricspace.net>) id 1jNdkw-0005L7-VC
 for grub-devel@gnu.org; Sun, 12 Apr 2020 10:38:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1jNdkw-00044q-1Z
 for grub-devel@gnu.org; Sun, 12 Apr 2020 10:38:42 -0400
Received: from mail.metricspace.net ([2001:470:1f11:617::107]:10846)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <eric@metricspace.net>) id 1jNdkv-00044Q-TM
 for grub-devel@gnu.org; Sun, 12 Apr 2020 10:38:41 -0400
Received: from [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f] (unknown
 [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (Client did not present a certificate)
 (Authenticated sender: eric)
 by mail.metricspace.net (Postfix) with ESMTPSA id 218916136
 for <grub-devel@gnu.org>; Sun, 12 Apr 2020 14:38:41 +0000 (UTC)
To: grub-devel@gnu.org
From: Eric McCorkle <eric@metricspace.net>
Autocrypt: addr=eric@metricspace.net; prefer-encrypt=mutual; keydata=
 mDMEXonLJBYJKwYBBAHaRw8BAQdA4oHU11A8qtqD0EtRofyORHbGX1ZIT/mnk9eceKQx56q0
 JEVyaWMgTWNDb3JrbGUgPGVyaWNAbWV0cmljc3BhY2UubmV0PoiZBBMWCABBAhsDBQkB4TOA
 BQsJCAcCBhUKCQgLAgQWAgMBAh4BAheAFiEEPfuJobsx0Me4pIwLPOOjZtwQVqwFAl6JzIAC
 GQEACgkQPOOjZtwQVqy2DgD+IRCNNfb7C16fjEHazDMBwmBIMz+CTJUdhoz73P9iy0cA/ixK
 83qOW46q1fpCpaZtPvv0FRpcZ5EppnNQ0Yuh40YLuDgEXonLJBIKKwYBBAGXVQEFAQEHQCxw
 rRXlvDoXgDGv2WMrLy9UaJ4fNWXIdlaiiKZIH7lBAwEIB4h+BBgWCAAmFiEEPfuJobsx0Me4
 pIwLPOOjZtwQVqwFAl6JyyQCGwwFCQHhM4AACgkQPOOjZtwQVqxS7wD+JgzZC4995EL9j2iB
 qhPUZTIgs61IypLoDx+o1zsSfvkBALs+/jvkQL4plT0hGtfFaa0iMnLeIXKd/1FSNGSD9hQI
Subject: Copyrights and licenses
Message-ID: <2bff8c6a-3b19-38f1-8822-389bd1bec0b9@metricspace.net>
Date: Sun, 12 Apr 2020 10:38:36 -0400
User-Agent: Mozilla/5.0 (X11; FreeBSD amd64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="WZX1IbTMy8uuU1mPktDhoygTQHNcVKgyc"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2001:470:1f11:617::107
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 12 Apr 2020 14:38:44 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--WZX1IbTMy8uuU1mPktDhoygTQHNcVKgyc
Content-Type: multipart/mixed; boundary="m77u5ByfJLqksDRhg8jFzZOYdafryTTub";
 protected-headers="v1"
From: Eric McCorkle <eric@metricspace.net>
To: grub-devel@gnu.org
Message-ID: <2bff8c6a-3b19-38f1-8822-389bd1bec0b9@metricspace.net>
Subject: Copyrights and licenses

--m77u5ByfJLqksDRhg8jFzZOYdafryTTub
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable

As part of my work on FreeBSD (re)-integration, I would like to pull in
some code from the FreeBSD loader for GELI volumes.  Specifically, there
were some changes a while back that did things like store keys and check
new volumes against the cached keys.  I also noticed when I looked at
the current GELI code in grub that it doesn't seem to be zeroing out
keys properly when done with them.

This of course introduces a licensing question.  The FreeBSD loader code
is under the 2-clause BSD license.  I noticed that the current GELI code
seems to incorporate a 2-clause BSD banner; is it therefore acceptable
to simply update the banner?


--m77u5ByfJLqksDRhg8jFzZOYdafryTTub--

--WZX1IbTMy8uuU1mPktDhoygTQHNcVKgyc
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQQ9+4mhuzHQx7ikjAs846Nm3BBWrAUCXpMn8AAKCRA846Nm3BBW
rJisAQDOpgr7BecKN3DdxjuC0xKO6tk3cKfDUVUoz9nj7ShZKQEAzDnIdVa5GBHF
5uPWzIGjD0UfFKUiL7UNICHswO/+dwk=
=e9kA
-----END PGP SIGNATURE-----

--WZX1IbTMy8uuU1mPktDhoygTQHNcVKgyc--

