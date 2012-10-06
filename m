Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TKSFZ-0006vw-2U
	for mharc-grub-devel@gnu.org; Sat, 06 Oct 2012 07:08:53 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38040)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TKSFW-0006tn-Ex
	for grub-devel@gnu.org; Sat, 06 Oct 2012 07:08:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TKSFV-0002Sr-CL
	for grub-devel@gnu.org; Sat, 06 Oct 2012 07:08:50 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:47119)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1TKSFV-0002Sl-5s
	for grub-devel@gnu.org; Sat, 06 Oct 2012 07:08:49 -0400
Received: by mail-wi0-f177.google.com with SMTP id hj13so1440025wib.12
	for <grub-devel@gnu.org>; Sat, 06 Oct 2012 04:08:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=bNx2qO/1R5k8Lq6lvasEgJtwtQnuha5hxvE/bhEZ+kk=;
	b=hJSW9sYRTIoJG/Sj6KlIRaP/yxwvz+LjNpunz9UHJMveoXFBzj+Q84xrCqTWuxymBH
	RfUjdFLcrvS4iB8oL/jH5/gGHfWqcT5EZsUQyUe0/pWNMGe/vgB/7jV4UmOMcY5MUuhv
	VolHuxCBLtRWKROmFcHomNrk7tIO4VUE+gB2OyWA4PLb5cS+b7Or+dJlV7mVSASVH8nG
	iBxWSd7mFVTsBfhAV7bFSOyLlbjoFOu5GxfQ6Oja+LoDBy2slNPGO9zBBeU6QqdxwjpH
	g+G94EcqBb05oIkCgy9tftwnCa9yoMm/+Jgvp5jqo4nUSg4lq9desfyRFwEe+gkv+9wt
	jYQw==
Received: by 10.216.243.74 with SMTP id j52mr6339851wer.108.1349521727816;
	Sat, 06 Oct 2012 04:08:47 -0700 (PDT)
Received: from debian.x201.phnet (5-233.197-178.cust.bluewin.ch.
	[178.197.233.5])
	by mx.google.com with ESMTPS id w8sm7581878wif.4.2012.10.06.04.08.46
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 06 Oct 2012 04:08:47 -0700 (PDT)
Message-ID: <50701136.2070404@gmail.com>
Date: Sat, 06 Oct 2012 13:08:38 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.7) Gecko/20120922 Icedove/10.0.7
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Conditional themes?
References: <op.wlnqxkckw201t7@cnd0370px4.ent.rt.verigy.net>
	<COL002-W7506F3BC30A6461D17D0BEFD8B0@phx.gbl>
In-Reply-To: <COL002-W7506F3BC30A6461D17D0BEFD8B0@phx.gbl>
X-Enigmail-Version: 1.4.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3F952F3B0791EA7C9C2D52C5"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Sat, 06 Oct 2012 11:08:51 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3F952F3B0791EA7C9C2D52C5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.10.2012 04:22, Gerard Butler wrote:

> You can make your theme dynamic by using percentages in your theme.txt
> (so then when you change the values in grub.cfg to a different
> resolution the theme file will work just fine). However when grub
> stretches certain images it can make the appearance a bit unsightly.
> Over the past year of working with grub themes (I've made 18 in total) =
I
> found a couple methods to over come this. You could make a theme for
> every resolution, which I don't recommend because it is a lot more work=
=2E
> The other way is to stick to using elements that won't look bad after
> being stretched such as solid colored elements, or simple gradients.
>=20

Do you mean supporting different aspect ratios or something
else?`Stretching shouldn't happen if aspect ratio stays the same.
--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko


--------------enig3F952F3B0791EA7C9C2D52C5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAlBwET0ACgkQNak7dOguQgn2wQD/VN7aiYu3cUHKs5jBW1jDmIcY
LbaSvLkmcoxLuo5QrBQA/2Y7bRJ+4EmEpbSq4K9cCAuC6WezGh4jgT0g4KR2NGGi
=RCw8
-----END PGP SIGNATURE-----

--------------enig3F952F3B0791EA7C9C2D52C5--

