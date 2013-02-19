Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U7jAJ-00089f-Sl
	for mharc-grub-devel@gnu.org; Tue, 19 Feb 2013 04:07:07 -0500
Received: from eggs.gnu.org ([208.118.235.92]:44030)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U7j9q-000876-47
	for grub-devel@gnu.org; Tue, 19 Feb 2013 04:06:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U7j9g-0000eY-Jc
	for grub-devel@gnu.org; Tue, 19 Feb 2013 04:06:38 -0500
Received: from mail-we0-x233.google.com ([2a00:1450:400c:c03::233]:61784)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U7j9g-0000eC-Dc
	for grub-devel@gnu.org; Tue, 19 Feb 2013 04:06:28 -0500
Received: by mail-we0-f179.google.com with SMTP id p43so3705185wea.24
	for <grub-devel@gnu.org>; Tue, 19 Feb 2013 01:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	bh=CdYPJZKCOaxU6dk9dB6lZBUbmrJ3Qocgln3LrgNYFlg=;
	b=hTlUb1742ZjrjBut4ovUGs/6M2xd1vy71z7TiFzhvdV9yu/XeVj5Kc7lNyOu0rlMuZ
	BS0y4P6jc5zIMPcfVO9xnbGoQTTWHCeR4k2Fa8SyW+aVDh9Ztht6+j6ZwAwlrVUZW2LV
	/jHBsjtugQ8hxLx+PJ4tZZ5HI19pK4ZvteTbXvcVV8phD/2VBrSFMEcpWyXwMGREFBSJ
	n7mHrLwdLDTeewgZc+hrbZ1rLbH0O/QOHVDd+bpTRmrWC4BE0D7pg9u3Fu8u4gkZAq10
	0bNurAvAtT5fVxjbGeGDC+/06TbkQA4yvQ18iP6roAX0akdAVM/yQsz4vb/CxcjVuj8J
	0xjw==
X-Received: by 10.181.11.164 with SMTP id ej4mr9396547wid.29.1361264787663;
	Tue, 19 Feb 2013 01:06:27 -0800 (PST)
Received: from debian.x201.phnet ([217.193.148.98])
	by mx.google.com with ESMTPS id eo1sm24285913wib.8.2013.02.19.01.06.23
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Tue, 19 Feb 2013 01:06:26 -0800 (PST)
Message-ID: <5123408C.1090005@gmail.com>
Date: Tue, 19 Feb 2013 10:06:20 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.12) Gecko/20130116 Icedove/10.0.12
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB and the risk of block list corruption in extX
References: <51138645.4050405@ts.fujitsu.com>
	<CAEaD8JPvEzCy=msDCzezzAn25Nc-n6cLfSTU2Jao1z2MS3UbmA@mail.gmail.com>
	<51153345.2020509@ts.fujitsu.com>
	<0088990F-66E5-4F51-A9C4-3BD8963A6DA0@colorremedies.com>
	<512261FE.2090604@ts.fujitsu.com>
	<E2C68865-294D-47A5-846A-0C7CBDFBA9E5@colorremedies.com>
	<CAA91j0XOtgcqiF2DHy9AT1tickwWLsqt2P3ayf8HSL7bxYJf8g@mail.gmail.com>
	<6F446F2C-5CEE-4516-8F03-5B6F16AEA251@colorremedies.com>
	<CAOx4COVKJFX0FzEVWdj1Da7OSwU7iJ_+KtzLfZpP1+ot1EpAnA@mail.gmail.com>
In-Reply-To: <CAOx4COVKJFX0FzEVWdj1Da7OSwU7iJ_+KtzLfZpP1+ot1EpAnA@mail.gmail.com>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig84B8A19AD10E6CFD05139744"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::233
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
X-List-Received-Date: Tue, 19 Feb 2013 09:06:45 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig84B8A19AD10E6CFD05139744
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 19.02.2013 09:43, Michael Chang wrote:

>  They could still booting to other distribution via
> togging the active flag and perform the rescue of data.

If they have the ability to toggle this flag, why don't they have the
ability to simply reinstall bootloader?


--------------enig84B8A19AD10E6CFD05139744
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlEjQIwACgkQNak7dOguQgnIwgD/XStxPCt1Fxr2ALN/AoM8TSfo
RQUf9yYmv3sfE5Di/DsBALxCknBusfIxaF9CBkmvQBUEN/egUdrJ5sbwYmX0KOS5
=tSv0
-----END PGP SIGNATURE-----

--------------enig84B8A19AD10E6CFD05139744--

