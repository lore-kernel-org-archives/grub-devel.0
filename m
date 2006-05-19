Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FhCpP-0004Yf-47
	for mharc-grub-devel@gnu.org; Fri, 19 May 2006 17:48:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FhCpN-0004Ya-9d
	for grub-devel@gnu.org; Fri, 19 May 2006 17:48:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FhCpK-0004YL-Ey
	for grub-devel@gnu.org; Fri, 19 May 2006 17:48:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FhCpK-0004YG-8J
	for grub-devel@gnu.org; Fri, 19 May 2006 17:48:06 -0400
Received: from [217.158.120.143] (helo=mail.ukfsn.org)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FhCsi-0000P6-MC
	for grub-devel@gnu.org; Fri, 19 May 2006 17:51:36 -0400
Received: from hardknott.home.whinlatter.ukfsn.org
	(84-45-213-194.no-dns-yet.enta.net [84.45.213.194])
	by mail.ukfsn.org (Postfix) with ESMTP id 91FB7E710B
	for <grub-devel@gnu.org>; Fri, 19 May 2006 22:40:47 +0100 (BST)
Received: from rleigh by hardknott.home.whinlatter.ukfsn.org with local (Exim
	4.62) (envelope-from <rleigh@whinlatter.ukfsn.org>)
	id 1FhCpG-0004Ag-EE
	for grub-devel@gnu.org; Fri, 19 May 2006 22:48:02 +0100
From: Roger Leigh <rleigh@whinlatter.ukfsn.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <7ecfc990605181814t6026d81ex183cf43551ad5647@mail.gmail.com>
	<200605191323.27515.okuji@enbug.org>
Date: Fri, 19 May 2006 22:47:59 +0100
In-Reply-To: <200605191323.27515.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 19 May 2006 13:23:27 +0200")
Message-ID: <87hd3lznxs.fsf@hardknott.home.whinlatter.ukfsn.org>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
Subject: Re: grub-mkimage cannot be found?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 May 2006 21:48:09 -0000

--=-=-=
Content-Transfer-Encoding: quoted-printable

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Friday 19 May 2006 03:14, lee shaver wrote:
>> when I run grub-install(configure with --prefix=3D/usr) on my i386-pc,
>> it report "/usr/sbin/grub-mkimage cannot be found". instead, this file
>> is installed in path "/usr/bin".
>> In the grub-install script:
>>    grub_mkimage=3D$(prefix)/sbin/grub-mkimage
>> but in the files /conf/i386-pc.mk and /conf/i386-pc,rmk:
>>      bin_UTILITY=3Dgrub-mkimage
>>      sbin_UTILITY=3Dgrub-setup....
>> in the files i386-efi.[r]mk, like this.
>
> Thank you for your report. I've fixed it right now.

This also needs fixing up in at least these two places for powerpc.


Regards,
Roger

=2D-=20
Roger Leigh
                Printing on GNU/Linux?  http://gutenprint.sourceforge.net/
                Debian GNU/Linux        http://www.debian.org/
                GPG Public Key: 0x25BFB848.  Please sign and encrypt your m=
ail.

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.3 (GNU/Linux)

iD8DBQFEbj0SVcFcaSW/uEgRAh9mAJ41Klww9S8Zpn8Hum4zYPFVuP5pWQCePTIu
jO6r9Qlfxyjw8R5pDz210UY=
=FNMW
-----END PGP SIGNATURE-----
--=-=-=--


