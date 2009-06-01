Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBEJu-0005LI-6J
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 16:41:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBEJt-0005L5-62
	for grub-devel@gnu.org; Mon, 01 Jun 2009 16:41:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBEJo-0005IC-Le
	for grub-devel@gnu.org; Mon, 01 Jun 2009 16:41:20 -0400
Received: from [199.232.76.173] (port=53264 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBEJo-0005I9-Jl
	for grub-devel@gnu.org; Mon, 01 Jun 2009 16:41:16 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:61779)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1MBEJo-0001Pr-6a
	for grub-devel@gnu.org; Mon, 01 Jun 2009 16:41:16 -0400
Received: by ewy6 with SMTP id 6so10199000ewy.42
	for <grub-devel@gnu.org>; Mon, 01 Jun 2009 13:41:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=47l1sgtmWy52CJpNRJJF7tgYxJUPLGBj51BJrYLWUJA=;
	b=WKlcDt+OJ2Ddkw9xb/rc5gZwZWmsNPowiWrSeKoMb5jCX27fzAiG/NMk/kTbhQ6DVb
	inVGtWueJ7i09HW4IRMCDlW2dFOfEXcl4fT4yg4PdGGzMKizP+cmWFogJmIVE1abGn27
	KIHZ3DS6kEolRI1qyqSuSPC1BwhAoN90WWeCo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=vN3daPeHzOKASEe/Op3hu6GMYkByM4SmPg6E/QDdGDrf1tAMEBZQxPMDuF3nlxnER1
	ZRviyVaDPNo2sHClmlFhLIE1IaP/wR4KEX+1xU40RF51P50eRCNaJs+7MUYkWZkEhA/f
	3itu1iYQTFXI1i1wKLl5z4BPLV6+L7hZAAgyk=
Received: by 10.210.39.8 with SMTP id m8mr4522043ebm.50.1243888874496;
	Mon, 01 Jun 2009 13:41:14 -0700 (PDT)
Received: from ?192.168.1.100? (89.141.11.145.dyn.user.ono.com [89.141.11.145])
	by mx.google.com with ESMTPS id 10sm317031eyz.11.2009.06.01.13.41.11
	(version=SSLv3 cipher=RC4-MD5); Mon, 01 Jun 2009 13:41:12 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0906010253s11fd3a00jdd5d5623db71615f@mail.gmail.com>
References: <49E3E0FB.1070907@verizon.net>
	<d7ead6de0905140801k6e2b1715yd7c3b6a3cfa93217@mail.gmail.com>
	<1242325022.6056.7.camel@mj>
	<d7ead6de0905300828i4d7bdff7m132d6213a0c89eca@mail.gmail.com>
	<1243764078.22342.10.camel@accesodirecto.casa>
	<d7ead6de0905310436r5fbfb55duabdf1751bbeb5b1a@mail.gmail.com>
	<1243774114.8044.2.camel@accesodirecto.casa>
	<d7ead6de0905310900k4c59b0ddq102cc4d2fccfa5d2@mail.gmail.com>
	<4A22DC18.7000709@t-online.de>
	<1243800832.8044.80.camel@accesodirecto.casa>
	<d7ead6de0906010253s11fd3a00jdd5d5623db71615f@mail.gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-or9A/WMclEBop7OrmlIz"
Date: Mon, 01 Jun 2009 22:41:12 +0200
Message-Id: <1243888872.27231.2.camel@accesodirecto.casa>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 01 Jun 2009 20:41:21 -0000


--=-or9A/WMclEBop7OrmlIz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

El lun, 01-06-2009 a las 11:53 +0200, Vladimir 'phcoder' Serbinenko
escribi=C3=B3:
> > Hmm... from those docs, and accepting that we ignore TSRs, we need to
> > save %ah and %dl at handler entry, then check the saved %ah at exit,
> > like the old handler from GRUB Legacy did - by the way, when writing th=
e
> > new handler, I asked what that code did and noone was able to tell me =
=C2=AC=C2=AC
> I've the check before calling original handler. Let's hope it makes
> code more readable.
Personally, I don't think the readability gain is so big to offset the
code size increase, but this is just a single opinion. I think the other
part of the patch should be committed right now, though.

--=20
-- Lazy, Oblivious, Recurrent Disaster -- Habbit

--=-or9A/WMclEBop7OrmlIz
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: Esto es una parte de mensaje firmado digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iQIcBAABAgAGBQJKJDzhAAoJEKSl+Fbdeo72arMP/1l8clsKKFKk+3Y+V8NFrlNe
Vu2LwRxEVg2mj25udAOE+ZivlTD81TyAAupXwCk3kKVB7UWtFJO/RqP4i6uOLlIP
CNR9EYVrHfdT3VxsKhCcAKPBtE5+zKUFK+x2cJYTaMq2x3OtZS6j86SxcZdF1YCU
gtUTNuCbM1/+naZcE2TfomEALVVtOKW8+kDX1FHQsmhxllRqcesCBWjZoVSBjfeh
TzQinV521FBkLhXQ4/L8o2vrhQOlGyt/t0Mh70WnaQBT/EuF/geYY/7qXSFEPtgh
WlpbCae09Y5bLYBrApm6X2cyAEPUNkbWT+dvBEi7WCLFKK6+aAX0Onykx5kfNnq/
i73n233DH5QgDUoKkOBnWg+IVC0K7+SR7M9qiHKJNgLOAa472vyWWa5rTlvdIRuP
AgikzxOnPycz+gQP3CbA4Q12B5XTebCJ2ZuA49e5f9wm6UIK0ifmUqTgrq1PkOuH
j2Jn6DZlMV4dmpN6ANf3CDSE1jA8yrbwU/H8ow6G3kqHG1qcPlyXHGa60BYCYTvZ
LT+0sDFse53tIFtyrhTQqufzEMM5iF58XNzzgApTjr29NI53xjsxfjqss6lGC507
MoNXfbx6RYFeQ1egWLQXnQmhkBATtEQWYej5BBtf3YKK83jSD44MrzWMEwZn6KDr
qNIBNDqD9sXhGs7N9WL8
=g3Zn
-----END PGP SIGNATURE-----

--=-or9A/WMclEBop7OrmlIz--



