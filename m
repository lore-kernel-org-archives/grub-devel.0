Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZjZ2-0003vU-E4
	for mharc-grub-devel@gnu.org; Fri, 03 Feb 2017 14:30:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36495)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1cZjZ0-0003vO-EU
	for grub-devel@gnu.org; Fri, 03 Feb 2017 14:30:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@eworm.de>) id 1cZjYx-0003Ye-8h
	for grub-devel@gnu.org; Fri, 03 Feb 2017 14:30:30 -0500
Received: from mx.mylinuxtime.de ([148.251.109.235]:34712)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <list@eworm.de>) id 1cZjYw-0003YP-Vj
	for grub-devel@gnu.org; Fri, 03 Feb 2017 14:30:27 -0500
Received: from leda (unknown [IPv6:2001:470:1f0b:a5b:6257:18ff:fe7f:1598])
	(using TLSv1.2 with cipher DHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx.mylinuxtime.de (Postfix) with ESMTPSA id 66D1A262B8;
	Fri,  3 Feb 2017 20:30:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 mx.mylinuxtime.de 66D1A262B8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eworm.de; s=mail;
	t=1486150224; bh=n22ArAZ8dMbchXeDBtMWFX58iNlZvt7Ss4NOcwEUnxg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FlpvYghpodEHmdL0c28VmgzC2RprgjXrJkOvauDf/jZ7O4IzkoY0TI8i8+yW2iGrf
	P2j2keHhHIJQGa2kCSdiwPfuPRY/qYExg7lRwyM+RF4sVSekOeIfAZ875k/N5ArBnV
	y17qFyzb4H7FPvIgKWJ/MbtgV8QZo46hll7tyKcs=
Date: Fri, 3 Feb 2017 20:30:18 +0100
From: Christian Hesse <list@eworm.de>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: truncated checksums.h
Message-ID: <20170203203018.5a52932d@leda>
In-Reply-To: <CAEaD8JNLDgs4o_z6qrUpLCzDmq6RhaE68V4aFO_xBJ4hr5HX7Q@mail.gmail.com>
References: <20170203171337.1672a7c3@leda>
	<CAEaD8JNLDgs4o_z6qrUpLCzDmq6RhaE68V4aFO_xBJ4hr5HX7Q@mail.gmail.com>
X-Mailer: Claws Mail 3.14.1 (GTK+ 2.24.31; x86_64-unknown-linux-gnu)
X-Face: %O:rCSk<c"<MpJ:yn<>HSKf7^4uF|FD$9$I0}g$nbnS1{DYPvs#:,~e`).mzj\$P9]V!WCveE/XdbL,L!{)6v%x4<jA|JaB-SKm74~Wa1m;
	|\QFlOg>\Bt!b#{;
	dS&h"7l=ow'^({02!2%XOugod|u*mYBVm-OS:VpZ"ZrRA4[Q&zye,^j;
	ftj!Hxx\1@; LM)Pz)|B%1#sfF; s; ,N?*K*^)
Face: iVBORw0KGgoAAAANSUhEUgAAADAAAAAwBAMAAAClLOS0AAAAGFBMVEUZFRFENy6KVTKEd23CiGHeqofJvrX4+vdHgItOAAAACXBIWXMAAA3XAAAN1wFCKJt4AAACUklEQVQ4y2VUTZeqMAxNxXG2Io5uGd64L35unbF9ax0b3OLxgFs4PcLff0lBHeb1QIq5uelNCEJNq/TIFGyeC+iugH0WJr+B1MvzWASpuP4CYHOB0VfoDdddwA7OIFQIEHjXDiCtV5e9QX0WMu8AG0mB7g7WP4GqeqVdsi4vv/5kFBvaF/zD7zDquL4DxbrDGDyAsgNYOsJOYzth4Q9ZF6iLV+6TLAT1pi2kuvgAtZxSjoG8cL+8vIn251uoe1OOEWwbIPU04gHsmMsoxyyhYsD2FdIigF1yxaVbBuSOCAlCoX324I7wNMhrO1bhOLsRoA6DC6wQ5eQiSG5BiWQfM4gN+uItQTRDMaJUhVbGyKWCuaaUGSVFVKpl4PdoDn3yY8J+YxQxyhlHfoYOyPgyDcO+cSQK6Bvabjcy2nwRo3pxgA8jslnCuYw23ESOzHAPYwo4ITNQMaOO+RGPEGhSlPEZBh2jmBEjQ5cKbxmr0ruAe/WCriUxW76I8T3h7vqY5VR5wXLdERodg2rHEzdxxk5KpXTL4FwnarvndKM5/MWDY5CuBBdQ+3/0ivsUJHicuHd+Xh3jOdBL+FjSGq4SPCwco+orpWlERRTNo7BHCvbNXFVSIQMp+P5QsIL9upmr8kMTUOfxEHoanwzKRcNAe76WbjBwex/RkdHu48xT5YqP70DaMOhBcTHmAVDxLaBdle93oJy1QKFUh2GXT4am+YH/GGel1CeI98GdMXsytjCKIq/9cMrlgxFCROv+3/BU1fijNpcVD6DxE8VfLBaxUGr1D5usgDYdjwiPAAAAAElFTkSuQmCC
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	boundary="Sig_/ILmmIM7Z8zDIqVkobf_i9ie";
	protocol="application/pgp-signature"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 148.251.109.235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 03 Feb 2017 19:30:31 -0000

--Sig_/ILmmIM7Z8zDIqVkobf_i9ie
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> on Fri, 2017/02/03 16:2=
1:
> You're right. Looks like it got truncated. I'm going to repush when I get
> to the hotel

Thanks!
--=20
main(a){char*c=3D/*    Schoene Gruesse                         */"B?IJj;MEH"
"CX:;",b;for(a/*    Best regards             my address:    */=3D0;b=3Dc[a+=
+];)
putchar(b-1/(/*    Chris            cc -ox -xc - && ./x    */b/42*2-3)*42);}

--Sig_/ILmmIM7Z8zDIqVkobf_i9ie
Content-Type: application/pgp-signature
Content-Description: OpenPGP digital signature

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXHmveYAHrRp+prOviUUh18yA9HYFAliU2koACgkQiUUh18yA
9HZmvggAktBhTo3tarEJSuvYlbFy01hVPiBdHgBtjAN+c5fOSgHrwTLii2zXBXuX
UYVNH4LPKsS85XxhwlEeJpE8CWgVdzU3WTTwiQ1Loo9n6gfExd7tDzjNlFluO323
eLTAj2PVqdt46C+tm8ESYNVlRgbirk9UEz7mGJe6n9PG1myEe6j4rIof1mq2Oquk
wPdksX4OX/VoINgEd8M5b9NPspnBTK26c1i5m/WKIyCu46pxB6GY13v9bzQOWQxJ
Dlq0Aymv4+pug81c35ttalfRpezfZc5m+5nMI+i8jl73F0P92Q/ZKdjxh1tYAzXX
U0ETkkm+QvzGVxxijwyvsvCnWcJ1dQ==
=wVV3
-----END PGP SIGNATURE-----

--Sig_/ILmmIM7Z8zDIqVkobf_i9ie--

