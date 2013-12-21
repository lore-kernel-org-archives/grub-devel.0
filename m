Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VuWOm-0000eL-3E
	for mharc-grub-devel@gnu.org; Sat, 21 Dec 2013 18:56:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56826)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VuWOg-0000e8-E5
	for grub-devel@gnu.org; Sat, 21 Dec 2013 18:55:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VuWOb-0003j3-M7
	for grub-devel@gnu.org; Sat, 21 Dec 2013 18:55:54 -0500
Received: from mail-ea0-x22e.google.com ([2a00:1450:4013:c01::22e]:50757)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VuWOb-0003iz-E4
	for grub-devel@gnu.org; Sat, 21 Dec 2013 18:55:49 -0500
Received: by mail-ea0-f174.google.com with SMTP id b10so1677600eae.5
	for <grub-devel@gnu.org>; Sat, 21 Dec 2013 15:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type;
	bh=FlS7Azjv0lZUEY107dmUFGs2Q26HkMAnaHHgmGJfnoU=;
	b=uG77MhlESBnieUpTg5uuXRtNPBWexHySHpeys1K68U/rdz58+js64ZHTWkmckb58D5
	GgJbujeRYC/yfolmBBAitsKmryLi9xGKVNhkI4QBVeiLTX9b2ZFeSASvjYYHAQOwGU9P
	SbWIdDFenxUxfW089E3sxs0isdvdDYoFHjwBkcAsnS8q3ndWwslM3GU3BGGKFMo/2n3S
	z8VZue+WxNh0eeSJdCtv+g/FExxO+CdqsC1QRXDGh1IXu6lSx9r/Vy9kyzVza1uOp9SS
	M2Dfdh4UN1KDQd5a7u1DNJfwGxywyJprL1tPwPnWMuAxgS7h1O5WL1jQDViaurwhTKbU
	O1hA==
X-Received: by 10.14.208.199 with SMTP id q47mr4835192eeo.77.1387670148213;
	Sat, 21 Dec 2013 15:55:48 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id 4sm31689594eed.14.2013.12.21.15.55.46
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 21 Dec 2013 15:55:47 -0800 (PST)
Message-ID: <52B62A82.1010500@gmail.com>
Date: Sun, 22 Dec 2013 00:55:46 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20131103 Icedove/17.0.10
MIME-Version: 1.0
To: Benno Schulenberg <bensberg@justemail.net>
Subject: Re: please attempt to minimize string changes
References: <mailman.145169.1387663970.10747.bug-grub@gnu.org>
	<1387665282.17387.62428913.56FD8AA4@webmail.messagingengine.com>
In-Reply-To: <1387665282.17387.62428913.56FD8AA4@webmail.messagingengine.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="Km0AqGLIvvIOIDwRUWrstGdboCGTqGiA1"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22e
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 21 Dec 2013 23:55:59 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--Km0AqGLIvvIOIDwRUWrstGdboCGTqGiA1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 21.12.2013 23:34, Benno Schulenberg wrote:
>=20
> Hi,
>=20
> On Sat, Dec 21, 2013, at 23:12, bug-grub-owner@gnu.org wrote:
>> You are not allowed to post to this mailing list, and your message has=

>> been automatically rejected.  If you think that your messages are
>> being rejected in error, contact the mailing list owner at
>> bug-grub-owner@gnu.org.
>=20
> Ehm, msgid bugs are supposed to be reported to this list,
> so please let the post pass.
>=20
Hello, currently bug-grub is subscriber-only list. I'll think of how to
change this. Probably it will be changed to moderated or the mail for
msgid bugs will be changed to another ML (the one I currently
redirecting you to).

> Subject:
> please attempt to minimize string changes
> From:
> Benno Schulenberg <bensberg@justemail.net>
> Date:
> Sat, 21 Dec 2013 23:12:38 +0100
> To:
> bug-grub@gnu.org
>=20
>=20
> Hello developers,
>=20
> While updating the Dutch translations of grub's messages, I notice that=

> some strings have changed in unnecessary ways.  The change that makes
> me write this mail is the one in util/grub-mkrescue.c, lines 215-217.
> Those three lines were gettextized separately, which was very well,
> because they are separate paragrahs.  Now they are a single string,
> which is not only unwieldy, and ungraspable in one view, but also every=

> translator has to concatenate her three previous separate translations
> into a single one.  Unneeded work.  Please gettextize those paragraphs
> again separately, so the translations need to be tweaked only slightly.=

>=20
grub-mkrescue was rewritten in C and current segmentation is imposed by
argp. I don't know if there is a way to put old strings there.
Perhaps someone more familiar with srgp could help?
> In general, when extending a text, please consider whether the addition=

> can be seen as an independent sentence.  If so, then please gettextize
> it separately.
>=20
> By the way, in grub-core/commands/terminal.c, couldn't
>   "[--append|--remove] [TERMINAL1] [TERMINAL2] ..."
> simply be:
>   "[--append|--remove] [TERMINAL...]"?
>=20
I find second less clear since it's more difficult to guess that the
"..." stands for ("[TERMINAL3]",...)

When proofreading Ukrainian and French translations we've found a number
of unclear msgids. I'll make beta2 tomorrow to reflect those changes.


--Km0AqGLIvvIOIDwRUWrstGdboCGTqGiA1
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.15 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlK2KoIACgkQmBXlbbo5nOsAXQEAopbH4/dkBguEjJ86sYz0yA6p
ZYmSeo8s+joBsmX4V/wBAK64RfSAaLOOFb83bAqxmmNtDyZLpV4fRG8ASSwvrElA
=F5kI
-----END PGP SIGNATURE-----

--Km0AqGLIvvIOIDwRUWrstGdboCGTqGiA1--

