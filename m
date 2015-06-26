Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z8Omq-0002eO-Ob
	for mharc-grub-devel@gnu.org; Fri, 26 Jun 2015 04:15:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43232)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z8Oml-0002eA-AV
	for grub-devel@gnu.org; Fri, 26 Jun 2015 04:14:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z8Ome-0004nB-BE
	for grub-devel@gnu.org; Fri, 26 Jun 2015 04:14:55 -0400
Received: from mail-lb0-x230.google.com ([2a00:1450:4010:c04::230]:36123)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Z8Ome-0004mk-4C
	for grub-devel@gnu.org; Fri, 26 Jun 2015 04:14:48 -0400
Received: by lbbpo10 with SMTP id po10so59802891lbb.3
	for <grub-devel@gnu.org>; Fri, 26 Jun 2015 01:14:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=+O8swxsnPmpuGbIRSWx6r/zVbWsJv+/Irbtdd4DUgcQ=;
	b=hkv8bW0jRExm3K33oP2SUXtXUh6ZqcwblXiLPGeIcgSL85n9daSTVekxZ36w2NZGXK
	uVCCVuugLCl/BlOjWCbiok13283GNl7h2e9riE8qLqaS5bC/yLPtRLj4J7qNZoYy6Dur
	EXE8hQr3qLCbxMTSF+gjZdcUYzOOxoqlmc05fMfV6uyExTLU+bNBarHquScvqa/Eoa7Z
	eegEg2PZ9vRoqnrn1n8S+VMpuHmggHap8qPyYdxExVXwtAWikVU2XN0eUfNosgCCYKk+
	kBiAfLAJ4yXEY28fYdu51cqy7UeLdUN8obKpBqXujwn6FGwjn1NpYL+Gn4uX6q+4aYLt
	V3Vw==
X-Received: by 10.112.204.199 with SMTP id la7mr410448lbc.114.1435306487422;
	Fri, 26 Jun 2015 01:14:47 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	xf5sm7921350lbb.7.2015.06.26.01.14.46
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 26 Jun 2015 01:14:46 -0700 (PDT)
Date: Fri, 26 Jun 2015 11:14:46 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Theodore Christophe <mission_theodore@hotmail.com>
Subject: Re: grub2 and touch screen
Message-ID: <20150626111446.04b9ebe9@opensuse.site>
In-Reply-To: <BLU437-SMTP62F8809585FEC0CF717EB8F6AF0@phx.gbl>
References: <BLU437-SMTP62F8809585FEC0CF717EB8F6AF0@phx.gbl>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.28; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::230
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
X-List-Received-Date: Fri, 26 Jun 2015 08:14:59 -0000

=D0=92 Wed, 24 Jun 2015 14:06:42 +0200
Theodore Christophe <mission_theodore@hotmail.com> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:

> hello all,
>=20
> First of all, thank-you for your works.
>=20
> I have installed Fedora21 on my laptop (Medion all in one) with dual=20
> boot, and every-thing is working fine.
> Grub2 give me the choice between win8.1 and FC21, and other rescue.
>=20
> BUT when I use my laptop as touch pad (by removing the screen), with no=20
> keyboard, I could not select the boot I want to use. Fedora is the=20
> default and the touch screen is working fine after.
>=20
> Do you think that grub can manage the touch screen (something like two=20
> button win81 and FC21) ?
>=20

Somebody would need to write driver for it (assuming it is technically
possible in firmware at all). I think I have seen reports that using
hardware buttons worked for selecting menu entries, but it may be
hardware dependent.

As Michael, I think adding support for hardware buttons looks more
promising.

