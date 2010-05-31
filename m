Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OJA4D-0004Rp-2k
	for mharc-grub-devel@gnu.org; Mon, 31 May 2010 14:50:29 -0400
Received: from [140.186.70.92] (port=47598 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OJA47-0004Nw-N3
	for grub-devel@gnu.org; Mon, 31 May 2010 14:50:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OJA46-0004SS-HE
	for grub-devel@gnu.org; Mon, 31 May 2010 14:50:23 -0400
Received: from ey-out-1920.google.com ([74.125.78.149]:53162)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OJA46-0004SA-Bd
	for grub-devel@gnu.org; Mon, 31 May 2010 14:50:22 -0400
Received: by ey-out-1920.google.com with SMTP id 13so453023eye.34
	for <grub-devel@gnu.org>; Mon, 31 May 2010 11:50:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=297al+2pewe+vi0VCR8WfwbJKHYoOEP8h9Tens2ymCA=;
	b=G8pJoqX/Ms7ONeUnu4nRunOxDwYT3ooOq/ofULh8sYcG10Si3yVQJWMCDTJmTU0sgl
	JAYXG989n3X28J1rhqM6/UFYq72JoiR4IevN7YfYeRHaX0MXVPRtRVf+XaILlLXscxVb
	/DV4rJggZ6XIrL/Gywumh6BdXZ7bcrc2CulNY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=OU4iGnJx0awNXMjs2QM8ODFc5OmT1Xkk0LHC39O+dPeuj6n+dWBgR3PsvpQoZIM/KJ
	Fb3T3EktFML/phPnav6gjpPmSx/BtNYlSyk3hy/1u8aG7mR/knXxUMdKVLhq83SQ2LX8
	xYgfx9JFCkXdUndKjg0RLnVOM50WHgjBPlDW4=
Received: by 10.213.27.200 with SMTP id j8mr5467537ebc.29.1275331821184;
	Mon, 31 May 2010 11:50:21 -0700 (PDT)
Received: from debian.bg45.phnet (gprs57.swisscom-mobile.ch [193.247.250.57])
	by mx.google.com with ESMTPS id 16sm3230788ewy.3.2010.05.31.11.50.18
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 31 May 2010 11:50:19 -0700 (PDT)
Message-ID: <4C0404DF.7070008@gmail.com>
Date: Mon, 31 May 2010 20:50:07 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <87r5lhi4u4.wl%jir@sekiba.com>
	<4BF2BE7E.3090701@gmail.com>	<87ljba3k30.wl%jir@sekiba.com>
	<87sk5i9frr.wl%jir@sekiba.com> <87632dy2wf.wl%jir@sekiba.com>
In-Reply-To: <87632dy2wf.wl%jir@sekiba.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig087066EE82E096D0FB8DD6BE"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH]add supporting second super block of nilfs2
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
X-List-Received-Date: Mon, 31 May 2010 18:50:25 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig087066EE82E096D0FB8DD6BE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Jiro SEKIBA wrote:
> Hi,
>
> This is re-revised patch to support 2nd super block for nilfs2 partitio=
n.
>
> NILFS has redundant super blocks.  Two of those are identical if unmoun=
ted
> cleanly. However when one of these is collapsed or old, correct one or =

> newer one should be used to find latest log correctly.
>
>  =20
Committed, thanks.
> -----------------------------------------------------------------------=
-
>
>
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



--------------enig087066EE82E096D0FB8DD6BE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkwEBOQACgkQNak7dOguQgliqQD/YS6UAQ1Mtbldyt2SO15Ur2ZG
xLhsTVm6ePGGSTb2b+UA/3xz4nhbkVJftUYap4qXRdptP24GVwIYVJuyOCmJvSun
=5TA+
-----END PGP SIGNATURE-----

--------------enig087066EE82E096D0FB8DD6BE--

