Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PaphL-0007AT-Ra
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 08:16:11 -0500
Received: from [140.186.70.92] (port=38172 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PaphK-0007AM-0Q
	for grub-devel@gnu.org; Thu, 06 Jan 2011 08:16:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PaphI-0006Gp-VL
	for grub-devel@gnu.org; Thu, 06 Jan 2011 08:16:09 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:37680)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1PaphI-0006Gb-QU
	for grub-devel@gnu.org; Thu, 06 Jan 2011 08:16:08 -0500
Received: by fxm12 with SMTP id 12so9432877fxm.0
	for <grub-devel@gnu.org>; Thu, 06 Jan 2011 05:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=mWLVkU5Jx7KU6bD0A+7wP+6pv8c0DvU9ooHxvZCqeHs=;
	b=EuP0r2sP+cvITR0tLDVvblrJuqcQ5lgmvtC2uGEhtJxSg1+G7t/ep1nHNXR0dp8nZy
	mAceHXZDLk5OEFPjZgU4UZ0DWhirv4u5oZFNqFbQeWyx1LnYXoHj1n9/8L5vyEgNo+En
	ZCcASZC+dSfU5dmA38k60fFS5/2RSxcD0rvic=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=mScyfKT4idXfot6zWa2rDgick1up6kNQ/MLJSs5OjtiazDO4vCFrQw0sosXdhiHm/r
	MSyQHmA5IMH4HeveUSJzmjknd7WleqAbLZ5VPjCLRSRe0ylEXuE45msbKH5VeUbn743Z
	c/7+U8qprHBb++B2lv3QFHre+IcAxs7nKkKUM=
Received: by 10.223.85.204 with SMTP id p12mr34830fal.146.1294319767595;
	Thu, 06 Jan 2011 05:16:07 -0800 (PST)
Received: from debian.bg45.phnet (gprs35.swisscom-mobile.ch [193.247.250.35])
	by mx.google.com with ESMTPS id n7sm5812200fam.35.2011.01.06.05.16.05
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 06 Jan 2011 05:16:06 -0800 (PST)
Message-ID: <4D25C083.5090308@gmail.com>
Date: Thu, 06 Jan 2011 14:15:47 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Icedove/3.0.11
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20110106131007.GP15515@riva.ucam.org>
In-Reply-To: <20110106131007.GP15515@riva.ucam.org>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigC06E3B2389D7DA01EE70B517"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: terminfo test regression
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
X-List-Received-Date: Thu, 06 Jan 2011 13:16:11 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigC06E3B2389D7DA01EE70B517
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 01/06/2011 02:10 PM, Colin Watson wrote:
> Hi Vladimir,
>
> Your terminfo_cls change has regressed 'make check', because now all th=
e
> shell output has \e[H\e[J in front of it.  How do you want to go about
> fixing that?  This looks plausible and passes the tests:
>
> 2011-01-06  Colin Watson  <cjwatson@ubuntu.com>
>
> 	* tests/util/grub-shell.in: Set serial terminfo type to `dumb', to
> 	avoid causing test failures by clearing the screen.
>
>  =20
Go ahead.
> =3D=3D=3D modified file 'tests/util/grub-shell.in'
> --- tests/util/grub-shell.in	2010-12-23 11:51:18 +0000
> +++ tests/util/grub-shell.in	2011-01-06 13:06:25 +0000
> @@ -119,6 +119,7 @@ cat <<EOF >${cfgfile}
>  grubshell=3Dyes
>  insmod serial
>  serial
> +terminfo serial dumb
>  terminal_input serial
>  terminal_output serial
>  EOF
>
> Thanks,
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigC06E3B2389D7DA01EE70B517
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk0lwIMACgkQNak7dOguQgnWxgD/dufUmvo5oPbmjO4ntUYKY4WT
gn1sT/NYcfGxpC7WCbQBAI67LX6j/5WilYBdcu50qaYULxWoLfeTG72pG/dxzVJb
=FvBM
-----END PGP SIGNATURE-----

--------------enigC06E3B2389D7DA01EE70B517--

