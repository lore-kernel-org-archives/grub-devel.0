Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q7SLY-0005l3-LQ
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2011 09:00:33 -0400
Received: from [140.186.70.92] (port=40249 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q7SLS-0005kH-0C
	for grub-devel@gnu.org; Wed, 06 Apr 2011 09:00:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1Q7SLQ-0005zM-Rm
	for grub-devel@gnu.org; Wed, 06 Apr 2011 09:00:25 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:50518)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1Q7SLQ-0005yn-KY
	for grub-devel@gnu.org; Wed, 06 Apr 2011 09:00:24 -0400
Received: by ewy9 with SMTP id 9so443469ewy.0
	for <grub-devel@gnu.org>; Wed, 06 Apr 2011 06:00:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:subject:from:to:in-reply-to:references
	:content-type:date:message-id:mime-version:x-mailer;
	bh=0txfjQc2FLc/6u++B6x879ejLfzMWjfKDyu3Or0BU8Q=;
	b=dotsIRV0P62rGidzDOoVktUGXgFpyc3SHHKqVt/1OOok9lTEdFbRlxACfVIK3ZGvrI
	ZPzNe7xdVNERzm3J+GcSXB/Sx06LJB8C5j9tJ66KVOqJLxyjBO80+hr5Gvr3hefDaRxO
	Zeh7SdItVXmF1F3aQoBcHilI0V7/l+mfUXIHU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=Agupub8i6G0/JKeOyX5IziImoq3R7A6X8U4Tl9iomMlBP/7EFLgLFREV852d3l6Rs7
	VoWqJIzonRzQdnkSkcRguEaDEpC+vzR7xf+XJQwN2I5J8cdTUkiN4ogo+Lq5eWLYa4zv
	4iTnxaHDuyAcD5Vz98eOjML0lAnuA2/MDpA60=
Received: by 10.14.134.13 with SMTP id r13mr327185eei.224.1302094822878;
	Wed, 06 Apr 2011 06:00:22 -0700 (PDT)
Received: from [138.246.45.93] (0013021f490d.dfn.mwn.de [138.246.45.93])
	by mx.google.com with ESMTPS id q53sm356528eeh.11.2011.04.06.06.00.21
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 06 Apr 2011 06:00:21 -0700 (PDT)
From: Alexander Kurtz <kurtz.alex@googlemail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4D9C619B.1030001@gmail.com>
References: <4D9C619B.1030001@gmail.com>
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-cfztdM3++9CgQzFNcypM"
Date: Wed, 06 Apr 2011 15:00:20 +0200
Message-ID: <1302094820.6903.9.camel@alexander>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.41
Subject: Re: Beginner's talk on GRUB devellopment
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
X-List-Received-Date: Wed, 06 Apr 2011 13:00:27 -0000


--=-cfztdM3++9CgQzFNcypM
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Am Mittwoch, den 06.04.2011, 18:20 +0530 schrieb shibasish:
> I am a newbee in LINUX and currently using UBUNTU10.10.I am very much=20
> interested in contributing to GRUB.Presently i had an idea of making the=
=20
> boot-option screen to be graphical like it is in SUSE and side-by-side=
=20
> developing a Welcome-Screen in that, like the way we have in cell=20
> phones.As i am beginner i don't have enough understanding of how to do=
=20
> it and also the linux internals.I have a good knowledge of C and=20
> JAVA.Helping hands are needed for the same.

Check the available documentation and the chapter about themes in the
offical manual:

http://www.gnu.org/software/grub/grub-documentation.en.html
http://www.gnu.org/software/grub/manual/html_node/Theme-file-format.html#Th=
eme-file-format

Best regards

Alexander Kurtz

--=-cfztdM3++9CgQzFNcypM
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iQIbBAABAgAGBQJNnGPkAAoJECmUnEL6df6RfN0P+JyMxzMu1XwNPZVzcgLp4jQS
TAnT/hiJyG+yr9IDfzRKNoLBKMq/oC6zBwkkX13mSf8NlPTuv40UAjIJaMl93RRE
Kkphdj9ehKX4BRkvvsOVZM5cFYj9pVhJ0Z6NqIk6v0M7NBhMVwmlUVBRh5BOetIJ
+3MY7yg1dXT8epb8Eog1ggrQu79wg0VZBKwr+QuN44Zofjlf35EQfhY24XQvaN7X
3sbKsvNAyMnOJvXT5zSvbTAC23/Pzzd5/cFKNMGIPesNiOBB2GdV9FvodleH3oHF
b7DDvr9Sg5m7+85TAvd4S+2Ys0UbvQCsdX6glbKdlEYKJDKh/+vXsKJ31JRSp8Aj
YvfidV3UwL3J61ZEOE/279tOngxwyk3juGBtu4+5pX8QYIuZjvfC8U9EIGbZ0vBq
4adpX3l9fLVEBGlcJE/Ek+xo624uRxv0jpgSdojxs+sk9mIMXGEASYZam+VK5bZn
Z2OdiRwXNSKiXsrsd9h3I1kWYsx3I7TB5pYbTL+JpEv1tOmCmKsVBH3K0OUa1R3D
mDRs2I1Bc31JH+AZUAt3jkWw8uuQryLOrTF3S4flrx8tey878o37/uGHJKSoy2UV
z66jGsk/IHob/ThD6Yr6cWqaBy+CuA2CouMOcDXrTgXaN7YdQpqatsjDe1dkqY+Q
xEOrxNd+eaMmSYBw0lA=
=YfbC
-----END PGP SIGNATURE-----

--=-cfztdM3++9CgQzFNcypM--


