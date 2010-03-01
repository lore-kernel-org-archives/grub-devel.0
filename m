Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NmAYw-0007EM-Ah
	for mharc-grub-devel@gnu.org; Mon, 01 Mar 2010 13:41:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NmAYu-0007BE-Hx
	for grub-devel@gnu.org; Mon, 01 Mar 2010 13:41:48 -0500
Received: from [140.186.70.92] (port=59351 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NmAYt-00079B-Cw
	for grub-devel@gnu.org; Mon, 01 Mar 2010 13:41:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NmAYs-0006dr-Ef
	for grub-devel@gnu.org; Mon, 01 Mar 2010 13:41:47 -0500
Received: from mail-bw0-f212.google.com ([209.85.218.212]:50531)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1NmAYs-0006dl-5M
	for grub-devel@gnu.org; Mon, 01 Mar 2010 13:41:46 -0500
Received: by bwz4 with SMTP id 4so2085890bwz.8
	for <grub-devel@gnu.org>; Mon, 01 Mar 2010 10:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=iY6ivIyJVowJh9kZa86vj54s3jf8hECPRA8PZQk5qSk=;
	b=T8MTiLlGs66Ch56oe+tIlYpmDNgcR0+ytsaVrgC3wA68zkjBZFHMQzhUDzPYXqxBK0
	Set2tbuF7UqUQX1JyMJxKq0+nTCfYVBn6bJrDM83KRcBCtLG8t3iq0dJxuhif6Lb9o50
	iPj/PQ0Fg5TR5IB4HRE3jX0a3UfUuBQyG/5uw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=rqycPTdwI7DMXRKXu4DMPXaPeMU5+gCGMScCyLzkngf2/EI6sYDtOXuxLV/CSVvUji
	h87LsTpb2+TzD3+SLr5Kkbi5/I4wX1W3jniceXobsBbyxenbCeFSvveX9az8FZirtYd/
	jRZXSqZbsdM4MGY81k1WKDHq0MSmnzGcsj0VI=
Received: by 10.204.38.80 with SMTP id a16mr3232777bke.199.1267468901697;
	Mon, 01 Mar 2010 10:41:41 -0800 (PST)
Received: from debian.bg45.phnet (gprs27.swisscom-mobile.ch [193.247.250.27])
	by mx.google.com with ESMTPS id 14sm2259080bwz.2.2010.03.01.10.41.39
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 01 Mar 2010 10:41:40 -0800 (PST)
Message-ID: <4B8C0A58.2080901@gmail.com>
Date: Mon, 01 Mar 2010 19:41:28 +0100
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B8C021D.2010505@gmail.com>
	<4116f8731003011033v5a4b521xabd356e699609b69@mail.gmail.com>
In-Reply-To: <4116f8731003011033v5a4b521xabd356e699609b69@mail.gmail.com>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB4C9545022DF2D03E3AA05E4"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: New maintainer. 1.98 release.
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
X-List-Received-Date: Mon, 01 Mar 2010 18:41:48 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB4C9545022DF2D03E3AA05E4
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Nando wrote:
> Hi Vlad,
>
> Have the  'setpci' and "hdparm -X udma5" (set IDE transfer mode) been
> taken out of patch status and incorporated for release in 1.98? setpci
> in particularly will be very welcome for various PCI fixups.
>
hdparm -X was only discussed but never implemented. setpci is in 1.98
> Regards,
> Nando
>
> 2010/3/2 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com
> <mailto:phcoder@gmail.com>>
>
>     Hello, all. First of all I would like to announce that I was appoin=
ted
>     as a co-maintainer of GRUB.
>     I will release 1.98 in 24 hours. Feel free to update NEWS before th=
en
>
>     --
>     Regards
>     Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>
>     _______________________________________________
>     Grub-devel mailing list
>     Grub-devel@gnu.org <mailto:Grub-devel@gnu.org>
>     http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> -----------------------------------------------------------------------=
-
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigB4C9545022DF2D03E3AA05E4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAkuMCl4ACgkQNak7dOguQgn8IwD/QVCHTa60y8O4tgzXR44xWCAT
K+em1ec2KQBvHFes5IgBAJBRDqZ8kKTjtNyxOr/OFIpjVmJlIpeSxZSvD6JY9jxz
=f8qH
-----END PGP SIGNATURE-----

--------------enigB4C9545022DF2D03E3AA05E4--


