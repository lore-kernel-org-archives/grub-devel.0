Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q76ZO-0006Jb-R2
	for mharc-grub-devel@gnu.org; Tue, 05 Apr 2011 09:45:22 -0400
Received: from [140.186.70.92] (port=43314 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q76ZK-0006G9-22
	for grub-devel@gnu.org; Tue, 05 Apr 2011 09:45:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q76ZG-00040O-8w
	for grub-devel@gnu.org; Tue, 05 Apr 2011 09:45:17 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:50230)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Q76ZG-000405-3D
	for grub-devel@gnu.org; Tue, 05 Apr 2011 09:45:14 -0400
Received: by bwz17 with SMTP id 17so367544bwz.0
	for <grub-devel@gnu.org>; Tue, 05 Apr 2011 06:45:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:x-enigmail-version:content-type;
	bh=3dtCiRLmPVRUODE63nvRufaHNO2U6U77j8OqT0mZdwI=;
	b=jtE6vhqW2reKlEr0gAv75i3AO5xN7K6Cz1HqNTmlLydqblcK72QNaNPP+ZB1AtZVgl
	6klOCwk3/6TY0UMwz7kBUqczMGNyEWOC9KXRh4XaYHoc38MT8pRhR35BAJV1CgWtyB0b
	N8/tMe0WnL6TXcbHMGU+ew17/qSZ0kSZjfMi4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=Sc33KdhvYh6KR9MyWLz6SDBi7BJD4x1JUsVV43UUNCwKGtgxe7xdnJhRPppADK1dkN
	rabttgCFQsuAv0rzVIhkjEMc/fZOXU54Wn3FKZ5duQPXPfDiOu7Oms7Y6RzYg2h1K2IV
	KP7tA/TEbmsg6PUNp8DBtwIMoX47HXNku4y3Y=
Received: by 10.204.74.85 with SMTP id t21mr7164267bkj.128.1302011113015;
	Tue, 05 Apr 2011 06:45:13 -0700 (PDT)
Received: from debian.x201.phnet (gprs47.swisscom-mobile.ch [193.247.250.47])
	by mx.google.com with ESMTPS id b6sm3766014bkb.22.2011.04.05.06.45.11
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 05 Apr 2011 06:45:11 -0700 (PDT)
Message-ID: <4D9B1CD9.7060002@gmail.com>
Date: Tue, 05 Apr 2011 15:44:57 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110402 Iceowl/1.0b2 Icedove/3.1.9
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <4D9B117C.6020000@redepontocerto.com.br>
In-Reply-To: <4D9B117C.6020000@redepontocerto.com.br>
X-Enigmail-Version: 1.1.2
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enigB1626AC73DA8BF8C8D8B0B0B"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
Subject: Re: Detect the motherboard model or especifc device in GRUB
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
X-List-Received-Date: Tue, 05 Apr 2011 13:45:21 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enigB1626AC73DA8BF8C8D8B0B0B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 05.04.2011 14:56, gilson.santos@redepontocerto.com.br wrote:
>
> Hy i have a question,
>
> its possible execute a bash script on grub commando line? (option "c"
> on grub), to be more especificle a have two motherboards and i need to
> detect her before the kernel is loaded,
>
> the bash script for example verify with "lspci" and make a "choice" in
> to menu.lst, and booting the kernel for especificle hardware
>
menu.lst and grub-legacy aren't supported anymore. Switch to GRUB2
>
> regards
>
>
>
> tks sorry for my poor english
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


--=20
Regards
Vladimir '=CF=86-coder/phcoder' Serbinenko



--------------enigB1626AC73DA8BF8C8D8B0B0B
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.11 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAk2bHN8ACgkQNak7dOguQgkr8AEAviPlK1FnDcF986oYIvzfzDfQ
qUr/mqsnYtnp6hiJ8iIA/1KcGts2vmZD+VlhpyG60LwOEKGA5IaHoiBoz/TlByFY
=Lbi6
-----END PGP SIGNATURE-----

--------------enigB1626AC73DA8BF8C8D8B0B0B--

