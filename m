Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NQJVI-0000jS-TA
	for mharc-grub-devel@gnu.org; Thu, 31 Dec 2009 06:47:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NQJVG-0000ft-Es
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:47:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NQJVE-0000dx-VJ
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:47:41 -0500
Received: from [199.232.76.173] (port=58874 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NQJVE-0000do-O2
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:47:40 -0500
Received: from fg-out-1718.google.com ([72.14.220.153]:10595)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NQJVE-00057K-68
	for grub-devel@gnu.org; Thu, 31 Dec 2009 06:47:40 -0500
Received: by fg-out-1718.google.com with SMTP id 16so777353fgg.12
	for <grub-devel@gnu.org>; Thu, 31 Dec 2009 03:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=KW/d7OVDoEpc6MqDRfOv9fvdimQEJXrZ+EYRsqjsM9k=;
	b=yDaDSWZ7RKUypmkMwoPu35TzxeMkwt2HHjD0PvGdLlWwrhlWSjlQ1mDMfLNHp75BKf
	42Q5VBNI6RnqqLPO/IyYlOEE10a4w2Qn9vAQEQGwkRPGp5lZHAQiaXtss+VGVwaL127+
	WKP4WAzv9ZRvOR/p1A9M+bpmFr0NGiZ2pewBc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=UNv6oeVqDvMIAvBsZ6JYMZbNDysPSFIcbGjODYHSBU502n4ZohYLxIZcR5CW+grN+C
	qFOr7faK+InYT7xRG0B+E6JsFIHAj25F9waMRQlVcZF9kZ0/lnsmpdFsEtcp/sRBtgHm
	fRl+gTR4+twPmHbONTTU3JsztAOtJUc0Z/pOg=
Received: by 10.87.42.37 with SMTP id u37mr7003043fgj.68.1262260057866;
	Thu, 31 Dec 2009 03:47:37 -0800 (PST)
Received: from debian.bg45.phnet (198-65.0-85.cust.bluewin.ch [85.0.65.198])
	by mx.google.com with ESMTPS id d8sm33467980fga.28.2009.12.31.03.47.35
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 31 Dec 2009 03:47:36 -0800 (PST)
Message-ID: <4B3C8F4E.9000209@gmail.com>
Date: Thu, 31 Dec 2009 12:47:26 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B157A71.5060402@gmail.com>	<4B1582CD.2020906@gmail.com>	<4B159518.8060709@gmail.com>	<4B15A877.1080604@gmail.com>	<4B171489.4050009@gmail.com>	<4B17A304.5000204@gmail.com>	<ea1996ba0912282027t6e7aef96q8d4d00ebd58b9417@mail.gmail.com>	<4B398DD5.3070804@gmail.com>	<ea1996ba0912282127l17bc365di41958c22750d250@mail.gmail.com>	<4B3B9BD4.3090800@gmail.com>	<ea1996ba0912301535o358544bbq81f8982fe6a2a6f8@mail.gmail.com>
	<4B3BE74F.1090403@gmail.com>
In-Reply-To: <4B3BE74F.1090403@gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigCE9404AE18B781BF7766401D"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.info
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
X-List-Received-Date: Thu, 31 Dec 2009 11:47:43 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigCE9404AE18B781BF7766401D
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bruce Dubbs wrote:
> Bruce O. Benson wrote:
>
>> If the brz repo guys want to use another manual, then perhaps the
>> wiki page
>> could be moved to "QuickStart" or something fitting.
>
> Ideally, the wiki 'Manual' page and the info document would track each
> other.  I don't know how copyright issues would be handled though.
No need. Wiki can contain information inappropriate for mainstream
manual. And the need for online manual is addressed by generation of
html from texinfo source
>
>   -- Bruce Dubbs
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



--------------enigCE9404AE18B781BF7766401D
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAks8j1YACgkQNak7dOguQgm8HwD9H+OlqYwHpR3MmiOMiWwIaXsi
FgiNZK6HWX+H8zxvoY0A/RUp7gTzK00VPXvC/dum0bRAgutSjM7fVmYYxijvCMEh
=4XAH
-----END PGP SIGNATURE-----

--------------enigCE9404AE18B781BF7766401D--


