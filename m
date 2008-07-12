Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHgZY-00055b-Ie
	for mharc-grub-devel@gnu.org; Sat, 12 Jul 2008 10:59:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHgZX-00055D-7L
	for grub-devel@gnu.org; Sat, 12 Jul 2008 10:59:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHgZV-00054n-QM
	for grub-devel@gnu.org; Sat, 12 Jul 2008 10:59:38 -0400
Received: from [199.232.76.173] (port=58557 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHgZV-00054k-LS
	for grub-devel@gnu.org; Sat, 12 Jul 2008 10:59:37 -0400
Received: from mammon.gorven.za.net ([78.46.253.195]:51762
	helo=mail.gorven.za.net) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1KHgZV-0005DM-2l
	for grub-devel@gnu.org; Sat, 12 Jul 2008 10:59:37 -0400
Received: from mail.gorven.za.net (localhost [127.0.0.1])
	by mail.gorven.za.net (Postfix) with ESMTP id C3B2CA58F
	for <grub-devel@gnu.org>; Sat, 12 Jul 2008 16:59:32 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:message-id
	:content-type:content-transfer-encoding; s=alpha; bh=V8lKAbYWOqK
	PKWzu4wMC155Ou6g=; b=AI+qpuC4LBpv+YXHPPr45iYneykRgudF7K56Orr45fd
	TVYPGUyzdwCmtbyfCu3hSNCjf4ae/8lITJRp6/oHPaCLMK3zc98pAxGytcdYeYpL
	cxMKTo8IiaAlX6hyKbfiHb+sB/W+pp0ikyLgM2kOrAcw5i/euNgGjSlnOrE9Xrdo
	=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:message-id
	:content-type:content-transfer-encoding; q=dns; s=alpha; b=lMmmc
	9ItOlBrBB64mBfwfVmXSZr2oOre1u8bSrGFjFmVuW4MqhoVS4CQ6enpqg63eHnoi
	rfIMJiH4FR5H1pCXTMvjlZLTSIoNTFyQutBKVmG6euMk8M9ycRinoGx/OkxbvqeX
	CBktULb8XuDS+EMGOEAulAzesDrP/hM8jU6om0=
Received: from molech (dsl-244-95-29.telkomadsl.co.za [41.244.95.29])
	by mail.gorven.za.net (Postfix) with ESMTPSA id 1F789A515
	for <grub-devel@gnu.org>; Sat, 12 Jul 2008 16:59:32 +0200 (CEST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 12 Jul 2008 16:59:20 +0200
User-Agent: KMail/1.9.9
References: <200807080732.41009.okuji@enbug.org>
	<200807080824.39567.michael@gorven.za.net>
	<20080712143921.GD25455@thorin>
In-Reply-To: <20080712143921.GD25455@thorin>
MIME-Version: 1.0
Message-Id: <200807121659.25589.michael@gorven.za.net>
Content-Type: multipart/signed; boundary="nextPart3182594.6HhpX4t9Z4";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 1)
Subject: Re: grub to help refund of pre-installations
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
X-List-Received-Date: Sat, 12 Jul 2008 14:59:39 -0000

--nextPart3182594.6HhpX4t9Z4
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Saturday 12 July 2008 16:39:21 Robert Millan wrote:
> On Tue, Jul 08, 2008 at 08:24:33AM +0200, Michael Gorven wrote:
> > On Tuesday 08 July 2008 07:32:40 Yoshinori K. Okuji wrote:
> > > This news, basically, says that my company will provide a solution to
> > > activating pre-installed software in a computer, after entering an
> > > access code with cryptography, using GRUB 2.
> >
> > I have been working on adding support for encrypted partitions to GRUB2.
> > It includes a generic crypto module with numerous ciphers and hashes,
> > which may be useful to you. My patch[1] is still waiting for further
> > review and for some legal issues to be addressed.
>
> I think what Okuji said means merging it in GRUB 2 is not a prerequisite
> for this plan:

I agree. I was just pointing out that my work may be useful and could save =
him=20
some effort. His module could use the ciphers and hashes from my patch=20
instead of reimplementing them again.

Michael

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID D33AEB31

--nextPart3182594.6HhpX4t9Z4
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBIeMbNO9SWvWYS/oURAomaAJ0bSZYANCkhe1eVNPpXey+L2YYI2wCeMmOj
KTDIvxerhB4s4HKSbHXMhuQ=
=apjO
-----END PGP SIGNATURE-----

--nextPart3182594.6HhpX4t9Z4--


