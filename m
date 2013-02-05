Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U2d5T-0007Yi-Kq
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2013 02:37:03 -0500
Received: from eggs.gnu.org ([208.118.235.92]:32948)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U2d5Q-0007Xi-Im
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:37:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U2d5O-0006tj-U5
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:37:00 -0500
Received: from mail-bk0-f54.google.com ([209.85.214.54]:54313)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U2d5O-0006tT-NV
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:36:58 -0500
Received: by mail-bk0-f54.google.com with SMTP id w5so3155795bku.13
	for <grub-devel@gnu.org>; Mon, 04 Feb 2013 23:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=d+BeYHdCa+qKDWKL+fnF0Fq6qwAyAtnWAHykxvUSGxQ=;
	b=q7BkUwX7NqpTR0fG1CnbpB+Dajjc/9X8sDMWlJBRgwAodcaPk9WzxUnwuI/z/vhlhQ
	x+9reCw08F6dovTkCRCLMu3+GxXlzsorAbu05wrfaKogiP5ZjF+YjemWV6Qkaivq+fmc
	8qUIte1F4jH2MQNhqNQzDmUuDSnJySvN+1WFuybEIFAZuiJJt/vnY3/GC+pcIkmHlVdA
	cQ+xWsxRIA92crMYXu0/zzb/2EIygjI4kc4wCiY89vydBr2X+3RFQgdetxeYdfylPTd3
	8DV2SBtJVfckincxCRvNaw1JqDhOy3I7VsRdnukFooQZKsbIWbgpCMz7I6FrMDBxRhKc
	U7LA==
X-Received: by 10.204.6.5 with SMTP id 5mr6199566bkx.26.1360049817266;
	Mon, 04 Feb 2013 23:36:57 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id r17sm6008526bkw.21.2013.02.04.23.36.56
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 04 Feb 2013 23:36:56 -0800 (PST)
Message-ID: <5110B696.6040705@gmail.com>
Date: Tue, 05 Feb 2013 08:36:54 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.11) Gecko/20121122 Icedove/10.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Console Resolution with GRUB2
References: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
	<7BA83AD3-3A95-48E9-A48D-32A2EA555D7C@colorremedies.com>
In-Reply-To: <7BA83AD3-3A95-48E9-A48D-32A2EA555D7C@colorremedies.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig237A17BB2B8CD16685926C09"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.214.54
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
X-List-Received-Date: Tue, 05 Feb 2013 07:37:02 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig237A17BB2B8CD16685926C09
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.02.2013 06:32, Chris Murphy wrote:

>=20
> On Feb 4, 2013, at 9:35 PM, "D.J.J. Ring, Jr." <n1ea@arrl.net> wrote:
>=20
>> Hello everyone,
>>
>> I thought I'd post here as my post is not exactly help, but that also =
will be welcome.
>>
>> Prior to GRUB2 it was quite easy to change virtual console resolution.=

>>
>> There are some of us who still use console without  X windows.  One su=
ch group is older persons who cannot see at anything except 640x480 resol=
ution.
>=20
> Well technically that's a terrible resolution for reading due to pixeli=
zation. The better way to deal with this is setting a larger font size fo=
r the higher resolution of the display. I can't even think of any laptop =
or desktop LCD's with a native resolution of 640x480. So to force it to a=
 lower, and thus non-native resolution, makes the problem worse.
>=20

Agreed. To increase font size regenerate unicode.pf2 using grub-mkfont wi=
th appropriate -s option. E.g.
grub-mkfont -s 24 -o unicode.pf2 /usr/share/fonts/X11/mis/unifont.pcf.gz

Put resulting file in /boot/grub/unicode_24.pf2 and add
GRUB_FONT_PATH=3D/boot/grub/unicode_24.pf2
to /etc/default/grub

> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig237A17BB2B8CD16685926C09
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlEQtpYACgkQNak7dOguQgmnIQD+JJR3N2PlDNhCsz+f1OJ1OQzt
OHrjJtc1JNQg6gl/x9sA/imXvVpUTEbA1GhFgg2yglPuwzU8fHStV7rI5rlw0BYL
=nVOe
-----END PGP SIGNATURE-----

--------------enig237A17BB2B8CD16685926C09--

