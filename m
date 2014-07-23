Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XAQhs-0000Wn-1q
	for mharc-grub-devel@gnu.org; Thu, 24 Jul 2014 17:37:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54821)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XAQhq-0000Tg-8J
	for grub-devel@gnu.org; Thu, 24 Jul 2014 17:37:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XAQhp-0003Dh-JV
	for grub-devel@gnu.org; Thu, 24 Jul 2014 17:37:42 -0400
Received: from mail-we0-x229.google.com ([2a00:1450:400c:c03::229]:38582)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1XAQhp-0003DV-Dh
	for grub-devel@gnu.org; Thu, 24 Jul 2014 17:37:41 -0400
Received: by mail-we0-f169.google.com with SMTP id u56so3324157wes.14
	for <grub-devel@gnu.org>; Thu, 24 Jul 2014 14:37:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=BJg8GyUvNUnfk64Y4PspN4C1/uK07nqqcQ22aPZwf6g=;
	b=n+B9o23y2CZ8SfdyudYd4R7qiPQHLmEYL21/g8AYltyVwE2oIPkKGHnNbPN85g2Hye
	MMhXX706XITPC7WqWBc3C9Q/liVa/U+u8YRmXjckQ6MBZU/JY8KfvxT3u6NPB0VfdcrG
	cD1lweSCzkgRg73u24Z8dZr+R9KoRX/Ci6OZv6cTr5mqBOQRUxojw5I0jmnMRfJDqXje
	gZ3GYu/urJrYQYBxCqdj4h48AvtXbVZ5ZeFp6XTVhMA78sNuGTT0kUgumi9CZE6zA68C
	UaI9+peeqsxGW2BRIqYxgxQ+X4JIxSLCH9lTvv0PYwp/LdNXiiZIwHFaOV2BDbHF3JJZ
	rsTA==
X-Received: by 10.194.238.231 with SMTP id vn7mr15495402wjc.99.1406237860603; 
	Thu, 24 Jul 2014 14:37:40 -0700 (PDT)
Received: from ?IPv6:2a02:1205:34e1:3c90:3e77:e6ff:feb1:aba3?
	([2a02:1205:34e1:3c90:3e77:e6ff:feb1:aba3])
	by mx.google.com with ESMTPSA id fs3sm33152wic.20.2014.07.24.14.37.37
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 24 Jul 2014 14:37:38 -0700 (PDT)
Message-ID: <53CF6809.7000309@gmail.com>
Date: Wed, 23 Jul 2014 09:45:13 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Passing two arguments to `terminal_*` both fail to load if the
	first one fails
References: <1392245636.4489.184.camel@mattotaupa>
In-Reply-To: <1392245636.4489.184.camel@mattotaupa>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="83kR1pkXrgjS6V8i9JT73HUKRXd0hAHas"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::229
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
X-List-Received-Date: Thu, 24 Jul 2014 21:37:43 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--83kR1pkXrgjS6V8i9JT73HUKRXd0hAHas
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 12.02.2014 23:53, Paul Menzel wrote:
>         terminal_input console serial
>         terminal_output console serial
There is no "console" in coreboot.


--83kR1pkXrgjS6V8i9JT73HUKRXd0hAHas
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iF4EAREKAAYFAlPPaAkACgkQmBXlbbo5nOuTYAEAgf9KqmGkbul6EDgWsSLDSc5K
pYRwMMNOrpx/dB3McnoA/Rjcg2ryaqgkGFanjSZ9ugP0h2UWJD/iZoXOimL/gOeS
=BXnH
-----END PGP SIGNATURE-----

--83kR1pkXrgjS6V8i9JT73HUKRXd0hAHas--

