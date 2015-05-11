Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrqxK-0002zR-Hu
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 12:53:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41948)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YrqxE-0002ri-7v
	for grub-devel@gnu.org; Mon, 11 May 2015 12:53:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YrqxD-0008Cs-Cg
	for grub-devel@gnu.org; Mon, 11 May 2015 12:53:20 -0400
Received: from mail-la0-x22e.google.com ([2a00:1450:4010:c03::22e]:35180)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YrqxC-0008C8-Ub
	for grub-devel@gnu.org; Mon, 11 May 2015 12:53:19 -0400
Received: by labbd9 with SMTP id bd9so97765859lab.2
	for <grub-devel@gnu.org>; Mon, 11 May 2015 09:53:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=hX+yfofObEnQaWLyItFQIS0wjNjikSC+46hour2+olU=;
	b=lpNynD+lb9clLRqmRbgyfpElD7KXe4Io4F3kFZbq+0n9S9OMhxFg4nc+GplFAl5PD5
	tJJlpwzv33lkx93w8GECXxaIVRojFeF6edk2aoWcmrifLXCw0oKMIySZJ/HDlnZiH6oj
	7XC1y93efpBB1gRvcptfS9e9Y5V/5tn73bDL+hfqCpTiRei3O+aAcwJnxT8xKbVtJDkt
	EXPPaGzCLOY3HZsRbY6j0TIX8jQgc6/C0CHM9ESjLXBjfCsR1tghOLZOT5ito9N6dogK
	uso31MgXgmOxSVlXOaP4NvyQy7K62ZVK1CtPhGVQiGmGV1wkJYh/wMMW+7s8hf9Ey3uc
	mFww==
X-Received: by 10.152.43.74 with SMTP id u10mr8696185lal.90.1431363197147;
	Mon, 11 May 2015 09:53:17 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	h3sm3159341laf.24.2015.05.11.09.53.15
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 11 May 2015 09:53:16 -0700 (PDT)
Date: Mon, 11 May 2015 19:53:14 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Olaf Hering <olaf@aepfle.de>
Subject: Re: [PATCH] Parse commandline in grub-xen
Message-ID: <20150511195314.0b9ae949@opensuse.site>
In-Reply-To: <20150511121554.GA3180@aepfle.de>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
	<CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
	<20150511115148.GA18883@aepfle.de>
	<20150511150339.3f303f6a@opensuse.site>
	<20150511121554.GA3180@aepfle.de>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22e
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 11 May 2015 16:53:24 -0000

=D0=92 Mon, 11 May 2015 14:15:54 +0200
Olaf Hering <olaf@aepfle.de> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> On Mon, May 11, Andrei Borzenkov wrote:
>=20
> > Either by allowing ${grub.arg.XXX} (not sure if current grammar accepts
> > it) or by adding getarg command, something like
> >=20
> > getarg --name debug --set debug
>=20
> What would such format buy us?

Make it possible for you, as script author, have control over which
arguments and how are used.


