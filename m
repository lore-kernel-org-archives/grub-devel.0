Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ny48m-0007yW-1W
	for mharc-grub-devel@gnu.org; Sat, 03 Apr 2010 10:16:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ny48j-0007xq-IH
	for grub-devel@gnu.org; Sat, 03 Apr 2010 10:15:57 -0400
Received: from [140.186.70.92] (port=60477 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ny48h-0007wy-31
	for grub-devel@gnu.org; Sat, 03 Apr 2010 10:15:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ny48f-0003tx-55
	for grub-devel@gnu.org; Sat, 03 Apr 2010 10:15:54 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:2390)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Ny48e-0003tq-UD
	for grub-devel@gnu.org; Sat, 03 Apr 2010 10:15:53 -0400
Received: by fg-out-1718.google.com with SMTP id l26so733888fgb.12
	for <grub-devel@gnu.org>; Sat, 03 Apr 2010 07:15:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=qrhags1OH3ftusRum44pCARtp9Gu52KeXoKHp5CJD/c=;
	b=IRQrMt9/zIA0GrPJ+KpScSqYk3ILeYdmaLjlLZ9Vu7aSd4aOC7hNVZ6AfGih0rRHKM
	CSmVTRjRbMvwuJRqKbydehdTGRa97IreibdGAPfxPfgmcI5k5f/ndcZIeE/52JQpQIxa
	STxqex121/WlUZcw9eno33iArcs72o3U9j6sc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=f5CpQ3DpLOEnBR/A85ky+MjUz0OUhFCRgiwS16Kx6DfYFtA3uXFTlHvTBzK6QINyJn
	+IT1k79D82baZiOkHW+mfU63ZwIRfbSpe7V6yT1VnlX6sXNB/yPI8JqTp9K7rUVR9RlH
	hpxsByeEApLDTpQQHsS6x9DXmCJNKK5i7029k=
Received: by 10.87.50.37 with SMTP id c37mr5569903fgk.68.1270304151748;
	Sat, 03 Apr 2010 07:15:51 -0700 (PDT)
Received: from debian.bg45.phnet (57.92.63.81.cust.bluewin.ch [81.63.92.57])
	by mx.google.com with ESMTPS id c28sm22210684fka.44.2010.04.03.07.15.49
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 03 Apr 2010 07:15:51 -0700 (PDT)
Message-ID: <4BB74D95.2020002@gmail.com>
Date: Sat, 03 Apr 2010 16:15:49 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4BB62840.2060403@gmail.com> <105826648120110@192.168.2.69>
In-Reply-To: <105826648120110@192.168.2.69>
X-Enigmail-Version: 0.95.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigF9A1BA3166D2CF4652FE32B2"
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
X-List-Received-Date: Sat, 03 Apr 2010 14:15:58 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigF9A1BA3166D2CF4652FE32B2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Thomas Schmitt wrote:
> Hi,
>
>  =20
>>> The urge to upgrade might earn you a whining user.
>>>      =20
>> Well, if you develop you have to use current version (IMO).
>>    =20
>
> Sure. As long as i occupy your time i will follow
> your proposals.
>
> Nevertheless, at some point i will have to look
> at older versions. After all, 1.96 is distributed
> with the current Debian release.
> Hopefully i will know enough then to help myself
> on the first hand.
>
>  =20
The point is basically that even if you release 1.96 support right now
it won't make it into distributions before GRUB 1.98 does.
Additionally you must be aware that we don't accept bug reports for 1.96
anymore (and it had enough of bugs). So I would like to ask not to make
this support. At very least it will save you and me few bug reports for
version we don't support.
> Have a nice day :)
>
> Thomas
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>  =20


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigF9A1BA3166D2CF4652FE32B2
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iF4EAREKAAYFAku3TZUACgkQNak7dOguQgm00AEAnPfAGQGJA4CjmgljrRMb69j0
ydExL/UXXG6N5dIfipEBAKSB8Ozl1msb3HpaW850Mymx27FjcMVm3dkN2G0Bg21Q
=kmjx
-----END PGP SIGNATURE-----

--------------enigF9A1BA3166D2CF4652FE32B2--


