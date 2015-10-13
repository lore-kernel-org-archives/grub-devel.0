Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zm8dG-0008PP-4A
	for mharc-grub-devel@gnu.org; Tue, 13 Oct 2015 19:05:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49628)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zm8cG-0007xb-R9
	for grub-devel@gnu.org; Tue, 13 Oct 2015 19:04:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zm8cF-0004Nj-UJ
	for grub-devel@gnu.org; Tue, 13 Oct 2015 19:04:20 -0400
Received: from mail-wi0-x22f.google.com ([2a00:1450:400c:c05::22f]:34272)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zm8cF-0004NX-O4
	for grub-devel@gnu.org; Tue, 13 Oct 2015 19:04:19 -0400
Received: by wicgb1 with SMTP id gb1so108066350wic.1
	for <grub-devel@gnu.org>; Tue, 13 Oct 2015 16:04:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type;
	bh=23/zhSG7Vl/VO//xxc3ZA+AVam5MnyVtrDSznLCP2sw=;
	b=H0Lwi5txBk0mne8OT5s3wrdLtoxRKPmwPDECr1pnkKqtys9wvZFFXK4E0/GAjA8HBs
	I6AL+XBD9sLpoFPe68GRGoriOMQ7M0vPahGE5BziVVaHqa0eTha9x5rn4HE/0/GoeP5j
	2jF1lJiXNbDvJFgFOFqIjUT67sBXot9AkzwzwqW66iTGSM7RSU1IsZw+NdHuxusHXB92
	Y4C0gEpX/44LuVIfG+G4bvOfN4qYToivKPZZnl51MlIOw2tW+NkT4cbYC8OkbZSncKjF
	OUc3vnytS+bjSGVfNut1LOQ4Vev4H1RuHA/dHQbWqx+BqlwZ/toHtWxrCfuaRXfatBK6
	j3rg==
X-Received: by 10.194.223.72 with SMTP id qs8mr33027843wjc.145.1444777459143; 
	Tue, 13 Oct 2015 16:04:19 -0700 (PDT)
Received: from ?IPv6:2a02:1205:34c8:dc00:863a:4bff:fe50:abc4?
	([2a02:1205:34c8:dc00:863a:4bff:fe50:abc4])
	by smtp.gmail.com with ESMTPSA id
	f17sm2791806wjn.38.2015.10.13.16.04.18 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 13 Oct 2015 16:04:18 -0700 (PDT)
Subject: Re: Keyboard not working with QEMU and coreboot and GRUB payload
To: grub-devel@gnu.org
References: <1439847705.3248.24.camel@users.sourceforge.net>
	<CAA91j0Uns0UO3u3NAeepCtAQ+fuadvfzGWqBo2UOz+AsEpybqw@mail.gmail.com>
From: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>
Message-ID: <561D8DF1.2020002@gmail.com>
Date: Wed, 14 Oct 2015 01:04:17 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Icedove/38.2.0
MIME-Version: 1.0
In-Reply-To: <CAA91j0Uns0UO3u3NAeepCtAQ+fuadvfzGWqBo2UOz+AsEpybqw@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="GEK0GQ0u35g3AF340qi2CeaM036TLKkSO"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22f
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
X-List-Received-Date: Tue, 13 Oct 2015 23:04:22 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--GEK0GQ0u35g3AF340qi2CeaM036TLKkSO
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 18.08.2015 14:11, Andrei Borzenkov wrote:
> On Tue, Aug 18, 2015 at 12:41 AM, Paul Menzel
> <paulepanter@users.sourceforge.net> wrote:
>> Dear GRUB folks,
>>
>>
>> just a note that using QEMU with coreboot and GRUB payload, I am unabl=
e
>> to enter anything.
>>
>> Using libpayload based payloads, the keyboard works, so I think it=E2=80=
=99s
>> GRUB related.
>>
>=20
> Does it work with any earlier GRUB version?
>=20
Checked with latest GRUB HEAD and couple days old coreboot HEAD. It works=
=2E
QEMU:
QEMU emulator version 2.4.0 (Debian 1:2.4+dfsg-4), Copyright (c)
2003-2008 Fabrice Bellard

Please retest and provide qemu details if it still fails
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



--GEK0GQ0u35g3AF340qi2CeaM036TLKkSO
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iF4EAREKAAYFAlYdjfEACgkQmBXlbbo5nOubFQD/fLMf1ht0Ds/yUUY99Na4o/4S
F5HhjINLIPp85MfhO9MA/Rw6rOi7LPJ2/FG85tC1o6WtalL6Aj43yhtTxD9CHwP2
=EK+G
-----END PGP SIGNATURE-----

--GEK0GQ0u35g3AF340qi2CeaM036TLKkSO--

