Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBvFr-0008EQ-12
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 14:04:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBvFo-0008B1-TD
	for grub-devel@gnu.org; Sat, 21 Nov 2009 14:04:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBvFo-00089f-5j
	for grub-devel@gnu.org; Sat, 21 Nov 2009 14:04:16 -0500
Received: from [199.232.76.173] (port=59176 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBvFo-00089W-2J
	for grub-devel@gnu.org; Sat, 21 Nov 2009 14:04:16 -0500
Received: from fg-out-1718.google.com ([72.14.220.158]:19546)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1NBvFn-0001Pd-Ce
	for grub-devel@gnu.org; Sat, 21 Nov 2009 14:04:15 -0500
Received: by fg-out-1718.google.com with SMTP id e21so446964fga.12
	for <grub-devel@gnu.org>; Sat, 21 Nov 2009 11:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=1O42tUx6XrqATohyem36VDbnF5ARC1ce9wegwSotEVo=;
	b=btaWD6p5WofQEm7PDCdK7JoTcSKyeYa7AT8GF/rS/Ia0sfqjClrKWGrgL0w8juboix
	yTwIciaQtIqfAtCvpdyeua+1PivlOdaj6a6oEFJqD7unnfCAZ1LgFSP4pctMGPIzBI+X
	RykQUfVjBbA4dkvIsN8Y+tCFQeiZIkv2kC5yM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=r980PIheJNDekbDUC0Y1udNnrP6BRviF58CZHFmeqp2oWg08rCjT7/eJDNruJVTe1C
	aTqRyQO8bV6LgpvjpZMaxFAunOCpck2/mZjJcxGbhgM+4FXyJ7niFf/M2YfkQdkY++rO
	/eNDyFY1GUZ/udEMmKKY4EkMa1CiD6ZntnYBA=
Received: by 10.86.214.20 with SMTP id m20mr2374522fgg.4.1258830254660;
	Sat, 21 Nov 2009 11:04:14 -0800 (PST)
Received: from debian.bg45.phnet (247-248.2-85.cust.bluewin.ch [85.2.248.247])
	by mx.google.com with ESMTPS id e11sm6502513fga.4.2009.11.21.11.04.12
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 21 Nov 2009 11:04:13 -0800 (PST)
Message-ID: <4B0839A4.3040305@gmail.com>
Date: Sat, 21 Nov 2009 20:04:04 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B07158F.2020404@gmail.com> <20091121122641.GA17322@thorin>
In-Reply-To: <20091121122641.GA17322@thorin>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB54B1DA2A865CB45A7E31C25"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: gfxmenu available in experimental
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 21 Nov 2009 19:04:17 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB54B1DA2A865CB45A7E31C25
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Robert Millan wrote:
> On Fri, Nov 20, 2009 at 11:17:51PM +0100, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>  =20
>> Hello, all. After various delays with various cause I'm proud to
>> announce the availability of Colin's gfxmenu into experimental branch =
of
>> grub2.
>>    =20
>
> Very nice!  Thanks Vladimir for reviewing this; and Colin, thank you ve=
ry much
> for your contribution to GRUB.
>
>  =20
>> Example menu is available at
>> http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz . It's not yet=

>> decided whether central repository for themes will be created.
>>    =20
>
> There could be an official GRUB theme, which would go in our Bazaar rep=
ository,
>  =20
I don't see any special need for this. Perhaps only to promote GRUB. I
don't know if Bazaar is well suited for handling binary files though.
And as a GNU project we would need to check licenses of pictures, logos,
fonts and so on before we can include it. If such a check is a burden or
the result isn't clear I prefer not to have any theme at all. Actually I
prefer not to put any artwork in repository and if GNU is to distribute
a theme at all perhaps it could be just a tarball download from
alpha.gnu.org
> and maybe also a separate  Debian theme (Felix and I need to discuss ab=
out
> what we like best).  And I guess other distros will want to have their =
own
> branding.
>
>  =20
Distros are free to create their themes
> Other than that, it'd be good to have some central facility that could =
be
> used by theme authors.  I'm not sure what kind of resource would be goo=
d,
> but our Bazaar is NOT the right place.
>
>  =20
Agreed. I thought about something like http://www.gnome-look.org/.
Perhaps they would even agree to host GRUB themes too. This way we
offload the task but I don't know if GNU can recommend gnome-look.org.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigB54B1DA2A865CB45A7E31C25
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAksIOasACgkQNak7dOguQgmgMwD/U1rjYjs5vVnsK/H5kHng4yEa
Adgi3Sy8Bt6TJzwpx+0BAMSDtovtpmNmUDnPaW+vad4YrZiA1XW0LJoNh4pUP3J/
=XL5m
-----END PGP SIGNATURE-----

--------------enigB54B1DA2A865CB45A7E31C25--


