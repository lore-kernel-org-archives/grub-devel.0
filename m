Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xpgf5-0007JX-Rm
	for mharc-grub-devel@gnu.org; Sat, 15 Nov 2014 11:57:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41887)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xpgev-00077c-Bt
	for grub-devel@gnu.org; Sat, 15 Nov 2014 11:57:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xpgem-0004Td-81
	for grub-devel@gnu.org; Sat, 15 Nov 2014 11:57:13 -0500
Received: from mail-lb0-x22d.google.com ([2a00:1450:4010:c04::22d]:41123)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xpgel-0004T3-UL
	for grub-devel@gnu.org; Sat, 15 Nov 2014 11:57:04 -0500
Received: by mail-lb0-f173.google.com with SMTP id n15so14401600lbi.18
	for <grub-devel@gnu.org>; Sat, 15 Nov 2014 08:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=wth6JCWwenfpiqe5cM+rZePXRTLlpp70ndE1Kp2sdWU=;
	b=NO5Ee3UCz+H+K6+DN89SvtH4jocZYjZU7vRCh9AwxeAl7xpEnc629fNnS97pe8gtKl
	avngP/mOsf0mtV96qYBu21nR0DyPqJJq6KPL52sBOCZP34+q+3gsW+s1QJpKLJ0LHEEm
	r+ky1oDfgoP5AdUGogqTYZIQi37YmldNQEBGp5/SrnDTvomMKUAPmhRZzCOmAxVAHNII
	QWVRaCiI4untlsfAAU5u29kqhMbtS+fU1uDwTgE/QfnQZj5pWXFh8fOf+7Rw92UzPV5v
	/pTB94/Re9SRBRyV36FrbRivrnNxFP2iSyR/6UAuBaFldj1ku+ON/zDVl543LjjQ/acW
	rNSg==
X-Received: by 10.112.137.39 with SMTP id qf7mr14623333lbb.47.1416070622752;
	Sat, 15 Nov 2014 08:57:02 -0800 (PST)
Received: from opensuse.site (ppp91-76-139-38.pppoe.mtu-net.ru. [91.76.139.38])
	by mx.google.com with ESMTPSA id eg2sm9052207lbb.29.2014.11.15.08.57.01
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 15 Nov 2014 08:57:02 -0800 (PST)
Date: Sat, 15 Nov 2014 19:57:00 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Andrzej =?UTF-8?B?R8WCdXN6ecWEc2tp?= <andryej@gmail.com>
Subject: Re: GRUB development
Message-ID: <20141115195700.62330802@opensuse.site>
In-Reply-To: <CAPtMfkqaeUt2-D4V74WSwoyNGz7VfybnY2gN9KBRh2ypFoafKA@mail.gmail.com>
References: <CAPtMfkqaeUt2-D4V74WSwoyNGz7VfybnY2gN9KBRh2ypFoafKA@mail.gmail.com>
X-Mailer: Claws Mail 3.10.1 (GTK+ 2.24.24; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22d
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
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
X-List-Received-Date: Sat, 15 Nov 2014 16:57:22 -0000

=D0=92 Wed, 12 Nov 2014 22:33:59 +0100
Andrzej G=C5=82uszy=C5=84ski <andryej@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:

> Hello,
> i am a student of Theoretical Computer Science at Jagiellonian University
> in Cracow. I'd like to contribute to grub so I want to know what would be
> usefull to the project for the moment and relatively easy for the
> beginer. Looking forward to your reply.
>=20
> Andrzej Gluszynski

To be honest, what is desperately needed is documentation update. It
lags far behind actual code.

