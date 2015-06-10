Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z2ljG-0008SS-B1
	for mharc-grub-devel@gnu.org; Wed, 10 Jun 2015 15:32:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54692)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z2ljE-0008SE-AJ
	for grub-devel@gnu.org; Wed, 10 Jun 2015 15:32:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z2ljA-00010U-9l
	for grub-devel@gnu.org; Wed, 10 Jun 2015 15:32:00 -0400
Received: from mail-la0-x242.google.com ([2a00:1450:4010:c03::242]:33745)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z2ljA-0000zv-2x
	for grub-devel@gnu.org; Wed, 10 Jun 2015 15:31:56 -0400
Received: by lamq1 with SMTP id q1so5536374lam.0
	for <grub-devel@gnu.org>; Wed, 10 Jun 2015 12:31:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=JicKeeaA5pqwP9qNVQCBZGrUm8umFC7TkqFyCpmhqhY=;
	b=HLHGW/fRoQHctmG4fLo3ta/Dvq7R9N2GGyFdntqeo2aLUL5h5ofquvtxV3VNKBTiyQ
	Ff36vFfTvA3u7MvdLUjFG2DyxiS2WBkRTCtrflbu2v7Um0e71+27qesiwUTpgv8j8o/P
	8LckqvQur+r0CHJDtDib3Uo/7HKQSYN2nffEHeinZHOxeIEHtTsX59XKKmkyGDnfOZD8
	pgz96aDdeUdzX2j1DoMSt8LOOZaVkIofWToOnOswfFjQYqDWhynIKCURF2wdhMGR0H+I
	es6yEtgIk1/nTj/vplL5sLY911WaflGc18L4X1BCiTKoX19TxkTR25aRbDyy+w/oXt02
	yCyQ==
X-Received: by 10.112.234.163 with SMTP id uf3mr5864604lbc.9.1433964714575;
	Wed, 10 Jun 2015 12:31:54 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	rp10sm2416340lbb.8.2015.06.10.12.31.53
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 10 Jun 2015 12:31:53 -0700 (PDT)
Date: Wed, 10 Jun 2015 22:31:52 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Florian Kaiser <florian_kaiser@genua.de>
Subject: Re: [PATCH] broken ESC navigation if authentication is used
Message-ID: <20150610223152.1c2f2564@opensuse.site>
In-Reply-To: <201506101829.59882.florian_kaiser@genua.de>
References: <201506101829.59882.florian_kaiser@genua.de>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::242
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Wed, 10 Jun 2015 19:32:01 -0000

=D0=92 Wed, 10 Jun 2015 18:29:59 +0200
Florian Kaiser <florian_kaiser@genua.de> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Hi,
>=20
> we are using grub2 with authentication enabled and multiple submenus.
> Unfortunately it is not possible to return to a previous menu with ESC wi=
thout=20
> triggering a superuser password prompt. This is not the desired behavior =
in=20
> my opinion.
> I attached a patch to this email, which removes the password prompt when=
=20
> pressing escape.
>=20

Looks OK; I'm not sure why this was needed in the first place - it does
not look like it is even possible to exit primary menu.=20

Vladimir, OK to commit?

