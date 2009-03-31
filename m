Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LoYfo-0004Ym-5z
	for mharc-grub-devel@gnu.org; Tue, 31 Mar 2009 03:46:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LoYfl-0004Yh-Fv
	for grub-devel@gnu.org; Tue, 31 Mar 2009 03:46:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LoYfi-0004YN-EY
	for grub-devel@gnu.org; Tue, 31 Mar 2009 03:46:12 -0400
Received: from [199.232.76.173] (port=41151 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LoYfi-0004YK-Ab
	for grub-devel@gnu.org; Tue, 31 Mar 2009 03:46:10 -0400
Received: from mx20.gnu.org ([199.232.41.8]:20306)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <michael@gorven.za.net>)
	id 1LoYfh-0000oy-Qx
	for grub-devel@gnu.org; Tue, 31 Mar 2009 03:46:09 -0400
Received: from mammon.mene.za.net ([78.46.253.195] helo=mail.mene.za.net)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <michael@gorven.za.net>) id 1LoYfg-0001SN-QG
	for grub-devel@gnu.org; Tue, 31 Mar 2009 03:46:09 -0400
Received: from mail.mene.za.net (localhost [127.0.0.1])
	by mail.mene.za.net (Postfix) with ESMTP id 6BC8833A5E4
	for <grub-devel@gnu.org>; Tue, 31 Mar 2009 07:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=gorven.za.net; h=from:to
	:subject:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; s=alpha; bh=TaTUZ1qkrtDoZ
	JCs3UF6zSm/Qg0=; b=jr4bSOds67rKeWlV/EcIhWhEPfoSX81iqcbLkI99sqv7d
	uIZSydyq+h5FwLVruo/g7rvvuRrYi3UggfCJfzd5kwvRIuvCOUTxd0XLT3bv613C
	z/Z3oKSVlC1eUvrUlHV6lXSXtMZ9/61O0pjvZYzjx/uVFL2NrQy3BoMhQz3vqE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gorven.za.net; h=from:to:subject
	:date:references:in-reply-to:mime-version:content-type
	:content-transfer-encoding:message-id; q=dns; s=alpha; b=zqHmXx1
	vDlkC0PVNgmq+OVgCPju5ZJReswtG0rvCwCt5Ad45fwQnE8a0UKycYcSmvW4H3Jl
	4PZYO0+G5FE24Ih0EBSw40/HPlRDGBqQPMrv45I9dznl704y6AiwzQAoO3CI1Cz8
	E+Ypl57EfocfrV9lO+9BsOfVcDkRcXLlbTlE=
Received: from molech (bengueladev.com [196.33.159.117])
	by mail.mene.za.net (Postfix) with ESMTPSA id 893AE33A5AE
	for <grub-devel@gnu.org>; Tue, 31 Mar 2009 09:46:03 +0200 (CEST)
From: Michael Gorven <michael@gorven.za.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 31 Mar 2009 09:45:48 +0200
User-Agent: KMail/1.9.10
References: <4b0e68160903291254u26b4dd18g4f974116e97b70c7@mail.gmail.com>
	<200903301306.42256.michael@gorven.za.net>
	<4b0e68160903301948o38e0b836q7a626dd9d3d6ac33@mail.gmail.com>
In-Reply-To: <4b0e68160903301948o38e0b836q7a626dd9d3d6ac33@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="nextPart9529721.B2f7FVZmxz";
	protocol="application/pgp-signature"; micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200903310945.56576.michael@gorven.za.net>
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
X-List-Received-Date: Tue, 31 Mar 2009 07:46:14 -0000

--nextPart9529721.B2f7FVZmxz
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Tuesday 31 March 2009 04:48:02 steve wrote:
> Update, i was able to get the right modules to load into a core.img by
> making the encrypted partition start at 1mb instead of 32.5kb, the modules
> loaded into core.img were:

Nice! I briefly looked at getting everything into core.img, but it seemed=20
impossible. That's a nice solution though.

> At boot, i issue the ls command which causes it to find the luks partition
> and ask for the password, after that point i am able to have it read a
> grub.cfg file from (lk0)/boot/grub/grub.cfg, which then loads the kernel.

I haven't gotten round to trying this, but ideally core.img should be=20
configured to look for the config file on an encrypted partition so that it=
=20
automatically prompts for the password and then loads the menu.

Michael

=2D-=20
http://michael.gorven.za.net
PGP Key ID 6612FE85
S/MIME Key ID AAF09E0E

--nextPart9529721.B2f7FVZmxz
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBJ0co0O9SWvWYS/oURAqZsAJ92Nqo9FOXgo5UAXdtOJymFntZ7sQCfXGoW
SXQHqTSRtv6LcAx9oZOKpCk=
=bu1I
-----END PGP SIGNATURE-----

--nextPart9529721.B2f7FVZmxz--


