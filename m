Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QBxGl-0007KK-Ga
	for mharc-grub-devel@gnu.org; Mon, 18 Apr 2011 18:50:11 -0400
Received: from eggs.gnu.org ([140.186.70.92]:51597)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBxGe-0007Js-LR
	for grub-devel@gnu.org; Mon, 18 Apr 2011 18:50:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBxGd-0007Bs-HY
	for grub-devel@gnu.org; Mon, 18 Apr 2011 18:50:04 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:58840)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1QBxGd-0007Bi-CH
	for grub-devel@gnu.org; Mon, 18 Apr 2011 18:50:03 -0400
Received: by wwb39 with SMTP id 39so5305215wwb.30
	for <grub-devel@gnu.org>; Mon, 18 Apr 2011 15:50:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=5B5YviHNCnP6K84ShylTw621f2LCV54dS2MY4waMVyM=;
	b=DP842HblS6cfj7DV394lSIJ3+oD2Ol7NviuteSbV8g491w/tJtPQZFDFrTkqYUaSXL
	TqD3QQo6EFsu56aMyZGvh8opKB0y6WzY0zvz784ZPTH6BAbe6AV6WTHFRL5s6274jhtR
	KExaMO+79TprsTa+jNQWP0mRoT8wVHaMJXeMM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=e2CeZoU61zIY+Z+kKr77ma/zo3CTFbgGhkgA1hvQA8VkhXfErZGHWXzbIOmx1hNgxg
	NWAywfCvvBPP7uMlDGmIsP7SSaAQ0wzpagVjYc3Qnd2OL8RhimwKCX8jeZGnO7ENZ1Ra
	NWqxF74AWAeyCsAAd9uPgdxQW/3ga3NUSrRRk=
Received: by 10.216.232.4 with SMTP id m4mr3212246weq.87.1303167002179;
	Mon, 18 Apr 2011 15:50:02 -0700 (PDT)
Received: from debian.x201.phnet (gprs13.swisscom-mobile.ch [193.247.250.13])
	by mx.google.com with ESMTPS id
	f30sm2815619wef.31.2011.04.18.15.49.59
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 18 Apr 2011 15:50:00 -0700 (PDT)
Message-ID: <4DACC014.2060602@gmail.com>
Date: Tue, 19 Apr 2011 00:49:56 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Bugs in GfxMenu
References: <AANLkTik2ggAQF0RFkD=K1BdAODuGe2qwt3b+WZ-s23qq@mail.gmail.com>	<4D32DCD4.40300@gmail.com>
	<AANLkTinJvCKbDV_3XmncYLMm-NGEEbvEqrNGDBik2pVh@mail.gmail.com>
In-Reply-To: <AANLkTinJvCKbDV_3XmncYLMm-NGEEbvEqrNGDBik2pVh@mail.gmail.com>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig399D67CC6320F3BA6AED0FA0"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Apr 2011 22:50:10 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig399D67CC6320F3BA6AED0FA0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 07.02.2011 22:23, Matt Sturgeon wrote:
>
> What about "../icons"? Isn't there a "global" icons directory at
> "grub/themes/icons"?
>>
$icondir is. You can set it to whatever value you want.
>>> * The selected pixmap is beeing drawn at a larger scale than the Boot=
 Menu.
> see underlap--illistration.png
>
Fixed.
>>> * The boxes with pixmaps (Selected, Boot Menu and Terminal) should
>>> draw all content within the '_c.png' pixmap, as this is the center or=

>>> "content" area or the pixmap - this is mainly noticed in the terminal=
,
>>> as the contend is printed OVER the north ('_n.png') pixmap.
> see _c--illistration.png
We already do (viewports). Trouble was with adjusting contents to the
viewport.
Terminal is handled separately for performance reasons. I couldn't
recreate any problenm with it overflowing the target area.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig399D67CC6320F3BA6AED0FA0
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2swBQACgkQNak7dOguQgnn1wD/cCVp1n5hzOqR9yCtDqWQXhPn
ViPvTpqCNzjGZ6aXzM0A/jHNXEWdnNCc2Bon/NF0GlcL9cOHv5qXJ+wAp+NrNQBM
=PywL
-----END PGP SIGNATURE-----

--------------enig399D67CC6320F3BA6AED0FA0--

