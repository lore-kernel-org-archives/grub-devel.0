Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bDEv7-0004p7-8l
	for mharc-grub-devel@gnu.org; Wed, 15 Jun 2016 13:48:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ypid@riseup.net>) id 1bDEv0-0004jt-VC
	for grub-devel@gnu.org; Wed, 15 Jun 2016 13:48:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ypid@riseup.net>) id 1bDEuw-0005RT-FT
	for grub-devel@gnu.org; Wed, 15 Jun 2016 13:47:58 -0400
Received: from mx1.riseup.net ([198.252.153.129]:36600)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ypid@riseup.net>) id 1bDEuw-0005Qu-4E
	for grub-devel@gnu.org; Wed, 15 Jun 2016 13:47:54 -0400
Received: from cotinga.riseup.net (unknown [10.0.1.164])
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
	(Client CN "*.riseup.net",
	Issuer "COMODO RSA Domain Validation Secure Server CA" (verified OK))
	by mx1.riseup.net (Postfix) with ESMTPS id A4D8C1A3A6C
	for <grub-devel@gnu.org>; Wed, 15 Jun 2016 17:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=riseup.net; s=squak;
	t=1466012872; bh=X66AJz8rISFXbwXr01zRHld0TJR2ZA/iulB3hwq53GM=;
	h=Subject:To:References:From:Date:In-Reply-To:From;
	b=UkMioQPsczVXlb1Q4bycJ2rBrledlLE9mg0yGAlUd6bCJ4i5YykAGBj+DXueU+gUW
	a1XFekgaAdwoYNrIb/i3IBnAtx/syId5LmlXjI/r3YWnJuSuiHtn2i9hXCx17ssSKe
	TnSxUBnf2zAJjDmf7qh0jQAx3e/RVkTS1mz85LmI=
Received: from [127.0.0.1] (localhost [127.0.0.1]) (Authenticated sender: ypid)
	with ESMTPSA id 2B4DB40304
Subject: Re: GRUB open LUKS with image hdd ESXi. It is possible?
To: grub-devel@gnu.org
References: <1465937042.655094749@f389.i.mail.ru>
From: Robin Schneider <ypid@riseup.net>
Message-ID: <57e89153-5bc3-a119-6a0a-8520c86760f8@riseup.net>
Date: Wed, 15 Jun 2016 19:47:52 +0200
MIME-Version: 1.0
In-Reply-To: <1465937042.655094749@f389.i.mail.ru>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 198.252.153.129
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Jun 2016 17:48:03 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA512

On 14.06.2016 22:44, ??????? ??????? wrote:
>=20
> Hello. Prompt please, whether it is possible to do using the grub? I co=
pied
> the hdd in the partition command: "dd if=3D/dev/sdb of=3D/dev/sda2" Can=
 grub
> open /dev/sda2 as a separate device with its partitions and transfer
> control back. For example how can "kpartx". The general problem is this=
: I
> want to make ESXi on LUKS encrypted partition. ESXi loader does not sup=
port
> luks-encrypted. So I want to keep installed ESXi on luks encrypted
> partition. I want to grub opened luks encrypted partition and boot ESXi
> from there. ESXi uses multiple partitions for their work. Tell me, is i=
t
> possible? If it is possible that for this to be done? Thank you!


Hi.

I am not directly involved in the GRUB project but I think I might be abl=
e to
contribute something to your question.
About the first part. I have no idea if GRUB can natively handle a partit=
ion
which also starts with a partition table and use the inner partition. I g=
uess
the easiest way to do this would be to just fake the outer partition to
include the partitions of /dev/sda2 or to specify the partition start and=
 end
somehow.

Anyway. Your main question seems to be how to run ESXi (proprietary hyper=
visor
by VMware) and potentially the data stores of it (where VMs images are st=
ored)
on a LUKS encrypted block device. To summarize, you intent to use GRUBs b=
lock
device encryption support to transparently handle the encryption/decrypti=
on of
/dev/sda2. As far as I understand it, GRUB would be able to decrypt/mount=
 a
partition in /dev/sda2 and load (to RAM) what ever executable is laying a=
round
there. The thing is that the next step would be to hand complete control =
over
to this loaded executable. At this point, GRUB is not running anymore and=
 the
ESXi kernel will be booting on the machine. Then, ESXi will try to find i=
t=91s
OS partition(s) (which will probably fail since it is encrypted).
So in short. What you have been asking is not possible with GRUB.
What might be possible in case you really want to use ESXi would be kind =
of
the [Blue Pill][1] approach. So you would start a small hypervisor before=
 ESXi
which does the encryption/decryption and then in that hypervisor start ES=
Xi as
its guest VM. I have never worked with nested virtualization but that cou=
ld be
interesting to see if that would work.

Now, having all that said. I guess you just want a encrypted hypervisor p=
lus
VMs. In that case just drop ESXi and use a hypervisor solution which supp=
orts
encryption out-of-the box. For example KVM with libvirt or Xen. In both c=
ases,
you would be able to setup FDE easily.
You could also do the encryption in ESXi guests themselves. I am not sure=
 but
maybe ESXi also supports some kind of encryption, at least I haven=92t se=
en such
feature yet. But I am quite sure that would not include the complete syst=
em.

[1]: https://en.wikipedia.org/wiki/Blue_Pill_%28software%29

- --=20
Live long and prosper
Robin `ypid` Schneider
-----BEGIN PGP SIGNATURE-----

iQIcBAEBCgAGBQJXYZTIAAoJEIb9mAu/GkD4WAAQAIZCUVjKiZSgGgCrZZXq9rw2
3Y74+rq8iFTFl8rW5pXbMaG34h8/69MJBOZZnUt4QBVgNkE7bbYf9JxFjap/1PfR
UbmUr/KlTOX0xEpig7zJOXkyohykE0X++wp7aytTzICFeyaiD7y1Md0fthtBuS2r
gFXdFxy3t0FNHGuzGUzG8yG60HygL7lc/Wn+9hmqIIIInD3Nr3UxuXOMaC4thVSb
ulLR3wwNxO/rP2uctnOYV0XRfMUkNpA28Oy02Rlen27QN3eNz8XE4Wt6BJxYLW5a
FfwXiNUdNxazyUZc3t/eUSnsx7ukCbzR1oxCZrRWJr6MLcmPP/k+Qh4lKtp1qSet
9Uu6biqdidXrgo8v1V+nY4bU8goMl/R2QMQPNBB60A1fexoHBONdl9csAkMgWZyi
Yi/PsaNkq4Ah8yjpRo2FcFpKrM4lnZBeK4eWaeyV/gQ5i7GUodygEb7uEHSrRQJU
JXkViLt3X4s+01aocsg0SbRLAY5nwHo2tG3SVcaSCn46Y4996aKcuVD1dk7mjpxi
U5TjiWXROagC7b7y8psd4DseZSmu5ggo4bWqQdIijuNxRmjdBTXmLn6Expt+AogA
xl916DBVSevQsLQD8Cj9OXJxBbmzEq/G4MJ7fbaKRrRilzYiKcsH+iuR1QPYTR1J
Ajf7Vt8d0E59aXIfTazY
=3DnQSV
-----END PGP SIGNATURE-----

