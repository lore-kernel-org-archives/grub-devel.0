Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vu4KQ-0001v8-DK
	for mharc-grub-devel@gnu.org; Fri, 20 Dec 2013 12:57:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56726)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1Vu4KF-0001um-UV
	for grub-devel@gnu.org; Fri, 20 Dec 2013 12:57:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1Vu4K7-00082M-H7
	for grub-devel@gnu.org; Fri, 20 Dec 2013 12:57:27 -0500
Received: from gmmr5.centrum.cz ([2a00:da80:0:502::4]:50437)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1Vu4K7-00081t-9x
	for grub-devel@gnu.org; Fri, 20 Dec 2013 12:57:19 -0500
Received: from gm-as1.cent (unknown [10.32.3.102])
	by gmmr5.centrum.cz (Postfix) with ESMTP id A3C69105E
	for <grub-devel@gnu.org>; Fri, 20 Dec 2013 18:57:17 +0100 (CET)
Received: by gm-as1.cent (Postfix, from userid 65534)
	id 9D214202185F0; Fri, 20 Dec 2013 18:57:17 +0100 (CET)
X-Original-From: starous@volny.cz
X-Envelope-To: grub-devel@gnu.org
X-Original-IP: 193.86.90.90
Received: from [192.168.6.11] (unknown [193.86.90.90])
	by gm-smtp2.centrum.cz (Postfix) with ESMTPX id 5FFDC9C472
	for <grub-devel@gnu.org>; Fri, 20 Dec 2013 18:57:15 +0100 (CET)
Message-ID: <52B484F8.9030706@volny.cz>
Date: Fri, 20 Dec 2013 18:57:12 +0100
From: =?UTF-8?B?QWxlxaEgTmVzcnN0YQ==?= <starous@volny.cz>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Thunderbird/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Important EHCI bugfix (Re: grub-2.02~beta1 happened)
References: <52B2513C.7070104@gmail.com> <52B35030.7060303@volny.cz>
	<52B43513.9040206@gmail.com>
In-Reply-To: <52B43513.9040206@gmail.com>
X-Enigmail-Version: 1.6
OpenPGP: id=9AEF08D1
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="ME5OUUl6jrH3Eo5u6tGQrdiuTp6R5mB8W"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:da80:0:502::4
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
X-List-Received-Date: Fri, 20 Dec 2013 17:57:36 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--ME5OUUl6jrH3Eo5u6tGQrdiuTp6R5mB8W
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Dne 20.12.2013 13:16, Vladimir '=CF=86-coder/phcoder' Serbinenko napsal(a=
):
> On 19.12.2013 20:59, Ale=C5=A1 Nesrsta wrote:
>> Hi Vladimir,
>>
>> it would be fine if the bugfix, posted by me in ML thread "EHCI/USBMS
>> corrections" (12/16/2013), will be included in the final release. It
>> solves serious bug.
>>
> Check the git, it's already there, in cleaned up form.
Nice, thanks!

BR,
Ales


--ME5OUUl6jrH3Eo5u6tGQrdiuTp6R5mB8W
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.22 (GNU/Linux)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iF4EAREIAAYFAlK0hPkACgkQT72HYprvCNGzCgD/Rq33QKP7nHv4KuIZAj9bKDg1
0g8HxwX1rUQm143k6VIA/iP0q31t7tcClASSowOct9s7HO4vGw63RTub7zWndWEh
=lJBN
-----END PGP SIGNATURE-----

--ME5OUUl6jrH3Eo5u6tGQrdiuTp6R5mB8W--

