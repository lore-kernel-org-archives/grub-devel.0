Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vuldl-0005l5-27
	for mharc-grub-devel@gnu.org; Sun, 22 Dec 2013 11:12:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42036)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bensberg@justemail.net>) id 1Vuldf-0005kB-Dz
	for grub-devel@gnu.org; Sun, 22 Dec 2013 11:12:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bensberg@justemail.net>) id 1Vuldb-0004U9-0X
	for grub-devel@gnu.org; Sun, 22 Dec 2013 11:12:23 -0500
Received: from out3-smtp.messagingengine.com ([66.111.4.27]:36009)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bensberg@justemail.net>) id 1Vulda-0004Sw-LC
	for grub-devel@gnu.org; Sun, 22 Dec 2013 11:12:18 -0500
Received: from compute5.internal (compute5.nyi.mail.srv.osa [10.202.2.45])
	by gateway1.nyi.mail.srv.osa (Postfix) with ESMTP id 830622097F;
	Sun, 22 Dec 2013 11:12:17 -0500 (EST)
Received: from web6 ([10.202.2.216])
	by compute5.internal (MEProxy); Sun, 22 Dec 2013 11:12:17 -0500
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=justemail.net; h=
	message-id:from:to:cc:mime-version:content-transfer-encoding
	:content-type:in-reply-to:references:subject:date; s=mesmtp; bh=
	FDdve7q3lkuaruMDNNIO91LT1Uk=; b=ntt0p9lOJpNXRSAB7gPHV4tgeY/jF5ZN
	cBqOgS/dwfTpkAydDlD9BIELRTOAD3Uxa4Ot9Msv//Hqwe6QDbnOlndSoPuqht4O
	umvqqMJ9s3fTybkJ/URu8wdqHEHkgF6bBsmfHn8GQeBw3RmFw3s4PGUxgAwb1lhf
	m/GwPgPJb7c=
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=
	messagingengine.com; h=message-id:from:to:cc:mime-version
	:content-transfer-encoding:content-type:in-reply-to:references
	:subject:date; s=smtpout; bh=FDdve7q3lkuaruMDNNIO91LT1Uk=; b=R2F
	VmsXvtzZvYjDF1jZJouKnyQVe9LbAePA+cQGD16IzoZyGtqBgaqNvu87stSt1yTi
	mgT739IIaCQCzE7aCMns+17bowu5zAgKLx4VS+Tt4VusX0CXVLnDeijZAN+nfow4
	qsxRkgrm4Q2b4qc5BcCxsIbBNNK3yk2h1Sxy6gnI=
Received: by web6.nyi.mail.srv.osa (Postfix, from userid 99)
	id 5EA8F2E862A; Sun, 22 Dec 2013 11:12:17 -0500 (EST)
Message-Id: <1387728737.15533.62602621.7861DA9E@webmail.messagingengine.com>
X-Sasl-Enc: JZMmwIaV+gzY7H4j/g15ydzmSyhpLBA+47Xm3C13YUHs 1387728737
From: Benno Schulenberg <bensberg@justemail.net>
To: =?UTF-8?Q?Vladimir=20'=CF=86-coder/phcoder'=20Serbinenko?=
	<phcoder@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
X-Mailer: MessagingEngine.com Webmail Interface - html
In-Reply-To: <52B6EB2C.6060102@gmail.com>
References: <mailman.145169.1387663970.10747.bug-grub@gnu.org>
	<1387665282.17387.62428913.56FD8AA4@webmail.messagingengine.com>
	<52B62A82.1010500@gmail.com> <1387688151.918.19.camel@opensuse.site>
	<52B6CD81.3090807@gmail.com> <1387718646.918.23.camel@opensuse.site>
	<52B6EB2C.6060102@gmail.com>
Subject: Re: please attempt to minimize string changes
Date: Sun, 22 Dec 2013 17:12:17 +0100
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.111.4.27
Cc: Andrey Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Sun, 22 Dec 2013 16:12:28 -0000


On Sun, Dec 22, 2013, at 14:37, Vladimir '=CF=86-coder/phcoder' Serbinenko =
wrote:
> @Benno: does it address your concern?

It does.  Thanks.

Regards,

Benno

--=20
http://www.fastmail.fm - Faster than the air-speed velocity of an
                          unladen european swallow


