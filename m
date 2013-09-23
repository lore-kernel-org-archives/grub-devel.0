Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VOBoX-0002hs-GJ
	for mharc-grub-devel@gnu.org; Mon, 23 Sep 2013 15:28:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52352)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOBoQ-0002hg-PM
	for grub-devel@gnu.org; Mon, 23 Sep 2013 15:28:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOBoK-0004uj-RR
	for grub-devel@gnu.org; Mon, 23 Sep 2013 15:28:50 -0400
Received: from mail-ea0-x22e.google.com ([2a00:1450:4013:c01::22e]:33088)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VOBoK-0004uK-KP
	for grub-devel@gnu.org; Mon, 23 Sep 2013 15:28:44 -0400
Received: by mail-ea0-f174.google.com with SMTP id z15so1979344ead.5
	for <grub-devel@gnu.org>; Mon, 23 Sep 2013 12:28:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	bh=uW15epXaP2+pstpOsYl6r6L0m/dJ0V78i24Tt2D+C4Y=;
	b=hOCHmGxqFlK46FJwlMAVHcAA45wDy51c0SB9t2++AilVF4oAQsWFZ4eUdWxKtcmKhw
	MeSv2vTvYQhp6JydIUNxtaaz88epAwfhxTCvEWboeg3BWmCMrJ9xzvHeQpqix5WDeh7Y
	Q3Ec8Sb89KJ8AoreLlj5hmtmn1qC871SdEIXQKcpZAw1h14Paws6mCeCgGVIC3BJR9QO
	DwoHtOu5OhvrTn5NdkMJNSRAgHtsf52WflZCHTgh2RHBV38bl6YJrnhnQHhHAprsqUer
	aZEqtjIp2PhODesB0ol/HoLmwWK92VphBK15clvNsAj6zNblt9LZIw3UgOUkCBip0Pxx
	ZIQg==
X-Received: by 10.14.225.199 with SMTP id z47mr40037079eep.24.1379964523108;
	Mon, 23 Sep 2013 12:28:43 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id h45sm36279348eeg.5.1969.12.31.16.00.00
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 23 Sep 2013 12:28:42 -0700 (PDT)
Message-ID: <52409669.4020804@gmail.com>
Date: Mon, 23 Sep 2013 21:28:41 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130821 Icedove/17.0.8
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
References: <CAPSTsksxvxjfjRNAKRzuEeb534OxyVE77XjEN1pVAh7Q1Ej4gg@mail.gmail.com>
In-Reply-To: <CAPSTsksxvxjfjRNAKRzuEeb534OxyVE77XjEN1pVAh7Q1Ej4gg@mail.gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature";
	boundary="----enig2JDBFGTBFLAKFSJKLMOIE"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c01::22e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Sep 2013 19:28:56 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
------enig2JDBFGTBFLAKFSJKLMOIE
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 23.09.2013 20:59, Beeblebrox wrote:
>>>  This doesn't demonstrate anything else than that you didn't use tool=
s
> correctly. It's:  grub-probe -d /dev/ada0p2
>=20
> Thank you very much - I ran the command you instructed and see that
> the FS is identified correctly.
> $ grub-probe -d /dev/ada0p2
> zfs
>=20
> I cannot, however, boot from grub directly into zfs-root. After the
> grub menu comes up, and I fall to command-prompt, listing the drives
> shows no ZFS paths and the various menu variations I have tried do not
> work.
>=20
> Unfortunately, there is not much accurate documentation for
> FreeBSD+ZFS+grub, and the linux solutions to the problem do not work
> for FreeBSD.
>=20
> The main problem form the grub loader / command line, is that I cannot
> get any code loaded which is located on a ZPOOL:
>=20
> menuentry 'FreeBSD-ZFS' {
>     insmod zfs
>     set root=3D'hd0,gpt2'
>     kfreebsd /boot/loader      }
>=20
> Fails because grub cannot find bootloader and gives "no such file" erro=
r.
> Please let me know what =C4=B1ther info I can provide to debug the prob=
lem.
>=20
Syntax is:
(DISK)/VOLUME@[SNAPSHOT]/FILE
I think it's described somewhere in manual
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20



------enig2JDBFGTBFLAKFSJKLMOIE
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.14 (GNU/Linux)
Comment: Using GnuPG with Icedove - http://www.enigmail.net/

iF4EAREKAAYFAlJAlmkACgkQNak7dOguQglknAD/TqGcXeIB9zrhW8LiPo+bTveo
y1D/Tsz/PKvtnEQdg4wA/1N0q6iNlnC4YZFIB3TfAtIsZW70sQ6fM74WHIHCbdn3
=Hd+X
-----END PGP SIGNATURE-----

------enig2JDBFGTBFLAKFSJKLMOIE--

