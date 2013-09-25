Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VOmPu-0001t7-UY
	for mharc-grub-devel@gnu.org; Wed, 25 Sep 2013 06:33:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42245)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOmPk-0001iJ-Tt
	for grub-devel@gnu.org; Wed, 25 Sep 2013 06:33:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOmPc-0004Ra-5g
	for grub-devel@gnu.org; Wed, 25 Sep 2013 06:33:48 -0400
Received: from mail-ee0-x22c.google.com ([2a00:1450:4013:c00::22c]:43307)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOmPb-0004RO-VK
	for grub-devel@gnu.org; Wed, 25 Sep 2013 06:33:40 -0400
Received: by mail-ee0-f44.google.com with SMTP id b47so3092497eek.17
	for <grub-devel@gnu.org>; Wed, 25 Sep 2013 03:33:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=ajBy5E2KgPKsN3my3cRCESipfxct9cYHoED7lTUo8rk=;
	b=XLqhJCYHvIlw6ubphY2nIJcYDJTymbufWF8TkYeoe+T68dSZB7MV3kTZx2OKNV/Tzz
	b0lyR7agBggoTjVkvZSXZ8us7vto+nc1RudwIyl8xnhTYvxLXWoJU+wRUYC0iqnOMfN9
	Q6aAHILTMUKJsR64Ojda6L71d7rsQMRHgH/9/vARByqnPOFxV1JTaUNhOHOx3c5qGJle
	HJxZvHX/s1omt/zvJVHQBjOOHhyrP5lxnCiWXcgdGBbay/eVP+Bts2idPEzfgG7tS2c3
	U210NgAL1dHqXY3x3kG50QonGNlDsvqtquQprE9Cs+AFmJ1KV3fur15da1wHmAQEtfJk
	SxvA==
X-Received: by 10.14.218.197 with SMTP id k45mr54513453eep.32.1380105218404;
	Wed, 25 Sep 2013 03:33:38 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id f49sm63944531eec.7.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 25 Sep 2013 03:33:37 -0700 (PDT)
Message-ID: <5242BC00.6060806@gmail.com>
Date: Wed, 25 Sep 2013 12:33:36 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTskuAURc6M7JkBdi9DMyvqZyXGz_B5VpSq-_Fh3WJR4PJEw@mail.gmail.com>
	<20130925120609.75a64bae@opensuse.site>
In-Reply-To: <20130925120609.75a64bae@opensuse.site>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2NELEIKUSIRGKQITNJWCT"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::22c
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
X-List-Received-Date: Wed, 25 Sep 2013 10:33:57 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2NELEIKUSIRGKQITNJWCT
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.09.2013 10:06, Andrey Borzenkov wrote:
>> Andrey has written, entry should be:
>> > (hd0,gpt2)/root@/boot/kernel/kernel ?
> I'm not sure now. Could you try
>=20
> (hd0,gpt2)tank0/root@/boot/kernel/kernel
It's (hd0,gpt2)/root@/boot/kernel/kernel


------enig2NELEIKUSIRGKQITNJWCT
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJCvAAACgkQNak7dOguQgnWbAEAgoUVZPvr49yE90fkHHU7O0Yv
bfJK+nVY7UIHEnjL0pEBAJ0CVNxLCM+LZK/smDBypUVFDd30sZINCmISkj0pcvmV
=WDum
-----END PGP SIGNATURE-----

------enig2NELEIKUSIRGKQITNJWCT--

