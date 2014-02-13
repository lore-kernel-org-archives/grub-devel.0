Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WDjyy-0005Ve-1s
	for mharc-grub-devel@gnu.org; Wed, 12 Feb 2014 19:16:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50732)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WDjyr-0005Un-OT
	for grub-devel@gnu.org; Wed, 12 Feb 2014 19:16:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WDjyn-0000iY-1H
	for grub-devel@gnu.org; Wed, 12 Feb 2014 19:16:41 -0500
Received: from mail-qc0-x22a.google.com ([2607:f8b0:400d:c01::22a]:34666)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WDjym-0000iS-TL
	for grub-devel@gnu.org; Wed, 12 Feb 2014 19:16:36 -0500
Received: by mail-qc0-f170.google.com with SMTP id e9so16808241qcy.15
	for <grub-devel@gnu.org>; Wed, 12 Feb 2014 16:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:content-type:message-id:mime-version:subject:date:references
	:to:in-reply-to;
	bh=/BcRAV4qum2q7DEmb1o2PUiJTBZ6dKOkf+sjvb2vAB4=;
	b=W6jdME7aZaNEnyGdGlmaJ5hTN5kEY4EIMw0e+tWPYFj3pyAitByewCDgJe0ni3k66C
	EfGvhew1jbVCE9elxRM91/B3jmi014FDdOcLOr1iIE3p7Z6ufPQ9SRa2Ps02FEQMipk1
	BtC780wiq5mSI8ZyvtQ9PNlckO31HMlpFTW9EJ0UBvgNgUaPuDe/knxzFst9M2n7x0We
	LHK/zEthONDu3/s5elephdZvY6Pst4pJnGdWrEx3SF9JY85u5aQpnNgFsK6KJDys3hdT
	j0SJBbZktH98bg8i9EgWL4e8eTGfEyM8SwvTVQiSRR3oOMzQG++eXMCO7rP1MqhzXMu6
	Ehqg==
X-Received: by 10.140.26.240 with SMTP id 103mr42324933qgv.92.1392250595900;
	Wed, 12 Feb 2014 16:16:35 -0800 (PST)
Received: from [10.0.1.108] (c-98-216-17-157.hsd1.nh.comcast.net.
	[98.216.17.157])
	by mx.google.com with ESMTPSA id w9sm142549qax.3.2014.02.12.16.16.34
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 12 Feb 2014 16:16:35 -0800 (PST)
From: SevenBits <sevenbitstech@gmail.com>
Content-Type: multipart/signed;
	boundary="Apple-Mail=_C3E50959-4363-41E3-AAB0-0ECB1B84FF5A";
	protocol="application/pgp-signature"; micalg=pgp-sha512
Message-Id: <1F68B131-2351-4B10-9458-99FDE75B4293@gmail.com>
Mime-Version: 1.0 (Mac OS X Mail 7.1 \(1827\))
Subject: Re: troubleshooting boot hang
Date: Wed, 12 Feb 2014 19:16:32 -0500
References: <D6154E3D-520D-4955-A7F6-855BE34955C0@colorremedies.com>
	<CAHh2SOQUR_KK4GUfDC7FGrSD3WZaAX9asS0vbVdd3Oivsqf5bw@mail.gmail.com>
	<172A8C27-2431-456B-A8F4-2F3885908287@colorremedies.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <172A8C27-2431-456B-A8F4-2F3885908287@colorremedies.com>
X-Mailer: Apple Mail (2.1827)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22a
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
X-List-Received-Date: Thu, 13 Feb 2014 00:16:46 -0000


--Apple-Mail=_C3E50959-4363-41E3-AAB0-0ECB1B84FF5A
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=windows-1252

On Feb 12, 2014, at 7:13 PM, Chris Murphy <lists@colorremedies.com> =
wrote:

>=20
> On Feb 10, 2014, at 3:40 PM, Jordan Uggla <jordan.uggla@gmail.com> =
wrote:
>=20
>> On Thu, Feb 6, 2014 at 7:56 AM, Chris Murphy =
<lists@colorremedies.com> wrote:
>>>=20
>>> GRUB 2.00-25 (Fedora 20) booting a 2011 MacbookPro in EFI mode.
>>>=20
>>> About 1 in 4 times, I get a boot hang with a particular kernel =
entry. I choose the entry in grub, press return, the grub menu goes away =
and is replaced with a black screen with a white _ and that's it. =
Nothing.
>>>=20
>>> If I add 'set debug=3Dall' right before the linuxefi line
>>=20
>> Can you reproduce this problem using the "linux" and "initrd" =
commands
>> rather than "linuxefi" and "initrdefi"?
>=20
> I haven't tried it. I'm fairly certain it was a bad kernel build or =
rpm download because it hasn't happened with any kernel before or since; =
yet it has the same transient occurrence even after reinstalling =
regardless of Btrfs compression options. If it's useful, I'll try to =
reproduce with linuxefi/initrdefi and if so, try to reproduce with =
linux/initrd.

linuxefi is a nonstandard command I believe, added in by a downstream =
source. It=92s always better to test with standard commands here.

>=20
>=20
> Chris Murphy
> _______________________________________________
> Help-grub mailing list
> Help-grub@gnu.org
> https://lists.gnu.org/mailman/listinfo/help-grub


--Apple-Mail=_C3E50959-4363-41E3-AAB0-0ECB1B84FF5A
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP using GPGMail

-----BEGIN PGP SIGNATURE-----
Version: GnuPG/MacGPG2 v2.0.20 (Darwin)
Comment: GPGTools - http://gpgtools.org

iQEcBAEBCgAGBQJS/A7hAAoJEFbRvtGxmFPEGn8H/1phQKKhG/c7pEFNR8NEt+ov
5gz2aSW1z6odYaQqRFdPDiqjbNCTZqnB6rKFiTvX2OFlpAZM9brsEVXR66F257kH
sbUrUXLEPqiUAo9B+A12vuLpiuJiGbrAAAyjpdhgorMJLEJQgW/bRboc7/U4G+Kk
X9lgGKHd/KZnoxJFErksso402PE2bVCTeJTM9OiAjPghhPaXXHZ0mVqM4Xn9Dq9R
FYavkFCSFOEjDJ9ENCRc4ILoy9VyUBBuEbtmIbN2L3h0pCSgzS0mlX0f7anjwme6
SSB87Xt+ZSHELtayFigTaj0Ce8wITJzxZAIDt6HKOxS+K50vHuC3aqTTVUZ8FHI=
=URfq
-----END PGP SIGNATURE-----

--Apple-Mail=_C3E50959-4363-41E3-AAB0-0ECB1B84FF5A--

