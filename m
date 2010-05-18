Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OERfb-00013y-0Q
	for mharc-grub-devel@gnu.org; Tue, 18 May 2010 14:37:35 -0400
Received: from [140.186.70.92] (port=47317 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OERfW-00011B-O8
	for grub-devel@gnu.org; Tue, 18 May 2010 14:37:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OERfQ-0004Nv-AG
	for grub-devel@gnu.org; Tue, 18 May 2010 14:37:25 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:53366)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OERfQ-0004No-45
	for grub-devel@gnu.org; Tue, 18 May 2010 14:37:24 -0400
Received: by ewy8 with SMTP id 8so1811908ewy.8
	for <grub-devel@gnu.org>; Tue, 18 May 2010 11:37:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=pnEaKcDq+rzCgyoLi2SZ0hFiL/r3yVPWC0tFEU502H4=;
	b=n5bglizvbvkBxrsd73t1T4GyO050w7KqtJ1EEkdPbIK7/+PxzqUMcLsa1Hey5glCBd
	8YnndxxTJxzS6AwJV7KGHo81aVcELLjBzivEutVHPJa4LjIGFditrJ+uTblb6SQbnDu3
	STHcU8em/gBQ9aG+Qab31/Lb6jJC+TUPszUeY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=xGd1X08fy/9Y7yAu2u8wcndVfA4VEizDXd3wDTBRnPSzdNiXJ0aiEHnfTGeBTkfICO
	xMXwveshV2kDvCmcqpW46PRYC3vAE1oHGaHho+mF1c73CerZOVQxklrgGPFQdDNhCBIn
	GuydFbS8qTxzBPTqt6Pq+QQS+5Z0HaXRBBIa8=
Received: by 10.213.51.212 with SMTP id e20mr3318805ebg.85.1274207842651;
	Tue, 18 May 2010 11:37:22 -0700 (PDT)
Received: from debian.bg45.phnet (gprs31.swisscom-mobile.ch [193.247.250.31])
	by mx.google.com with ESMTPS id 14sm3269441ewy.2.2010.05.18.11.37.18
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 18 May 2010 11:37:21 -0700 (PDT)
Message-ID: <4BF2DE4F.7070209@gmail.com>
Date: Tue, 18 May 2010 20:37:03 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTikUe1KfFG2RPDESO4gyQksic6bpZGRL-b5SqjmJ@mail.gmail.com>
	<AANLkTinv0YLZWLLiv2uBS08qPpSTC4z_qhYY2fY-UFm7@mail.gmail.com>
In-Reply-To: <AANLkTinv0YLZWLLiv2uBS08qPpSTC4z_qhYY2fY-UFm7@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE2F5D9E534AB63E9F3191ED8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Are BSD partitions not supported?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 18 May 2010 18:37:32 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE2F5D9E534AB63E9F3191ED8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

C. P. Ghost wrote:
> On Sun, May 16, 2010 at 6:24 PM, C. P. Ghost <cpghost@cordula.ws> wrote=
:
>  =20
>> is support for BSD partitions (or maybe ufs2) broken in grub2 (1.98)?
>>    =20
>
> No replies so far? Could a developer *please* have a closer look
> at this?
>
>  =20
Your mail is quite long and looks like a tech support request. If it is
such it's not right mailing list. Use help-grub@gnu.org or IRC. If it's
a bug report please supply an image file which triggers bug.
BSD partitions are supported as long as part_msdos and part_bsd (not
necessary in release) are loaded.
> TIA,
> -cpghost.
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE2F5D9E534AB63E9F3191ED8
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvy3lwACgkQNak7dOguQgl97wEAjmO5aN94JWO6nOUJC4NrYz5f
4Fv5pE44Uv0TtWcTetwA/jDMPkfiYc9qrI2MXY+Nag/e2rYaGcxynrzppxC8SJiC
=VveY
-----END PGP SIGNATURE-----

--------------enigE2F5D9E534AB63E9F3191ED8--

