Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qlk4w-0000XW-HL
	for mharc-grub-devel@gnu.org; Tue, 26 Jul 2011 12:01:54 -0400
Received: from eggs.gnu.org ([140.186.70.92]:43173)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qlk4o-0000WE-LH
	for grub-devel@gnu.org; Tue, 26 Jul 2011 12:01:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qlk4i-0006RR-Cq
	for grub-devel@gnu.org; Tue, 26 Jul 2011 12:01:46 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:64494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Qlk4i-0006RL-74
	for grub-devel@gnu.org; Tue, 26 Jul 2011 12:01:40 -0400
Received: by ewy9 with SMTP id 9so688243ewy.0
	for <grub-devel@gnu.org>; Tue, 26 Jul 2011 09:01:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=rZ9eUlExQhe4v/abALzdoqPjo7lUXV89MPNd5LxINd8=;
	b=nvDJf2rGhjJVRK4wmW4io12hc5z4cTHyQFRVIaimbux1Ps7Vhc8FCeyUGPNfc0oaNP
	Nhb0G99000mQzZqhP1Hcc0aCwcbzCy0+lTnwhFvqCOeRQ5O8GlgOE41yPl/vrY+ce6+n
	pv+Ff8WgYO71ekMPHjjpWZAyLa8rOv1/I5XKY=
Received: by 10.213.105.76 with SMTP id s12mr2434015ebo.126.1311696097526;
	Tue, 26 Jul 2011 09:01:37 -0700 (PDT)
Received: from debian.x201.phnet (cpe1-6-172.cable.triera.net [213.161.6.172])
	by mx.google.com with ESMTPS id c10sm457070eeb.67.2011.07.26.09.01.34
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 26 Jul 2011 09:01:35 -0700 (PDT)
Message-ID: <4E2EE4D4.9060808@gmail.com>
Date: Tue, 26 Jul 2011 18:01:24 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.18) Gecko/20110626 Iceowl/1.0b2 Icedove/3.1.11
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Loongson 2E boot failure
References: <20110726131229.GA30427@riva.dynamic.greenend.org.uk>	<20110726152502.GA3028@riva.dynamic.greenend.org.uk>
	<87ei1davj3.fsf@snail.Pool>
In-Reply-To: <87ei1davj3.fsf@snail.Pool>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC8204E46673A1DA0630A4C9C"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.41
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
X-List-Received-Date: Tue, 26 Jul 2011 16:01:52 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC8204E46673A1DA0630A4C9C
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 26.07.2011 17:53, David Kuehling wrote:
>>>>>> "Colin" =3D=3D Colin Watson <cjwatson@ubuntu.com> writes:
>> On Tue, Jul 26, 2011 at 02:12:30PM +0100, Colin Watson wrote:
> [..]
>> Given the lack of output, we've been narrowing down the problem by
>> inserting infinite loops at strategic points and testing whether we
>> get back to a PMON prompt or not.  So far it looks as though the
>> failure is somewhere in grub_font_init.
> I'm not too knowledgeable about grub, but have been messing around with=

> font configuration myself yesterday.  Just an idea: AFAICS
> 'grub-mkconfig' (i.e. 'update-grub') will set grub.cfg to load fonts
> From /usr/{local/,}/share, not /boot, which failed in my case, and may
> be causing trouble for you.  What happens if you put your fonts to /boo=
t
> and update grub.cfg accordingly?
>
> I.e. add to (/usr/local)/etc/default/grub the line
>
> GRUB_FONT=3D/boot/grub/fonts/euro.pf2
>
> and run update-grub,=20
The failure seemingly is at initing the subsystem, way before loading
any fonts.
> David
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigC8204E46673A1DA0630A4C9C
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk4u5NsACgkQNak7dOguQgmvWwEAr5LJsPuv19CGGgZiXR05+5Ma
Vq85+4V78SjtFMhHkQcA+gOmcuhJiFdYovCTi2tC/ZRjOIxZOWAE+K4JWUuILy9e
=BS3+
-----END PGP SIGNATURE-----

--------------enigC8204E46673A1DA0630A4C9C--

