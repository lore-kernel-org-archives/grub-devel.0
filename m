Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O0GPS-0007ib-9W
	for mharc-grub-devel@gnu.org; Fri, 09 Apr 2010 11:46:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O0GPQ-0007iV-Tp
	for grub-devel@gnu.org; Fri, 09 Apr 2010 11:46:16 -0400
Received: from [140.186.70.92] (port=35716 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O0GPL-0007iA-4h
	for grub-devel@gnu.org; Fri, 09 Apr 2010 11:46:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O0GPF-0003H8-Kr
	for grub-devel@gnu.org; Fri, 09 Apr 2010 11:46:10 -0400
Received: from mail-bw0-f223.google.com ([209.85.218.223]:61604)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1O0GPF-0003Gx-Er
	for grub-devel@gnu.org; Fri, 09 Apr 2010 11:46:05 -0400
Received: by bwz23 with SMTP id 23so2755792bwz.26
	for <grub-devel@gnu.org>; Fri, 09 Apr 2010 08:46:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=X+rXkELzmVHMl5ZBc7liUaklfbCEF/SeQF74g1doNaI=;
	b=DkiEUd/jOOcOQJ48PuiXAtx5GMHs344buDrJ589bX2nr5dq4Ca6V8CkZC0YqKktew7
	mmcJvXb8pLptwVTMlKUlUi3tH+f7dOoGy19Q4ljGeB3riHOH2eL6fMW1q6X6DTrFBAxV
	aUp9yGB2YtAtamN1Tzruid8sA6L7zpJKAgyaY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=WlIRm3tEe0ZWhehcmxUVg30WuKhwZg6wqEXTQoE7g944/kY4l0aQp+7wSgWHppFXxx
	lIKedU+ByP7k6qe/PunvnNYAd2DKe7KtkHuegIIv6ToxO2w2R3vUbPRKZexOBZdVekiE
	fi5iOfVM+FQIagAk0wYkuOP7J5rUs4zqM7kg8=
Received: by 10.204.133.129 with SMTP id f1mr289442bkt.45.1270827964441;
	Fri, 09 Apr 2010 08:46:04 -0700 (PDT)
Received: from debian.bg45.phnet (125-149.203-62.cust.bluewin.ch
	[62.203.149.125])
	by mx.google.com with ESMTPS id 16sm569724bwz.13.2010.04.09.08.46.02
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 09 Apr 2010 08:46:03 -0700 (PDT)
Message-ID: <4BBF4BAD.1040507@gmail.com>
Date: Fri, 09 Apr 2010 17:45:49 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <c2106971003180129p72b79a9bka9d5656f368d3820@mail.gmail.com>
In-Reply-To: <c2106971003180129p72b79a9bka9d5656f368d3820@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF4913E6B3594BA343DB380D3"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Feature Request: provide easy way to configure background images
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
X-List-Received-Date: Fri, 09 Apr 2010 15:46:17 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF4913E6B3594BA343DB380D3
Mario Vazquez wrote: 

> Grub 1.98 include code in 00_header.in and grub-mkconfig.in to add
> theme entries to /boot/grub.cfg, but it does not provide a similar
> method for adding background images (wallpapers).
>
> The patch included adds some lines just over GRUB_THEME entriens in
> 00_header.in to handle the background image.  It will also look for
> the image format and insert the module required by it.
>
> I got parts of this patch (code) from somewhere else, but can't remembe=
r from.
> https://savannah.gnu.org/bugs/index.php?29252
>  =20
I've applied youre patch with some fixes.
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



--------------enigF4913E6B3594BA343DB380D3
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku/S7kACgkQNak7dOguQglkjAD/VFlh+8ooRxod/dbSRO596VWS
7EqOC2HnDmJqRGFRQkQBAIQq4ELZhF3Iux/xSA+oVL96JgwdTnsgh/ayPtJ6u7Z6
=Nw1m
-----END PGP SIGNATURE-----

--------------enigF4913E6B3594BA343DB380D3--


