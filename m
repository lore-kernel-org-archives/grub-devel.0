Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YnfDI-0002yZ-Gs
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2015 23:32:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55421)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YnfDG-0002uO-H3
	for grub-devel@gnu.org; Wed, 29 Apr 2015 23:32:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YnfDB-0003IV-K1
	for grub-devel@gnu.org; Wed, 29 Apr 2015 23:32:34 -0400
Received: from mail-lb0-x231.google.com ([2a00:1450:4010:c04::231]:33835)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YnfDB-0003IK-D7
	for grub-devel@gnu.org; Wed, 29 Apr 2015 23:32:29 -0400
Received: by lbcga7 with SMTP id ga7so34849232lbc.1
	for <grub-devel@gnu.org>; Wed, 29 Apr 2015 20:32:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=joGyuk5XJfIYf9BFWjLQtoLJqcp0fUeo+iRFu6p5Nfs=;
	b=nExaTXKMg9r6jwxwB3bBlpm4N5xXU0V7aj8OcWbYLs7U7L0uYqmEPiRHVdifCIoCwz
	Sza3citrf9+W+LkbJj6BaRCsqTzswQ9h2RUYOjF2+N2nCybfo6RhRvnbm+2HRHTwr+vc
	QMPTOlnwPGDrbjWJHftjp8YI+z2xEGowJUxkFndN4yaCoKuTtj2MIc3rQaV5EWqxjvdr
	K6clL4mkCk5oEVoPE2FlVXC4XAffEVKzpI5wcEKWqbXAuwfdSr8duDq6uiPuH+/D7uUp
	hs+n48TtUH/UesKDzu9pKLtmWCiWNDKL4h25IUqaZNaluaIw6a0imPmZRfYa8vJSPlTL
	zdUQ==
X-Received: by 10.112.204.199 with SMTP id la7mr1871148lbc.114.1430364748546; 
	Wed, 29 Apr 2015 20:32:28 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	wh9sm226098lbb.45.2015.04.29.20.32.26
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 29 Apr 2015 20:32:27 -0700 (PDT)
Date: Thu, 30 Apr 2015 06:32:25 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>
Subject: Re: [f2fs-dev] [PATCH v2] F2FS support
Message-ID: <20150430063225.6651b203@opensuse.site>
In-Reply-To: <20150429204821.GA8429@jaegeuk-mac02.mot.com>
References: <1427185140-41120-1-git-send-email-jaegeuk@kernel.org>
	<20150403224908.GB25673@jaegeuk-mac02.mot.com>
	<20150429204821.GA8429@jaegeuk-mac02.mot.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::231
Cc: grub-devel@gnu.org, linux-f2fs-devel@lists.sourceforge.net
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
X-List-Received-Date: Thu, 30 Apr 2015 03:32:35 -0000

=D0=92 Wed, 29 Apr 2015 13:48:21 -0700
Jaegeuk Kim <jaegeuk@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Hi folks,
>=20
> Any comments on this patch?
>=20

Sorry, still did not get around, hopefully someone beats me :)

