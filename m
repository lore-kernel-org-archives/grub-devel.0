Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMxj0-0005JK-L8
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2012 04:37:22 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43638)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMxir-0005Il-MZ
	for grub-devel@gnu.org; Wed, 25 Apr 2012 04:37:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMxim-0005O3-CO
	for grub-devel@gnu.org; Wed, 25 Apr 2012 04:37:13 -0400
Received: from mail-we0-f169.google.com ([74.125.82.169]:52999)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMxim-0005Nb-3c
	for grub-devel@gnu.org; Wed, 25 Apr 2012 04:37:08 -0400
Received: by werj55 with SMTP id j55so1268941wer.0
	for <grub-devel@gnu.org>; Wed, 25 Apr 2012 01:37:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=aMb7sO5s5FlZLSKpjpcr5gW4voRCbCSjDRs3tcv+2e8=;
	b=vm8ngaMplM9tXUqwpMDCkhS3asxngqR6wUuH3UEAEh08ZkSoqyv05XFTMX4+iXeBdL
	ngXOYVgxr6kuYwxTfk+gK/A0AYi0+zRmpIxM8pM7tqHMWgSmBxvfTMESFqFea8Qfohzo
	IJXdQtxReqKfUVut3xo0pA87O9TN177xFbPPSon0WwrgPIZB0mu+az4/YwGb8ceX0ffV
	If18QWl/SzhxAG3Fp6l51On2sE9z67acx4+wk9+OXseyoL7rZbkwzhU348KbyzFXSvMF
	88yFgE566Bf0NIjXpSlUuaxazmqJMwiYlturCTz2DFaxeeybvpwIiboEH3/MkmCg8oBJ
	idpA==
Received: by 10.180.105.194 with SMTP id go2mr4344890wib.22.1335343025923;
	Wed, 25 Apr 2012 01:37:05 -0700 (PDT)
Received: from debian.x201.phnet (57-233.197-178.cust.bluewin.ch.
	[178.197.233.57])
	by mx.google.com with ESMTPS id gd4sm56398190wib.6.2012.04.25.01.37.04
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 25 Apr 2012 01:37:05 -0700 (PDT)
Message-ID: <4F97B7AB.90400@gmail.com>
Date: Wed, 25 Apr 2012 10:36:59 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [PATCH,HURD] Fix grub-probe with userland partition support
References: <20120424091915.GD4453@type.bordeaux.inria.fr>
	<4F967895.3010203@gmail.com>
	<20120424124220.GS4453@type.bordeaux.inria.fr>
	<4F96A85D.3040303@gmail.com>
	<20120424171358.GT4433@type.famille.thibault.fr>
	<4F9709A9.6090707@gmail.com>
	<20120424222110.GD29782@type.famille.thibault.fr>
	<4F9729BE.1060105@gmail.com>
	<20120424235202.GX29782@type.famille.thibault.fr>
	<4F973E02.9020700@gmail.com>
	<20120425002736.GB29782@type.famille.thibault.fr>
In-Reply-To: <20120425002736.GB29782@type.famille.thibault.fr>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig9B3156C5B55093CD213C2E4F"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Wed, 25 Apr 2012 08:37:22 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig9B3156C5B55093CD213C2E4F
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 25.04.2012 02:27, Samuel Thibault wrote:
> Vladimir '=CF=86-coder/phcoder' Serbinenko, le Wed 25 Apr 2012 01:57:54=
 +0200, a =C3=A9crit :
>> On 25.04.2012 01:52, Samuel Thibault wrote:
>>> +    grub_util_error (_("Could not open path `%s'"), path);
>> This one should be unified with other similar messages.
> Err, in the file I can see various ways: "Unable to", "cannot", "failed=

> to", "couldn't", "can't".  Which one should be used.
Where? For open we always use:
msgid "cannot open `%s': %s"

>
>> It would also have advantage of giving strerror.
> Oops, indeed.
>
> Samuel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig9B3156C5B55093CD213C2E4F
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+Xt6sACgkQNak7dOguQgkvVAD+PFLukjY88pnV+xWmFxKUtalz
ATt9XdkCHSIA/+r3x0gA/28A5WMQuwH493g+4kbWq0wHuUzN511+QuDCbskXfuLv
=40Hj
-----END PGP SIGNATURE-----

--------------enig9B3156C5B55093CD213C2E4F--

