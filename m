Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q6201-0006uU-TM
	for mharc-grub-devel@gnu.org; Sat, 02 Apr 2011 10:40:25 -0400
Received: from [140.186.70.92] (port=38087 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q61zy-0006uB-KX
	for grub-devel@gnu.org; Sat, 02 Apr 2011 10:40:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q61zx-000850-Jk
	for grub-devel@gnu.org; Sat, 02 Apr 2011 10:40:22 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:60116)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q61zx-00084v-DN
	for grub-devel@gnu.org; Sat, 02 Apr 2011 10:40:21 -0400
Received: by wyf19 with SMTP id 19so4315155wyf.0
	for <grub-devel@gnu.org>; Sat, 02 Apr 2011 07:40:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=Lyrl0ZeWNXLuoDx7V1lXjG318gdmrkty/KQVUc5jdv0=;
	b=ImiUSNfZcrDZo1kQAtf50/ii/liFqCVqLSLFLOeP2Xum2WKUvWnUGYLcdjJdP6xPvg
	EnBpw3caeX499YescvIYyzoqwLhBAwbS55ZtYwlSgAyRljJqNcF32Lfx0WWITcbvdi5M
	jld1VzWnb2dt6uQ+2Fr/L7hqS846bS94CxFi0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=Os78fztehaAB1a3tJ6nmYpVqR/skxIYscyQw2Xss2Sgu1Q3tbI17stACOElTuS40Jt
	Hsi3AfBNXnMN1rr8u1iJG32/M8TXP4OL0WphD+rPQOxrS9kusN4w+9MmsNqMe5hqs5NH
	hNjB+lU8ZUoXNmMAL5OaeinNozNJm23V86/ys=
Received: by 10.217.2.73 with SMTP id o51mr2152482wes.66.1301755220341;
	Sat, 02 Apr 2011 07:40:20 -0700 (PDT)
Received: from debian.x201.phnet (243.86.202.62.cust.bluewin.ch
	[62.202.86.243])
	by mx.google.com with ESMTPS id o23sm1857229wbc.44.2011.04.02.07.40.17
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 02 Apr 2011 07:40:18 -0700 (PDT)
Message-ID: <4D973549.3000900@gmail.com>
Date: Sat, 02 Apr 2011 16:40:09 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20110303 Iceowl/1.0b1 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <Pine.LNX.4.64.1101282233550.2966@boston.corp.fedex.com>
In-Reply-To: <Pine.LNX.4.64.1101282233550.2966@boston.corp.fedex.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigEA160B8925F4D6056625B21B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Cc: Jeff Chua <jeff.chua.linux@gmail.com>
Subject: Re: grub2 vga problem with [revno: 3054]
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
X-List-Received-Date: Sat, 02 Apr 2011 14:40:23 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigEA160B8925F4D6056625B21B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 28.01.2011 15:35, Jeff Chua wrote:
>
> It seems after revno: 3504 is applied, booting linux with
> terminal_output gfxterm and background_image caused the screen to
> hang. Reverting the patch solves the problem.
>
Colin Watson found a possible explanation and comitted the fix. Could
you retest? (with gfxpayloadforcelfb=3Dy)

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigEA160B8925F4D6056625B21B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2XNVAACgkQNak7dOguQgkn9QD/aPGASdyrPWQY2DSLahrOA37O
ygXsRJbfkTRdVkg94fUBAI+bGRxU1hjGevdxdj0qm0XlM7lyveih5iRKBeyoL+/+
=VCzQ
-----END PGP SIGNATURE-----

--------------enigEA160B8925F4D6056625B21B--

