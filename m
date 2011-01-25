Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Phht4-00086B-V7
	for mharc-grub-devel@gnu.org; Tue, 25 Jan 2011 07:20:43 -0500
Received: from [140.186.70.92] (port=47949 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Phhsw-00080t-Ko
	for grub-devel@gnu.org; Tue, 25 Jan 2011 07:20:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Phhsu-0007aJ-Rg
	for grub-devel@gnu.org; Tue, 25 Jan 2011 07:20:34 -0500
Received: from mail-ww0-f41.google.com ([74.125.82.41]:51307)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Phhsu-0007aB-LC
	for grub-devel@gnu.org; Tue, 25 Jan 2011 07:20:32 -0500
Received: by wwi18 with SMTP id 18so3999212wwi.0
	for <grub-devel@gnu.org>; Tue, 25 Jan 2011 04:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=FA5kWdA/NIR17s/wkMVRVSZx1Z70U+odToaMQvNIwh0=;
	b=n3PokJoblR0wJaNUdJygMgJifwLUZdP2BVGOCAsDZD6snknINxJkfzqmQDK5SfBPt5
	e+H1Uu2ofBihQ4xXGPpCMO9T8ET6anj/Bg9OwUbmXwu8T+7i9fUlk0ccmI+Opg3l3/4C
	GW7cghKSRqajrSzxDLnD3ogtUhemh6tXCxkg0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=OnHq0WOvSHvuGxGizdbnQfshjY3UD/rYbIPMzgwY5LnJOCd1/4LOwTLOIcqxC2CQB3
	fbvQbr+9JBmAnmwUl60YjYjbxBAW0JB6dhp1t0YujuH/eSkS4DgUVATwqdvGrjGEP+Wm
	4wZ5O9AI2YhuLs3gucBRhOv09I/RzL2kGwoWo=
Received: by 10.227.127.132 with SMTP id g4mr5807954wbs.36.1295958031848;
	Tue, 25 Jan 2011 04:20:31 -0800 (PST)
Received: from debian.x201.phnet (hpx-public-dock-196-dhcp.ethz.ch
	[82.130.83.196])
	by mx.google.com with ESMTPS id b19sm3304169wbd.7.2011.01.25.04.20.29
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 25 Jan 2011 04:20:30 -0800 (PST)
Message-ID: <4D3EC007.3060500@gmail.com>
Date: Tue, 25 Jan 2011 13:20:23 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTimVNo5GNY8m6b6cAFtSAt0HVithfy2tPOWQB+2P@mail.gmail.com>	<4D3DB112.2000008@gmail.com>	<AANLkTim=PT0CxvxjLXqa6BJa+SQcUp3_kFGnweBvrtiW@mail.gmail.com>	<4D3DC48F.20906@gmail.com>	<AANLkTim9Gv9pE27oqp0XExU9wG09Z=waJ3UqvEmLrwE+@mail.gmail.com>	<AANLkTinbYuH4UapeAH0LsoxS12oaEL125DGb+zB4E1Fr@mail.gmail.com>
	<AANLkTi=Zpiqom5sB+1ZeoKT5Vt3xpAPdbtBv9aCCE0Ca@mail.gmail.com>
In-Reply-To: <AANLkTi=Zpiqom5sB+1ZeoKT5Vt3xpAPdbtBv9aCCE0Ca@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig09FD4124EF24D5AF4BA07025"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB_THEME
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
X-List-Received-Date: Tue, 25 Jan 2011 12:20:41 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig09FD4124EF24D5AF4BA07025
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/25/2011 01:10 PM, Alberich de megres wrote:
> Using gfxterm, is now booting with a 800x600 resolution.
>
> But i still could not change menu layout using a theme file:
> http://www.gnu.org/software/grub/manual/html_node/Theme-file-format.htm=
l
>
> I put GRUB_THEME=3D/path/to/theme.txt on etc/default/grub file, did
> grub-mkconfig but nothing happens, not even  a single line is added to
> grub.cfg file referencing the theme.txt file.
>
>  =20
Usually means that you have 2 GRUBs in your system: in /usr and
/usr/local and the one you launch is in /usr/local which uses
/usr/local/etc/default/grub
> Also i tried manually add set theme=3D/path/to/theme.txt and set
> menuviewer=3Dgfxmenu + insmod gfxmenu, but it didn't worked.
>
>  =20
menuviewer variable isn't used anymore. Be sure to use path the way how
GRUB sees it. Also check that all theme components are present. If even
a single file is missing, the theme won't be loaded.
> I'm using grub 1.99 rc1 (and also the bzr version).
>
> any suggestion?
> thanks!!!
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig09FD4124EF24D5AF4BA07025
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0+wAcACgkQNak7dOguQgkfQAEAwuOwl+hLGw3QoWf5LjNQOuMB
sFe7JP3ozgKbsOZ+RKUA/ihrMeq40G2NkQsUCquKeEj3C0sD4w3WHQgCRPExPHgx
=R4VN
-----END PGP SIGNATURE-----

--------------enig09FD4124EF24D5AF4BA07025--

