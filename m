Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1erOcY-00065j-UE
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2018 08:51:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49248)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zator@yandex.ru>) id 1erOcX-00064J-0u
	for grub-devel@gnu.org; Thu, 01 Mar 2018 08:51:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zator@yandex.ru>) id 1erOcW-0003eJ-09
	for grub-devel@gnu.org; Thu, 01 Mar 2018 08:51:41 -0500
Received: from forward101o.mail.yandex.net ([2a02:6b8:0:1a2d::601]:42831)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <zator@yandex.ru>) id 1erOcV-0003a6-Il
	for grub-devel@gnu.org; Thu, 01 Mar 2018 08:51:39 -0500
Received: from mxback13j.mail.yandex.net (mxback13j.mail.yandex.net
	[IPv6:2a02:6b8:0:1619::88])
	by forward101o.mail.yandex.net (Yandex) with ESMTP id 48A311345B50
	for <grub-devel@gnu.org>; Thu,  1 Mar 2018 16:51:35 +0300 (MSK)
Received: from localhost (localhost [::1])
	by mxback13j.mail.yandex.net (nwsmtp/Yandex) with ESMTP id
	yRe5XeYlft-pXtOuLv5; Thu, 01 Mar 2018 16:51:34 +0300
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1519912294; bh=NLPjHcGiW/Zs7WISLI7BpZOS3WwZh1RLrItOA1vHvo0=;
	h=From:To:Subject:Message-Id:Date;
	b=V8CQI5xa5GA0OI1/hf9cdGDWYFI2swoSp6SH/RnXnTOKXrFgSp3f3ygCJaMOVBCQY
	jgGaxTZxLCtQLyPZVygd8mcmCdK+6cUT/INASgtAg8pIz6q2j2fWQ30gIhEvrfSCK+
	UlZ6Burz2Us+iFLaQIJdlZFCH4YRxji9WX7wnFuc=
Authentication-Results: mxback13j.mail.yandex.net;
	dkim=pass header.i=@yandex.ru
Received: by web34o.yandex.ru with HTTP;
	Thu, 01 Mar 2018 16:51:33 +0300
From: Ruslan R. Laishev <zator@yandex.ru>
To: grub-devel@gnu.org
Subject: Put user written module in the GRUB2's tree
MIME-Version: 1.0
Message-Id: <598701519912293@web34o.yandex.ru>
X-Mailer: Yamail [ http://yandex.ru ] 5.0
Date: Thu, 01 Mar 2018 16:51:33 +0300
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a02:6b8:0:1a2d::601
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Mar 2018 13:51:42 -0000

<div>Hi There !</div><div>=C2=A0</div><div>I performs some research and I=
'm need to put my own module into the GRUB2's tree to build/install by GR=
UB's build &amp; install procedure. Is there a short description for newb=
ies ?</div><div>=C2=A0</div><div>=C2=A0</div><div>=C2=A0</div><div>=C2=A0=
</div><div>=C2=A0</div><div>--=C2=A0</div><div>=D0=A1 =D1=83=D0=B2=D0=B0=D0=
=B6=D0=B5=D0=BD=D0=B8=D0=B5=D0=BC,<br />Ruslan R. Laishev</div><div>OpenV=
MS bigot, natural born system/network progger,=C2=A0C contractor.</div><d=
iv>+79013163222</div><div>+79910009922</div><div>=C2=A0</div>

