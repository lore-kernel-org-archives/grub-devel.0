Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJBF9-0003H8-6M
	for mharc-grub-devel@gnu.org; Wed, 26 Oct 2011 17:42:39 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52653)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RJBF6-0003Gg-0I
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:42:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RJBF4-0002Iw-Of
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:42:35 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:50085)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1RJBF4-0002Ir-Cx
	for grub-devel@gnu.org; Wed, 26 Oct 2011 17:42:34 -0400
Received: by faat2 with SMTP id t2so2615359faa.0
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 14:42:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=FGWXCxAQfomGqmsuEYNy4HD407Jkn/DwnShFU7ChKkA=;
	b=PloZgrrJrWgrPDp/qK+GaxoQpnx9l3hw6laKguhcWA1IVV8nPmMLPCxXzaHziE4qGJ
	ce14OgGjjPxmawUhdkH+fyf2vZom/skR+stG2QP3/BxINiT23ERF6hQmvA2FN47kEWvc
	vly9Mvi1AOBBPhCjfrWpLWpFDO2N1FyoOkPyg=
Received: by 10.223.61.138 with SMTP id t10mr46884637fah.20.1319665353331;
	Wed, 26 Oct 2011 14:42:33 -0700 (PDT)
Received: from debian.x201.phnet (gprs23.swisscom-mobile.ch. [193.247.250.23])
	by mx.google.com with ESMTPS id
	y17sm6473629faa.22.2011.10.26.14.42.31
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 26 Oct 2011 14:42:32 -0700 (PDT)
Message-ID: <4EA87EC3.7080701@gmail.com>
Date: Wed, 26 Oct 2011 23:42:27 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.23) Gecko/20111005 Iceowl/1.0b2 Icedove/3.1.15
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Add prefix option to grub-mkconfig
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>	<loom.20111013T232741-512@post.gmane.org>	<CAMPnHXxjWP1kes0W9_1CO8LcBxyABnH1pLwSyV51oossP6WV+A@mail.gmail.com>	<alpine.GSO.2.00.1110261347260.445683@oretfbsg>	<CAMPnHXyks35BPNSbBMjE8Y=bknGOO04mE1i=iLJPRtM2JsUs4A@mail.gmail.com>	<4EA875C0.3010803@gmail.com>	<alpine.GSO.2.00.1110261407060.445683@oretfbsg>	<4EA87832.3000909@gmail.com>
	<alpine.GSO.2.00.1110261417450.445683@oretfbsg>
In-Reply-To: <alpine.GSO.2.00.1110261417450.445683@oretfbsg>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig82DFC2959B348523517A4023"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Wed, 26 Oct 2011 21:42:37 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig82DFC2959B348523517A4023
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.10.2011 23:22, Seth Goldberg wrote:
>
>>>   That's kinda the way I feel about boot-directory ;).  One cannot
>>> protect users from themselves for everything ;).
>>>
>> Then you'll probably agree to rediscuss this issue after all
>> platform-specific files are moved into their subdirectories. Should ta=
ke
>> care of the most of issue nicely.
>
>  I think that addresses my personal issue, but maybe not for others
> that want to put it in directory X not X/$platform.  Would you be
> amenable to an additional override flag?  Like
> --force-prefix=3D/real/path/to/modules_and_stuff?
>
prefix will be "X". Just on runtime it will add platform to it when
loading modules and .lst (but not locale, themes and grub.cfg)
>  --S
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig82DFC2959B348523517A4023
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk6ofsMACgkQNak7dOguQgnVoAEAw4ldAYVQUMQCRIqaS/ClfU5i
rdqSR54enuYHPdtCdzAA/2EfQLtMZbxwhThGjzNtuHTL9OFpFpYsTOxtwOQSbynb
=lSlF
-----END PGP SIGNATURE-----

--------------enig82DFC2959B348523517A4023--

