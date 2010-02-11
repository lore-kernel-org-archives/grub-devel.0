Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NfOZu-0007Tt-EN
	for mharc-grub-devel@gnu.org; Wed, 10 Feb 2010 21:14:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NfOZs-0007Sq-9d
	for grub-devel@gnu.org; Wed, 10 Feb 2010 21:14:48 -0500
Received: from [199.232.76.173] (port=59174 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NfOZr-0007SQ-SB
	for grub-devel@gnu.org; Wed, 10 Feb 2010 21:14:47 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <phcoder@gmail.com>) id 1NfOZr-0003Fm-5N
	for grub-devel@gnu.org; Wed, 10 Feb 2010 21:14:47 -0500
Received: from mail-bw0-f219.google.com ([209.85.218.219]:42569)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NfOZp-0003F8-TW
	for grub-devel@gnu.org; Wed, 10 Feb 2010 21:14:46 -0500
Received: by bwz19 with SMTP id 19so655525bwz.8
	for <grub-devel@gnu.org>; Wed, 10 Feb 2010 18:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=0LvbzM5sAUFh1bYu3lTXihghgyyvjudtgZg5DxFS8Pw=;
	b=O77JVzXRkpM8j4qjEl3Lk9fFtFWwywzh3Kl/QvnvRd/zn3qAPGRF8pSnN5Qj8vKuLF
	O/hPacUusClWn4fuRMLlGBvVg3SIwCKmQP5PJsQbg0TZLiGo8acCDglu0rOmJ3yprySo
	CRAgfp49hpMbc4c+6RFlMo9PaG/wHIwYf4bR0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=c2U+2iwWAobVXre3SD2vaYONHfFd8/8fFMrTRa8ZfaTI290jJd5sgoJgsJqk/JLYe9
	igtIkpXYZfLg0So4kopEaxynkBJrnCV+y3LLDG3XlbN5vMLhCIIfRAuIeYJ+EExErxs7
	A+19/RdrVCoPbFrMEgyWMddORv/ACm7rSBu2c=
Received: by 10.204.16.194 with SMTP id p2mr764194bka.32.1265854481184;
	Wed, 10 Feb 2010 18:14:41 -0800 (PST)
Received: from debian.bg45.phnet (gprs27.swisscom-mobile.ch [193.247.250.27])
	by mx.google.com with ESMTPS id 16sm835272bwz.11.2010.02.10.18.14.35
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 10 Feb 2010 18:14:37 -0800 (PST)
Message-ID: <4B736801.2090108@gmail.com>
Date: Thu, 11 Feb 2010 03:14:25 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20100201213214.GA25719@pina.cat>	<20100202004351.GE14665@turki.gavron.org>	<20100202223640.GC1764@pina.cat>
	<20100203034228.GD18536@turki.gavron.org>
In-Reply-To: <20100203034228.GD18536@turki.gavron.org>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig44349DB39BB9ABBC052D1C50"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Simplified Chinese screenshots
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
X-List-Received-Date: Thu, 11 Feb 2010 02:14:48 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig44349DB39BB9ABBC052D1C50
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Chris Jones wrote:
> I wish I could.. elegant scripts like Bengali, Tamil, would be such a
> nice addition to the usual 7-bit ascii sreenshots.=20
>
>  =20
I already have bidi and most script-independent diacritics (engine which
automatically places them in right place). I'll implement Hebrew and
Arabic, perhaps Syriac and Thaana if it won't be a lot of overhead over
Hebrew and Arabic but I'm not familiar with Indic scripts other than the
general guidelines (replacing vowel, standalone vowel, virama).
Other problem is hat for now bidi and nice diacritics are limited to gfxm=
enu


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig44349DB39BB9ABBC052D1C50
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAktzaAgACgkQNak7dOguQglVbQD/SMcTRlBQPV7JVV9m8nkqnp9X
wcfP2MklB7Yce+eDBwYA/AvMT+BOTTOxZWIC/kyp4rmdE6qDq70ZRx7eb5bvJKdO
=BWSs
-----END PGP SIGNATURE-----

--------------enig44349DB39BB9ABBC052D1C50--


