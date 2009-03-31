Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoZ8d-0001Nm-LQ
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2009 04:16:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoZ8c-0001Nh-E4
	for grub-devel@gnu.org; Tue, 31 Mar 2009 04:16:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoZ8b-0001NV-Pl
	for grub-devel@gnu.org; Tue, 31 Mar 2009 04:16:02 -0400
Received: from [199.232.76.173] (port=57583 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoZ8b-0001NS-NV
	for grub-devel@gnu.org; Tue, 31 Mar 2009 04:16:01 -0400
Received: from mammon.mene.za.net ([78.46.253.195]:37708 helo=mail.mene.za.net)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1LoZ8b-00046O-Ae
	for grub-devel@gnu.org; Tue, 31 Mar 2009 04:16:01 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 1AC3D33A5E4
	for <grub-devel@gnu.org>; Tue, 31 Mar 2009 08:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=wr9VxkXTQH+/y
	zyF9xDyK0TOeKM=; b=GfcISLuaTQA9ykA09Xy+Io0H5qaakMLjYZdrwyTovabev
	zVdwsvZJaK7DDYv7Va4KI5YIjEzWOEbbyu4otLsTNOwTNowK652E6koxRFS1CWJS
	/num3kuJFqXg0vNpz4fMaBYkOLQUFUAHswztc4tqODmkzJpuWQuU2iyEL6/4CA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=UvAvZqy
	l782mJqXeka+Bn9nZ6ClQLKbOjbIIyTOhArNGmpoQyIhrWBHTeWx0O5f645CzpO5
	5rk9L6UlPO78gQ23Gqcep+A4xI6QqUfXzBuLddDG5QUt9P4KVDGyBBAk6K0CIuu5
	cvLx3wcwT2xTqgiE29fR4bgOBVlKZ9OX9fAg=
Received: from molech (bengueladev.com [196.33.159.117])
	by mail.mene.za.net (Postfix) with ESMTPSA id 5C10933A5E1
	for <grub-devel@gnu.org>; Tue, 31 Mar 2009 10:15:58 +0200 (CEST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 31 Mar 2009 10:15:44 +0200
User-Agent: KMail/1.9.10
References: <4b0e68160903291254u26b4dd18g4f974116e97b70c7@mail.gmail.com>
	<200903310945.56576.michael@gorven.za.net>
	<49D1CB39.2080309@gmail.com>
In-Reply-To: <49D1CB39.2080309@gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart2242489.ktWq8eNg4x";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200903311015.52766.michael@gorven.za.net>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Current state of grub2 encryption support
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
X-List-Received-Date: Tue, 31 Mar 2009 08:16:02 -0000

--nextPart2242489.ktWq8eNg4x
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Tuesday 31 March 2009 09:50:17 phcoder wrote:
> Michael Gorven wrote:
> > On Tuesday 31 March 2009 04:48:02 steve wrote:
> >> Update, i was able to get the right modules to load into a core.img by
> >> making the encrypted partition start at 1mb instead of 32.5kb, the
> >> modules loaded into core.img were:
> >
> > Nice! I briefly looked at getting everything into core.img, but it seem=
ed
> > impossible. That's a nice solution though.
>
> How big is the smallest core.img you could get? Have you tried applying
> my bootmove patch?

I don't know about your bootmove patch. What does it do and where can I fin=
d=20
it?

Michael

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--nextPart2242489.ktWq8eNg4x
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBJ0dE4O9SWvWYS/oURAjB+AKCh4MByG8QUl5jxAvYV4Cz5egKvGQCfVxti
hjx0WiISXaze3/y+mLrSI8g=
=Ye2i
-----END PGP SIGNATURE-----

--nextPart2242489.ktWq8eNg4x--


