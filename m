Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OTHSJ-00079b-5z
	for mharc-grub-devel@gnu.org; Mon, 28 Jun 2010 12:45:11 -0400
Received: from [140.186.70.92] (port=50174 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OTHSF-00078N-Nr
	for grub-devel@gnu.org; Mon, 28 Jun 2010 12:45:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OTHSE-0005qA-Gm
	for grub-devel@gnu.org; Mon, 28 Jun 2010 12:45:07 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:58831)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OTHSE-0005pt-CH
	for grub-devel@gnu.org; Mon, 28 Jun 2010 12:45:06 -0400
Received: by bwz9 with SMTP id 9so892009bwz.0
	for <grub-devel@gnu.org>; Mon, 28 Jun 2010 09:45:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=kMvB3SQBUYdx+1UKjIStiXSr+2IAdOuh9Kv1xsILnlQ=;
	b=Zl6jKtS8c9w++x9PPZRNUGaVbUPzJ10qwlt8qhscrGpyhKX0lMYAlTQ8m8p0/bWnlQ
	2AEQnKCX+YBh2ysPeIyEgAfBl8rVQ+rGfde9RrXk7WYWzudR/O3rYvb383YNvzH4vItY
	qkdjPnzqd77tFcyIfyWGxsKprTiQfk8o2xhBc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=P0eEA09Kf0iqCwZPZEzk4mti1RKeu6AvlbR5YpYLM3nPk58DNdniI8dpGH4NcThBiP
	x8iRsThYDqIvHyKEe7TE2Jk4uvQ8dg1mAOOahXF8VNdEgrZEHEgfDqzORGA4/0FHTHqg
	5tvgSnX8N2GcYnNBXMmM+aHrF7vJcPVnZiCQI=
Received: by 10.204.34.140 with SMTP id l12mr3772120bkd.167.1277743505044;
	Mon, 28 Jun 2010 09:45:05 -0700 (PDT)
Received: from debian.bg45.phnet ([81.62.191.77])
	by mx.google.com with ESMTPS id g18sm17140642bkw.15.2010.06.28.09.45.02
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 28 Jun 2010 09:45:03 -0700 (PDT)
Message-ID: <4C28D186.5040406@gmail.com>
Date: Mon, 28 Jun 2010 18:44:54 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.9) Gecko/20100515 Icedove/3.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <1277025716.4952.4.camel@pracovna>
In-Reply-To: <1277025716.4952.4.camel@pracovna>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig2E5306FFCDE7AAB2E39E4BA2"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Patch] Simple USB hub support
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
X-List-Received-Date: Mon, 28 Jun 2010 16:45:09 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig2E5306FFCDE7AAB2E39E4BA2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 06/20/2010 11:21 AM, Ale=C5=A1 Nesrsta wrote:
> Hi,
>
> included patch should make USB hubs operational.
>
> It works in the same simple way as whole GRUB2 USB support, i.e. USB hu=
b
> and device must be connected to computer BEFORE uhci/ohci module is
> loaded.
>
>  =20
You can go ahead nd commit to mainline
> Note (mainly for Vladimir):
> Via hub are normally working also devices which I reported to be not
> functional on UHCI. So, from my point of view it looks like there is
> surely some problem in powering of UHCI root hubs on my computer. But I=

> still don't know why only some devices are sensitive to this problem
> (all of them are not big consumers of power).
>
> Best regards
> Ales
>
>  =20
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enig2E5306FFCDE7AAB2E39E4BA2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkwo0YYACgkQNak7dOguQglAUwD/Qxm+Yiy8GQYiUFaJEvtbyxNc
zt+sCEYpwQSh2ZOLaG8BALDpWFWY0Nxzqi5FBsC4y5vUaQrxYHiuGHFUSBksuujR
=5TVB
-----END PGP SIGNATURE-----

--------------enig2E5306FFCDE7AAB2E39E4BA2--

