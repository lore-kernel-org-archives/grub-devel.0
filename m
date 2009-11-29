Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEmYR-0001PF-0e
	for mharc-grub-devel@gnu.org; Sun, 29 Nov 2009 11:23:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEmYP-0001PA-Vj
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:23:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEmYL-0001Nv-GC
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:23:17 -0500
Received: from [199.232.76.173] (port=37731 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEmYL-0001Ni-9l
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:23:13 -0500
Received: from mail-bw0-f215.google.com ([209.85.218.215]:54468)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NEmYL-0006AO-0E
	for grub-devel@gnu.org; Sun, 29 Nov 2009 11:23:13 -0500
Received: by bwz7 with SMTP id 7so1458924bwz.26
	for <grub-devel@gnu.org>; Sun, 29 Nov 2009 08:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=eDbOcVHHhQN87uHxxKTXl5KzYQTpm9e/0VkLqlu3h4M=;
	b=tOh9u16elT1s+8P+lVIucIpE6Ypz7/V1eA/GSOM8ZY6p7oK04qbN/r0Y/nD6T8rhhD
	OXbBfqILRXQZbDfr9nH85Oq+QIo7CjWlX1ack/NUshbi6oIb/Ta6ITl1vT7KaDXXokBo
	2McMj62/AOOHMW3dKVYyfWz4XKu1QlD1nLTe4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=s0JphGXnmCWugXgmOLLs5inN8FnvwKw70stjLyzStXS8HC26ugYw1ypIr4QeqTJ20D
	OicvH2pDisAWwm6c5vL23nDkknu+I/Qb/y02/baqo6+fl6L/qRoK7cFDRU+s/L9M5hRK
	L9o3SisLDSrP0yQzxsD+vsDTJDmw6Y8HKy1Wc=
Received: by 10.204.154.208 with SMTP id p16mr3452356bkw.80.1259511791436;
	Sun, 29 Nov 2009 08:23:11 -0800 (PST)
Received: from debian.bg45.phnet (130-55.76-83.cust.bluewin.ch [83.76.55.130])
	by mx.google.com with ESMTPS id 16sm903440bwz.7.2009.11.29.08.23.09
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 29 Nov 2009 08:23:10 -0800 (PST)
Message-ID: <4B129FE5.9090701@gmail.com>
Date: Sun, 29 Nov 2009 17:23:01 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B0E062F.6000000@gmail.com>
	<1259226689.2847.3.camel@fz.local>	<4B0E9E51.4090803@gmail.com>	<a5d587fb0911261414w45e90eacsd9dbf8241920a3a4@mail.gmail.com>	<4B0F21C8.3@gmail.com>	<a5d587fb0911270142jb327bf6r2c4e9d1fb0b933e3@mail.gmail.com>	<4B108113.5010407@gmail.com>	<a5d587fb0911281353s5f319a24kd873f3aec71cebe3@mail.gmail.com>	<4B11A7A8.9010404@gmail.com>	<a5d587fb0911290319g479a63b1kf9d560185ccff25a@mail.gmail.com>
	<4B129DE3.6010009@gmail.com>
In-Reply-To: <4B129DE3.6010009@gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig5D0B4A717D2B72ED61FE3630"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: fonts for gfxmenu, help needed
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Nov 2009 16:23:18 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig5D0B4A717D2B72ED61FE3630
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Qianqian Fang wrote:
> Michal Suchanek wrote:
>> It's good enough to read the character but if I designed a theme with
>> this character in some large caption I would immediately start looking=

>> for a font that has a decent glyph for this character. It's far from
>> nice to look at.
>>  =20
>
> I was talking about "rasterization quality", do you mean
> the aesthetics of the glyph topology/structure?
>
> However, I am pretty sure you don't need to worry about
> "=E7=81=B1" because it is an extremely rarely used character and
> was only used in ancient literatures. As a matter of fact,
> in the over 20,000 Han char. included in the fonts I mentioned,
> the top 3,000~4,000 covers 99.6% of the use in modern Chinese [1].
>
Is it possible to have a font with only these characters plus if
necessary some computer-specific characters? I don't expect users to
write poems in grub and so such reduced font would be well-suited for
applications when size matters (e.g. embedding grub2 into flash rom)
Another question: are glyphs imported into unifont from ttf fonts are
vector-based?
And also I would like to thank you and Michal that you answered most of
the questions I had about Chinese support even without me asking them :)
> [1] http://www.jiyili.net/thread-27521-1-1.html   (based on a national
> survey in 1980s)
>
>> Thanks
>>
>> Michal
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>  =20
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig5D0B4A717D2B72ED61FE3630
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksSn+wACgkQNak7dOguQgnXagD/Z9mBjkXcFjMwkARHKYvlix/Z
OxQ27muVXR5/HklQwMUBAKBYSjdels/g+z0gRwilhY/aPAaSNKShDlL/zaDI5iGJ
=vKf3
-----END PGP SIGNATURE-----

--------------enig5D0B4A717D2B72ED61FE3630--


