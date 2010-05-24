Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGfKY-0003sc-CV
	for mharc-grub-devel@gnu.org; Mon, 24 May 2010 17:37:02 -0400
Received: from [140.186.70.92] (port=45093 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGfKP-0003qS-1I
	for grub-devel@gnu.org; Mon, 24 May 2010 17:36:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OGfKJ-0003XL-1A
	for grub-devel@gnu.org; Mon, 24 May 2010 17:36:52 -0400
Received: from mail-ew0-f216.google.com ([209.85.219.216]:44942)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OGfKI-0003Ww-T1
	for grub-devel@gnu.org; Mon, 24 May 2010 17:36:47 -0400
Received: by ewy8 with SMTP id 8so400847ewy.8
	for <grub-devel@gnu.org>; Mon, 24 May 2010 14:36:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=/jxj5g3LKcv+AknPqSE2fd4a+Cey9gKEceb1Tj8eeTE=;
	b=NCieX+3fpb+dilxk57cavVgnvhUGsXmIgHDwdIz+cTu+YOFagly8LR/y/1LEtFvr69
	+/Pd4mKbPyZhYattDZJeCSZBeVHSosJbPT0NCgB10j+baC4CeIzWlYtcT3yFjpFosZmf
	+Xuf+o3IMsjlnpZ2iIMGBkdXe+jv56Tj4IM2c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:x-enigmail-version:content-type;
	b=tY+pHJGyVG2BylljFiwr8VnA3y0meCM0fDWX6A6wYfUb6hW67vuJPpx2L5YoPDZhWh
	fuVnvKTXSFSBJziu/tDZocxwaK6S0yGVzVuzm9SA9dbq/zVMruD7PmTaBebNDWVPXI7d
	4G/9DN2wJymmfqDP6vZGW4UxaU/c6abBXkhZA=
Received: by 10.213.19.197 with SMTP id c5mr32400ebb.17.1274735235908;
	Mon, 24 May 2010 14:07:15 -0700 (PDT)
Received: from debian.bg45.phnet (gprs25.swisscom-mobile.ch [193.247.250.25])
	by mx.google.com with ESMTPS id 16sm2109572ewy.3.2010.05.24.14.07.12
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 24 May 2010 14:07:15 -0700 (PDT)
Message-ID: <4BFAEA79.4020901@gmail.com>
Date: Mon, 24 May 2010 23:07:05 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: Andrew Reilly <areilly@bigpond.net.au>
References: <4BE98FB5.3060906@gmail.com>
	<20100514020055.GB89230@duncan.reilly.home>
	<4BFAC322.7070905@gmail.com>
In-Reply-To: <4BFAC322.7070905@gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigE1F13B1717527337636FC2AD"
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
X-List-Received-Date: Mon, 24 May 2010 21:36:59 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigE1F13B1717527337636FC2AD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> Andrew Reilly wrote:
>  =20
>> Hi there,
>>
>> I know next to nothing about GRUB, and have not yet read the
>> multiboot spec, but I wonder if you could comment on how or
>> whether this is related to either the Open Firmware Device Tree
>> or the Flattened Device Tree used in various embedded OS ports.
>> It would be cool if there were some convergence going on...
>>
>>  =20
>>    =20
> I've looked into it and found good and bad things.
> Good:
> -represents the info needed to OS. It's something definitely good and
> goes in direction we need
> Bad:
> -it basically has all the history ballast of OpenFirmware. OFW is
> supposed to be system-independent but in fact there is a multitude of
> implementation with various degrees of compatibility. Same goes for
> device trees. The same information is present in different places with
> lots of special cases. Many of fields are actually useless variant sele=
ctors
> -it uses string identifiers instead of magic numbers. This makes it mor=
e
> difficult to parse
> -the most useful information is coming at the leaves and interpretation=

> depends on whole path.
>  =20
And traditional OpenFirmware has too much info which is probably
useless. E.g. once you know where PCI controller is and you support PCI
you can probe devices which are on it. If you don't support PCI
controller the info about devices on it is probably useless too.
Only exception is "early" info which is needed to e.g. setup console
before normal drivers are up
> It lacks aspects of complete boot protocol. I think it needs some
> cleanup. I would be interested in converging simplified and cleaned up
> version of device tree into multiboot2
>  =20
>> Cheers,
>>
>>  =20
>>    =20
>
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigE1F13B1717527337636FC2AD
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkv66n8ACgkQNak7dOguQgl5cgEAl4ky22PaegWMRkA2jnhdJ+5J
wzhIP5yl8CuiGUXODeQBALGM/89WvvWjBXYfbBmwzQ7RDcVS5XVy4PO0Yuk+7/ko
=LLny
-----END PGP SIGNATURE-----

--------------enigE1F13B1717527337636FC2AD--

