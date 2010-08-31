Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqXm8-0001FP-SN
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 16:49:48 -0400
Received: from [140.186.70.92] (port=50341 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqXm3-0001AS-MJ
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:49:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OqXlm-0004vY-AF
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:49:32 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:44302)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1OqXlm-0004uf-2u
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:49:26 -0400
Received: by bwz6 with SMTP id 6so6529182bwz.0
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 13:49:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=nd4THlW6Ato6eDDqIbYBX76dGEijwqyXpwTvtmlIoyg=;
	b=m5ontZdwWG48tYU80txEVG8Ej6UpR2fAqqwGNEytcx8is98CZmcdQQY3IcfFjMJBh/
	dwzzfVVCYtbMWMs0Li0sKTYbSJTR40JL7FWd6LWaa+cnhXF4VlWHEdQZVAN6ISTVYG9N
	OW2qMw4pyti9gYnUVXDj+uXhcTTtZzmZ8BHmg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=GEWX1VuFD+wCXkCrKOk/mfsutbn/M+XGkRqF7vFtWGA+rl5kes31ouHgM6DIi8wUdo
	Otb7zqYq/kcaBGX4rOsCv6H962qvEivN5tYDUuQMyOpWDhap8nYheVLENwRdVSiurPYf
	VKpHYBJCtkOpoHwwekegwek3lFewh66iLbTQI=
Received: by 10.204.6.75 with SMTP id 11mr4876854bky.95.1283287764860;
	Tue, 31 Aug 2010 13:49:24 -0700 (PDT)
Received: from debian.bg45.phnet (171-49.203-62.cust.bluewin.ch
	[62.203.49.171])
	by mx.google.com with ESMTPS id y2sm6594943bkx.20.2010.08.31.13.49.22
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 31 Aug 2010 13:49:23 -0700 (PDT)
Message-ID: <4C7D6AC9.9070009@gmail.com>
Date: Tue, 31 Aug 2010 22:49:13 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <AANLkTik0DJpPZTQY7Z6ezVYhC4bzyveOmB2NhhNX5iVo@mail.gmail.com>
In-Reply-To: <AANLkTik0DJpPZTQY7Z6ezVYhC4bzyveOmB2NhhNX5iVo@mail.gmail.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig3F7EAA12738B78E4DCDECCAA"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: ../grub-mkimage: error: cannot stat ./sh.mod.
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
X-List-Received-Date: Tue, 31 Aug 2010 20:49:47 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig3F7EAA12738B78E4DCDECCAA
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08/31/2010 10:24 PM, meta tech wrote:
> Hello,
>
> I am trying to build grub2 from the bzr repository, but I receive the
> error :
> ../grub-mkimage: error: cannot stat ./sh.mod.
> I have read in the mailing list archive that sh.mod was replaced by
> normal.mod, but I can't figure out how to fix it.
>
> ../grub-mkimage -O x86_64-efi -d . -o grub.efi part_gpt hfsplus fat
> ext2 normal sh chain boot configfile linux multiboot
-------------------------------------------------------------------------=
---------------------------------------------------------------^
> ../grub-mkimage: error: cannot stat ./sh.mod.
>
> Could you give me a hint please ?
> Thanks in advance,
>
> metatech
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



--------------enig3F7EAA12738B78E4DCDECCAA
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkx9askACgkQNak7dOguQgnTggD/WdmtFLrVjf3B+xt5j3gGIPv7
8vfM0kPT5JbrIn9iU9UBALfmlAYNIXk1kL1TpdwGDvf6gC57/KPhVB2ds01mNm6o
=Og1N
-----END PGP SIGNATURE-----

--------------enig3F7EAA12738B78E4DCDECCAA--

