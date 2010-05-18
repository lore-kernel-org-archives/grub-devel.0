Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEQTn-000892-Ub
	for mharc-grub-devel@gnu.org; Tue, 18 May 2010 13:21:20 -0400
Received: from [140.186.70.92] (port=39049 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEQTf-0006AH-E6
	for grub-devel@gnu.org; Tue, 18 May 2010 13:21:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OEQTb-0000KL-OW
	for grub-devel@gnu.org; Tue, 18 May 2010 13:21:08 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:35804)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OEQTb-0000K3-Hc
	for grub-devel@gnu.org; Tue, 18 May 2010 13:21:07 -0400
Received: by ewy8 with SMTP id 8so1782144ewy.8
	for <grub-devel@gnu.org>; Tue, 18 May 2010 10:21:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=1BVlZYZCXh7u1nrZm7MG0JXLP2Clf2VdIMYZqlmRKe4=;
	b=qQxrHEGQoh7sd3wgoybGjThX4MbDW45QWMcipzKKgggLxkayEikAFwBX0zK7lLnXJd
	X+NUc0b7xBGT8UbmNVvll7Fa1TRvorjB3HfO/WL4ZywCoF+SXlojoBoJEZbtPPTdJ8/e
	H+fnEKpW8z/3D/ZEiCDN4xHB3bEVOzV/6mwgw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=dKsOApzj9bgPg05+/BKFKKqa42RWa+OpAAU2/wi/5wAxHOamh7YXcxoNTdlG5HsgyG
	bGF8G8NNJaXHAytWqUQkSNUrzxHEwD3+aWNc81/QPDPsQrdI6Q0H36qz+zOSvdaDkBCK
	6icOG3ecpnLFVbS3mPeUNDQmFQrqzmUjoN+u8=
Received: by 10.213.63.13 with SMTP id z13mr2922034ebh.21.1274203266340;
	Tue, 18 May 2010 10:21:06 -0700 (PDT)
Received: from debian.bg45.phnet (gprs31.swisscom-mobile.ch [193.247.250.31])
	by mx.google.com with ESMTPS id 13sm3156585ewy.5.2010.05.18.10.21.01
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 18 May 2010 10:21:04 -0700 (PDT)
Message-ID: <4BF2CC74.7020305@gmail.com>
Date: Tue, 18 May 2010 19:20:52 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <p2gd019d53c1005050158qe8e19b40xf96805ab877b4d12@mail.gmail.com>	<alpine.GSO.2.00.1005051014300.101373@oretfbsg.ybpny>
	<AANLkTimHbtbED6Dn4AcmHFC-6qlpRppECjnW0YtMvwaB@mail.gmail.com>
In-Reply-To: <AANLkTimHbtbED6Dn4AcmHFC-6qlpRppECjnW0YtMvwaB@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig58D7651479EC93B395D641E7"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Function parameters support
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
X-List-Received-Date: Tue, 18 May 2010 17:21:18 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig58D7651479EC93B395D641E7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

BVK Chaitanya wrote:
> On Wed, May 5, 2010 at 11:06 PM, Seth Goldberg <seth.goldberg@oracle.co=
m> wrote:
>  =20
>>  This is a *great* start, but can you please add support for $* ...
>>
>>    =20
>
> Support for $@, $* and their double quoted forms is added.  Its
> available in people/bvk/func-params branch.
>
> One known bug is, "$@" currently expands to "" when no parameters are
> given which i don't want to fix, until somebody really needs it
> (because it needs to be handled as a special case).
>
> NOTE: As part of supporting $@, $* parameters, i had to rewrite
> arglist to argv conversion code, so patch become little big :(
>
>  =20
Allocation leads to quadratic algorithm. Needs to be replaces with
doubling size every time.
Other than that discussed on IRC and approved into exp.
>
>  =20
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig58D7651479EC93B395D641E7
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvyzHsACgkQNak7dOguQglluAD7B9yIF+qC3C06tyQLA62y6AGB
o6wHvohtJduOLwbsSPYA/iY9dtjADOEof+PsI8SYS0g8BsMRIUVX5c81Sa9twmWR
=3Oop
-----END PGP SIGNATURE-----

--------------enig58D7651479EC93B395D641E7--

