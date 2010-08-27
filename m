Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oon2B-0003yA-Kn
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 20:43:07 -0400
Received: from [140.186.70.92] (port=51400 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oon27-0003xz-RZ
	for grub-devel@gnu.org; Thu, 26 Aug 2010 20:43:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oon26-0006Jl-Nm
	for grub-devel@gnu.org; Thu, 26 Aug 2010 20:43:03 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:49115)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <phcoder@gmail.com>) id 1Oon26-0006Je-Hn
	for grub-devel@gnu.org; Thu, 26 Aug 2010 20:43:02 -0400
Received: by bwz6 with SMTP id 6so1977618bwz.0
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 17:43:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type;
	bh=N9583mUJNM5/9tC2v+/ULsj+wyciZv5vHyF0d+CQtC0=;
	b=Epm+i5jafAN0dCZjUzHsfw3KA3GcNrrpiK6qTwNvxzl529sXpEK5uWIg4ANsiLlYBn
	xRjMHuyZ/akGyUwnQgSGp3oqpT7dyOhCoZI9zFx7EvaXq0Ip+C7noXmo4vYGcxJrZv/n
	LBTBB/O7QPpWaKsxj6T5tlO9fJoM27w32U0Nc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type;
	b=YLWCt4SvqgYe6ENwNubvExy68fnIXT3slNED5jxgo+k7y6d4jXgtbTkCFqrYwGtfiC
	BaxwCpQ99SR8y8CJz1c9uf7+1cFSR0XhLJQR1hzbk+b1TFTvRmj6aO04Tq7pbgdUCh5r
	uI0nX35Q2QLAqHi53EcYclVGKKrulm4TtWuAw=
Received: by 10.204.82.80 with SMTP id a16mr7013203bkl.39.1282869776337;
	Thu, 26 Aug 2010 17:42:56 -0700 (PDT)
Received: from debian.bg45.phnet (gprs07.swisscom-mobile.ch [193.247.250.7])
	by mx.google.com with ESMTPS id 11sm2114601bkj.11.2010.08.26.17.42.53
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 26 Aug 2010 17:42:55 -0700 (PDT)
Message-ID: <4C7709DE.7030602@gmail.com>
Date: Fri, 27 Aug 2010 02:42:06 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.11) Gecko/20100805 Icedove/3.0.6
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFBA@NYCMBX3.winmail.deshaw.com>
In-Reply-To: <D1A3B6E525F5F943AB9D12DED819DD5F013EAFBA@NYCMBX3.winmail.deshaw.com>
X-Enigmail-Version: 1.0.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="------------enig28D29F571B8552FE9146826E"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Problems booting Solaris 10 U8 with GRUB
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
X-List-Received-Date: Fri, 27 Aug 2010 00:43:05 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig28D29F571B8552FE9146826E
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 08/27/2010 02:35 AM, Turner, Ian wrote:
> It looks like the command-line arguments are not getting passed through=
=2E Solaris is looking for an amd64 kernel even though I specified not to=
 on the command line.
>
> Grub configuration:
>
> menuentry "Solaris 10" {
>     set root=3D(pxe)
>     set kernel=3D"/sun/boot/pxefiles/multiboot"
>     set module=3D"/sun/boot/pxefiles/x86.miniroot "
>     echo "Loading ${kernel} ..."
>     multiboot ${kernel} kernel/unix -v -B
>  =20
multiboot ${kernel} ${kernel} kernel/unix -v -B
>     echo "Loading ${module} ..."
>     module ${module}
>  =20
module ${module} ${module}
>     echo "Booting Solaris ..."
>     boot
> }
>
> Grub seems to run fine, but then I get:
>
> Panic: cannot open kernel/amd64/unix
> Press any key to reboot
>
> Note that this works fine using the Sun-provided pxegrub, which is base=
d on 0.9x. Thoughts?
>
> --Ian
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



--------------enig28D29F571B8552FE9146826E
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org/

iF4EAREKAAYFAkx3Cd4ACgkQNak7dOguQgnzIwEArLWrFor8K+serlHm2oQflF1r
KoK+2Z+1cZR08k1i+vMA/A+5PAdvcJVau819BWE7Uy59ZlJykEsoCohn+iF0LOS0
=+LUk
-----END PGP SIGNATURE-----

--------------enig28D29F571B8552FE9146826E--

