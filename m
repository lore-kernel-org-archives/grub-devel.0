Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMLGb-0002L1-At
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 11:33:29 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38962)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMLGU-0002GO-GX
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:33:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMLGO-00025F-Ax
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:33:22 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:39811)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1SMLGN-00024x-Rl
	for grub-devel@gnu.org; Mon, 23 Apr 2012 11:33:16 -0400
Received: by wgbdr1 with SMTP id dr1so8862706wgb.30
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 08:33:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	bh=8jtphCWFm6vDiA+xvUdbxHhC9DqDBU7ozg8yxi1f4bY=;
	b=y/wmFRJ4+3qs5sMRcbeCtsABnzuakRRBaOJJQGIvGB3d24rHcpoj9feHf2XnLHNP+A
	qQfcoSG0ko1C/FU2Gah5LOFE7dhtZb8iS2If7YIoqqJxc42kmn/BngveAQb35Sqi4KZU
	8GezmuZiLNPYE5uk1727mtdX547zaecaoa7d6NssSL7wqJFrJf6+PfLvHcgMYtiUZJ/4
	0NW0cZ+jm3a1lASws1z0FtJKXy9Jy58FmTatV9oISKbESwJkuauJpg6oyr1xcd9tG2SW
	oa6m6vWKFrJWMi5gBNt93oGP+2ZRFxnmlxAJHl1aTrT762o6kw9d83GwmD0TMLz9eBDn
	3PoQ==
Received: by 10.216.139.12 with SMTP id b12mr5579667wej.4.1335195193600;
	Mon, 23 Apr 2012 08:33:13 -0700 (PDT)
Received: from debian.x201.phnet (1-234.197-178.cust.bluewin.ch.
	[178.197.234.1])
	by mx.google.com with ESMTPS id j3sm36147254wiw.1.2012.04.23.08.33.10
	(version=TLSv1/SSLv3 cipher=OTHER);
	Mon, 23 Apr 2012 08:33:12 -0700 (PDT)
Message-ID: <4F95762C.2020806@gmail.com>
Date: Mon, 23 Apr 2012 17:33:00 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.3) Gecko/20120329 Icedove/10.0.3
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: grub2 md-linear unsupported?
References: <20120423131942.GB31280@omroep.nl> <4F95607A.8070300@kiilerich.com>
	<20120423142543.GD31280@omroep.nl>
	<CAF-6-Q17QqLYLeyRXUkgnVsgd56k9yAtOQV24duN1FkMxp2T0Q@mail.gmail.com>
	<4F957096.7050706@gmail.com>
In-Reply-To: <4F957096.7050706@gmail.com>
X-Enigmail-Version: 1.4
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig1AADB4658AE6DB4131F98A9B"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Mon, 23 Apr 2012 15:33:28 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig1AADB4658AE6DB4131F98A9B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.04.2012 17:09, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> On 23.04.2012 17:02, Bean wrote:
>> Hi,
>>
>> I believe it only support raid level 0/1/4/5/6/10. It's easy to add
>> linear support, but i guess grub2 is currently in frozen state so you
>> might need to wait a bit.
> It depends on the kind of the problem. If it's just small probe issue
> (like I suppose given that mdraid1x_linux.c has code to alias -1 to 0)
> then it can be fixed before 2.00. If it's something more serious it wil=
l
> have to wait.
I've confused -4 and -1. Supporting linear would need some non-trivial
changes to grub_diskfilter_make_raid even though diskfilter supports
such a config. So it's post-2.00 stuff. Meanwhile I recommend using LVM.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig1AADB4658AE6DB4131F98A9B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk+VdiwACgkQNak7dOguQgnFpgD9H0NRrWGtPuhklIgwpOgTWd+3
rgIe1vRGMxUebIgSN58A/2H3YahdSG/Shd0EIJjC63l4V9j7cI75kQACoA+Xe15F
=zjLu
-----END PGP SIGNATURE-----

--------------enig1AADB4658AE6DB4131F98A9B--

