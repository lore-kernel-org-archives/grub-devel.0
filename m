Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LnpHt-0005tq-0i
	for mharc-grub-devel@gnu.org; Sun, 29 Mar 2009 03:18:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LnpHq-0005rY-Vi
	for grub-devel@gnu.org; Sun, 29 Mar 2009 03:18:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LnpHo-0005nd-0Y
	for grub-devel@gnu.org; Sun, 29 Mar 2009 03:18:29 -0400
Received: from [199.232.76.173] (port=55559 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LnpHn-0005nJ-OP
	for grub-devel@gnu.org; Sun, 29 Mar 2009 03:18:27 -0400
Received: from mx20.gnu.org ([199.232.41.8]:22467)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <michael@gorven.za.net>)
	id 1LnpHn-0004o0-7m
	for grub-devel@gnu.org; Sun, 29 Mar 2009 03:18:27 -0400
Received: from mammon.mene.za.net ([78.46.253.195] helo=mail.mene.za.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1LnpHk-00071T-Bf
	for grub-devel@gnu.org; Sun, 29 Mar 2009 03:18:24 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 2F12533A5E8
	for <grub-devel@gnu.org>; Sun, 29 Mar 2009 07:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=gReBbKcWlhPUx
	TWxC8icQGbSNXI=; b=pq/dF8KLmTz1nx7nCXQmbx3qp+F6v+LvXUOQ8tqch6KNa
	W3VToF8jm0L2ZG/n51iOE/0+wzVxU6XL4qKSrw62NclVvG4sredxE6GAVIe6CHEN
	KRr6x/k+tq78zBh6kcUWVPjKA4tDZsBdg39hSv1krX6p0s24cBhxYfJzFbjLQo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=T8QwOL5
	0OpKM/tJgZAu6Nr9whS0SdU3isy/Xs3QySNsiwvVF0PiNJw4xpoO4nFiJeriJMTn
	npWAmNjnM9CGhGRy6BZuYDC3ApBnQA8eyGDcHr0rEsnEDHOTAbBtjj8bJIsPwo95
	3mXET4Do8xFa3Cxfzh8CumAU4R2I2dfwdejA=
Received: from molech (unknown [41.145.113.191])
	by mail.mene.za.net (Postfix) with ESMTPSA id 4605133A5E6
	for <grub-devel@gnu.org>; Sun, 29 Mar 2009 09:18:19 +0200 (CEST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 29 Mar 2009 09:17:39 +0200
User-Agent: KMail/1.9.10
References: <4b0e68160903281552w7fe1d761oecf885e51f9efe6b@mail.gmail.com>
In-Reply-To: <4b0e68160903281552w7fe1d761oecf885e51f9efe6b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart49544955.qHTWESVVcB";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200903290917.46077.michael@gorven.za.net>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 1)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Sun, 29 Mar 2009 07:18:31 -0000

--nextPart49544955.qHTWESVVcB
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Sunday 29 March 2009 00:52:43 steve wrote:
> I have been following the past conversations about support for cryptoroot
> and LUKS in grub2, concerning various patches and licensing issues, and i
> would like to know what is the current status of the development process?
> Is there a separate development tree i should be pulling the code from for
> testing? Or is support for things like LUKS due to be merged into the main
> tree sometime soon?

I still need to get round to sorting out my copyright assignment and cleani=
ng=20
the code up a bit. In the meantime, I can publish a patch or hg repo if you=
'd=20
like.

Michael

--nextPart49544955.qHTWESVVcB
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBJzyCaO9SWvWYS/oURAvC2AJsHnvopLY1T/nra2FUgf2hgPOryMwCggQGv
XetY9IKce/qDzXpRbRSwmKU=
=dD/b
-----END PGP SIGNATURE-----

--nextPart49544955.qHTWESVVcB--


