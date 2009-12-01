Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NFaz1-0004c7-15
	for mharc-grub-devel@gnu.org; Tue, 01 Dec 2009 17:14:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NFayz-0004bP-Co
	for grub-devel@gnu.org; Tue, 01 Dec 2009 17:14:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NFayu-0004Yh-Mg
	for grub-devel@gnu.org; Tue, 01 Dec 2009 17:14:04 -0500
Received: from [199.232.76.173] (port=60883 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NFayu-0004Yb-EA
	for grub-devel@gnu.org; Tue, 01 Dec 2009 17:14:00 -0500
Received: from mail-ew0-f224.google.com ([209.85.219.224]:49119)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NFayu-0007Sb-5T
	for grub-devel@gnu.org; Tue, 01 Dec 2009 17:14:00 -0500
Received: by ewy24 with SMTP id 24so5919798ewy.26
	for <grub-devel@gnu.org>; Tue, 01 Dec 2009 14:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=qQ8K4r1LP6quaHQwI+1o+WW3SUJEL5m/b729mQq/99M=;
	b=ZgfGzfRWE+qXhYPPuRvI/vs/LoA5fOxkV33+YyYV+7H4rdOVmTS83ztWe3RMzKNoV6
	794U8BoDpN4WR0HXbgS6q22US+hfmsw6b1I0gxkY6fi4HzUt+zkgQZHvwRTSnkvX6AQi
	skWq97+zsvhPgPCZphNfH/colgQdlnNdDz1eY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=s5sKq3I5q5kOhEBQfHllt2gfrwTx4xo/pB20MLuPWfgOv0NYyolI4wrnJOMGjRhQVE
	ixwUee+mxBe4iN3rwR416RYaTge8k10n/r/+log426hdyvJEhelQGP0d+304eLwAnHez
	n2jc8WJlhF6aX6lM5I6XxzSQxeSmFt1+XY9hc=
Received: by 10.213.44.134 with SMTP id a6mr4198894ebf.70.1259705638189;
	Tue, 01 Dec 2009 14:13:58 -0800 (PST)
Received: from debian.bg45.phnet (gprs01.swisscom-mobile.ch [193.247.250.1])
	by mx.google.com with ESMTPS id 14sm342081ewy.15.2009.12.01.14.13.56
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 01 Dec 2009 14:13:56 -0800 (PST)
Message-ID: <4B159518.8060709@gmail.com>
Date: Tue, 01 Dec 2009 23:13:44 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B157A71.5060402@gmail.com> <4B157B51.2060402@gmail.com>
	<4B1582CD.2020906@gmail.com>
In-Reply-To: <4B1582CD.2020906@gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig925C2079C8AE98E10FFC1FDF"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Customization of GRUB2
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
X-List-Received-Date: Tue, 01 Dec 2009 22:14:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig925C2079C8AE98E10FFC1FDF
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Bruce Dubbs wrote:
> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>> Bruce Dubbs wrote:
>>> I am trying to provide documentation about GRUB2 (1.97.1)
>>> customization for the Linux From Scratch book.  I am having quite a
>>> bit of trouble finding anything describing how to set up a splash
>>> screen directly in grub.cfg.
>
>> Could you help us with documenting grub better? Patches against texinf=
o
>> manual are welcome
>
> I may be able to do that, however, I need to learn it myself.
> I don't really mind reading code either, but a general idea about
> where the drawing of the menu entries is located would be helpful.
>
> I quick check shows that GRUB2 has 287 .c files, but I suspect that
> most of the menu customization is handled in the term/ directory.
>
> Are there and specifications, design documents, examples, or other
> places that I can look at to better understand GRUB2 menu customization=
?
>
And of course you can ask question especially when writing texinfo
documentation for us. And also be sure not to use external articles
except ones written by grub authors without priorly saying so and
obtaining ok from maintainer

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig925C2079C8AE98E10FFC1FDF
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksVlSAACgkQNak7dOguQgnUlgEAmefexk9PfjphOw/X3bbl8IPk
N3fqF37+mvHzh+bRg/4A/3fR+3ruYuhwHZIczqdby4MTE2Lf5pBJxd3zNZoCXjTT
=DyA+
-----END PGP SIGNATURE-----

--------------enig925C2079C8AE98E10FFC1FDF--


