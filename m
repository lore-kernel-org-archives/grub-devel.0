Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NxP3J-0003YZ-Fh
	for mharc-grub-devel@gnu.org; Thu, 01 Apr 2010 14:23:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NxP3H-0003Xd-85
	for grub-devel@gnu.org; Thu, 01 Apr 2010 14:23:35 -0400
Received: from [140.186.70.92] (port=59055 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NxP3C-0003UM-H1
	for grub-devel@gnu.org; Thu, 01 Apr 2010 14:23:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NxP35-0007ot-NI
	for grub-devel@gnu.org; Thu, 01 Apr 2010 14:23:24 -0400
Received: from mail-bw0-f219.google.com ([209.85.218.219]:44275)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NxP34-0007oP-Mc
	for grub-devel@gnu.org; Thu, 01 Apr 2010 14:23:22 -0400
Received: by bwz19 with SMTP id 19so157870bwz.26
	for <grub-devel@gnu.org>; Thu, 01 Apr 2010 11:23:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=UZPDD+3aGM7kmYy4VA0zjiqPel4jNNQ6wrFeoK0ecSU=;
	b=MLPrRCJNG05gx7LL7qjlG6tsyxZdt2AQhlwrNkYSB1bHwqP1KCDhS/qJND3MI5XM8W
	H3V8l9HcEzyNtSv+scOeC6NGgpfWZ36QY56mBC8UuwHomw0zMBg+1k0crPOS2IcbBLMk
	ObQ3yM0PL4uw78UuG5ggFOJ4Bk1kXL/YDGPn0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=WzYYxC+1VhdzmliJLGyDZs7VXrgWts4DHCOJ4pEUUL8ollw+xn5C5845dzjQ1LfAnB
	KKBBYgOL0Dbs0OJtKIEPkjYnCAuLwkWWtLERXvdRKE5Bk5wfG9hhJqDcw+7Zsjdlqzcn
	GA+oYk3JcyzTA48mcF/cE3zgQnEiT1mEQ7eqo=
Received: by 10.204.45.201 with SMTP id g9mr1739839bkf.89.1270146198287;
	Thu, 01 Apr 2010 11:23:18 -0700 (PDT)
Received: from debian.bg45.phnet (gprs17.swisscom-mobile.ch [193.247.250.17])
	by mx.google.com with ESMTPS id 15sm4360889bwz.0.2010.04.01.11.23.15
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 01 Apr 2010 11:23:16 -0700 (PDT)
Message-ID: <4BB4E47C.1040709@gmail.com>
Date: Thu, 01 Apr 2010 20:22:52 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <105811540531718@192.168.2.69>
In-Reply-To: <105811540531718@192.168.2.69>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigA7855A9A8D5D3768255C33C9"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: How to prepare an ISO 9660 CD for booting via GRUB ?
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
X-List-Received-Date: Thu, 01 Apr 2010 18:23:35 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigA7855A9A8D5D3768255C33C9
Thomas Schmitt wrote: 

> Hi,
>
> i would like to learn how GNU xorriso can make
> use of GRUB.
>
> Are there any specs available, or an example
> of a GRUB enhanced ISO 9660 image that boots
> from CD on PC BIOSes ?
>  =20
GRUB2 iso generated with grub-mkrescue is a bit special: it can be boot
as either CD, HDD or floppy. For CD boot it follows El Torito no
emulation boot. For booting from HDD or floppy it adds bootcode into
begining of iso image. I think you fond only the second part and missed
the first part
> I know about ECMA-119 (ISO 9660) and El Torito
> CD booting specs, but few about GRUB.
>
>
> In january 2010 Robert Millan announced
> GNU isofsmk. In the course of the following
> discussions he wrote:
>  =20
Robert is unavailable right now but I'll happily discuss GRUB and
xorriso collaboration. Would you mind joining our IRC channel?


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigA7855A9A8D5D3768255C33C9
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku05IoACgkQNak7dOguQgnhyQD/cdRkF+bl8HYjM2TdCi6ifIOx
f1zTKfoIUhahKkqp/BwBAIAX9g+lw9fnerSxmEqUa0o37DZ2QTgeRkrV9fv9da8j
=4JiD
-----END PGP SIGNATURE-----

--------------enigA7855A9A8D5D3768255C33C9--


