Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W4ZBh-0006B7-05
	for mharc-grub-devel@gnu.org; Sat, 18 Jan 2014 11:56:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49627)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4ZBX-00069s-9f
	for grub-devel@gnu.org; Sat, 18 Jan 2014 11:55:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4ZBO-0004Da-Le
	for grub-devel@gnu.org; Sat, 18 Jan 2014 11:55:51 -0500
Received: from mail-ea0-x235.google.com ([2a00:1450:4013:c01::235]:62968)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1W4ZBO-0004DI-Ds
	for grub-devel@gnu.org; Sat, 18 Jan 2014 11:55:42 -0500
Received: by mail-ea0-f181.google.com with SMTP id m10so2319888eaj.12
	for <grub-devel@gnu.org>; Sat, 18 Jan 2014 08:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=3PyPwU5ZfFXarbwtn4FbuMoaAP1nUvaxh+1eceD4BSw=;
	b=lMrRKY9CD+nalaREyYgtRf/VqAcreAwYAaPkCimOl9JG7sLl9aCP1fPOzr+5PdEMGf
	SGRkt8eJ3CvgeOL3ivCeBTusraUEZZbTGiItc5+qS+NhhHDQzzAaPJy+UcgQC5Q+BCO0
	heAJH3UutqwOH6ON5uSVTFqEYIGABgD+X2uKP4x+6j2I9U0PCmuFibYZOTMfkMsCvBeY
	6V3toJanY1YGVdiu0AFNbrWXo7JMIH7Ne98avaZmr886dUQmaasvah8n9IPjkleUjsUk
	MzYRjiC7FZCypogR3Vx04r22nCeSzLcTbTRn7exEfCjcnGAv2Y0ETsW4tYDJzlQ22unh
	c1hQ==
X-Received: by 10.14.215.68 with SMTP id d44mr855357eep.90.1390064141066;
	Sat, 18 Jan 2014 08:55:41 -0800 (PST)
Received: from [192.168.1.16] (85-188.196-178.cust.bluewin.ch.
	[178.196.188.85])
	by mx.google.com with ESMTPSA id z46sm36633596een.1.2014.01.18.08.55.39
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 18 Jan 2014 08:55:40 -0800 (PST)
Message-ID: <52DAB20A.106@gmail.com>
Date: Sat, 18 Jan 2014 17:55:38 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:24.0) Gecko/20100101 Icedove/24.2.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] use MODULE_FILES for genemuinit* instead of MOD_FILES
References: <1390062422-18563-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1390062422-18563-1-git-send-email-arvidjaar@gmail.com>
X-Enigmail-Version: 1.6
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="bw0rP3R1N1uxp2n6iNSqQSjM1SDL1s0Rf"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::235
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
X-List-Received-Date: Sat, 18 Jan 2014 16:55:59 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--bw0rP3R1N1uxp2n6iNSqQSjM1SDL1s0Rf
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 18.01.2014 17:27, Andrey Borzenkov wrote:
>  While on it, pass detected
> nm arguments instead of hardcoding them.
please make this part a separate patch. This would indicate that you
support non-portable nm output which in this branch isn't the case. Why
do you need it in the first place?


--bw0rP3R1N1uxp2n6iNSqQSjM1SDL1s0Rf
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlLasgsACgkQmBXlbbo5nOtICQD/bQkZZEoG6DiJ84MRNEmc/8du
1bndcjCDJ7BSHU7RXwYBAJCdh9gMxjee3xUdCYNtZl2ThSP7rf1NjdiJfyPZ51D6
=4QFE
-----END PGP SIGNATURE-----

--bw0rP3R1N1uxp2n6iNSqQSjM1SDL1s0Rf--

