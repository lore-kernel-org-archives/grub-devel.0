Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OCoQu-0000cC-O8
	for mharc-grub-devel@gnu.org; Fri, 14 May 2010 02:31:41 -0400
Received: from [140.186.70.92] (port=53416 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OCoQo-0000bx-E0
	for grub-devel@gnu.org; Fri, 14 May 2010 02:31:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OCoQm-0001qN-Mg
	for grub-devel@gnu.org; Fri, 14 May 2010 02:31:33 -0400
Received: from fg-out-1718.google.com ([72.14.220.153]:63732)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OCoQm-0001qG-DQ
	for grub-devel@gnu.org; Fri, 14 May 2010 02:31:32 -0400
Received: by fg-out-1718.google.com with SMTP id e12so1188637fga.12
	for <grub-devel@gnu.org>; Thu, 13 May 2010 23:31:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=0M9FjU1OM0N3dcUEGghUrtRTsrFCIucDfh5bjNzQjgg=;
	b=Tgr2izzF+t0VCcFS4iHKus9SaAogTrpRLo+MnByaUWfa9iFyBv/gnPMPLZlVPe90Xl
	p/TSCTWiD1V8HxXkD2F7WExEc4r5X74GrgzNXG7h+dF7ZfKvIj4xFUbEUq7udMGjH4Rk
	VWo6EWwgTZ0cP/kzMeqj5Sf3MCD9GA79vCQP0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=NqXkaF5EWjK4acFbsB8/Dk+miru60QJpPnzzLuBIp01JnzIx6Xin9MVTBStJFBK602
	9n5ytARpC9SaQlRjuBgE6BhYZzNcDuGi5UT3pOch5TPNM7U6OqkqhcuKb1lZewjCts3k
	HDIToNcMDsUO7A1Xvx2ctbjYU+aa/zWSoFVoY=
Received: by 10.87.66.15 with SMTP id t15mr2024242fgk.37.1273818691531;
	Thu, 13 May 2010 23:31:31 -0700 (PDT)
Received: from debian.bg45.phnet (public-docking-hg-4-194.ethz.ch
	[129.132.244.194])
	by mx.google.com with ESMTPS id h2sm2830492fkh.55.2010.05.13.23.31.30
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 13 May 2010 23:31:30 -0700 (PDT)
Message-ID: <4BECEE31.3060004@gmail.com>
Date: Fri, 14 May 2010 08:31:13 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: Andrew Reilly <areilly@bigpond.net.au>
References: <4BE98FB5.3060906@gmail.com>
	<20100514020055.GB89230@duncan.reilly.home>
In-Reply-To: <20100514020055.GB89230@duncan.reilly.home>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig167EF57E5A1AF8B901523CAB"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>, freebsd-arch@freebsd.org
Subject: Re: [RFC] Multiboot2 drafting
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
X-List-Received-Date: Fri, 14 May 2010 06:31:36 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig167EF57E5A1AF8B901523CAB
Andrew Reilly wrote: 

> Hi there,
>
> I know next to nothing about GRUB, and have not yet read the
> multiboot spec, but I wonder if you could comment on how or
> whether this is related to either the Open Firmware Device Tree
> or the Flattened Device Tree used in various embedded OS ports.
> It would be cool if there were some convergence going on...
>
>  =20
Yes and No. multiboot2 describes some aspects of the host system
hardware but I've never heard of device trees outside of IEEE1275 or
xnu, where it's probably a historical leftover. If this specification is
clear and share some of our goals we can think of collaboration. Our
goals in this direction:
1) Allow the same kernel load on all machines implementing the same ISA.
This will require supplying info about machine.
2) Keep the things as advanced as they need to but not more advanced.
E.g. when you supply an info about serial port you tell: it's at I/O
port N rather than: it's in PCI bar X of device Y offset F. Since if OS
doesn't support PCI this info is useless and if it does it will find out
that this address is actually a part of PCI bar. This can be discussed
though.
3) Firmware independency. Ideally OS shouldn't care at all which
firmware it's running on. In some cases we may add pointers to firmware
interfaces if there are good reasons for it but it's not the goal

So if it's something clean and nice we should try integrating it. If
it's however yet another firmware-dependant overkill interface it should
be avoided.

--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig167EF57E5A1AF8B901523CAB
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkvs7kEACgkQNak7dOguQgnDjwD/aZSHgDD4gj3k3ZnlE69boV2o
YLdM2mZckB7juyGmVbUA/Rra3VpsJInbJxFUGOxRg5Creh1g3ythHLB9YJkg0TsK
=ayn6
-----END PGP SIGNATURE-----

--------------enig167EF57E5A1AF8B901523CAB--

