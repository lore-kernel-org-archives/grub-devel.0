Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a9blR-0004kX-3p
	for mharc-grub-devel@gnu.org; Thu, 17 Dec 2015 11:50:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39790)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <toadron@yandex.ru>) id 1a9Z1Y-0007Ww-VT
	for grub-devel@gnu.org; Thu, 17 Dec 2015 08:55:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <toadron@yandex.ru>) id 1a9Z1V-0004fD-01
	for grub-devel@gnu.org; Thu, 17 Dec 2015 08:55:16 -0500
Received: from forward7p.cmail.yandex.net ([87.250.241.192]:44406)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <toadron@yandex.ru>) id 1a9Z1U-0004dj-NR
	for grub-devel@gnu.org; Thu, 17 Dec 2015 08:55:12 -0500
Received: from web21g.yandex.ru (web21g.yandex.ru [95.108.253.230])
	by forward7p.cmail.yandex.net (Yandex) with ESMTP id CB3B8215C4
	for <grub-devel@gnu.org>; Thu, 17 Dec 2015 16:55:08 +0300 (MSK)
Received: from 127.0.0.1 (localhost [127.0.0.1])
	by web21g.yandex.ru (Yandex) with ESMTP id 6225DCC226F;
	Thu, 17 Dec 2015 16:55:08 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1450360508; bh=s+2k8ppj4p0g3FsVyDxNAkSVzi63+y4Vw6tfyxbezB0=;
	h=From:To:Subject:Date;
	b=JMPd3E3Btl+1sfZObYO7BHzFbwO82JoOi3xU89FGvshw7JNrMakeKkUO/7SujRuUu
	Eyj6ItXyQvZVlSiY3d977syB/TKJc+HPBbe5JQk5Pz0hAO3pmYCjqV9EfiVBhvTMTZ
	mkQIHSI7IVL/7gc+ylVz58kmZawRCHdq6mBCdUOk=
Received: by web21g.yandex.ru with HTTP;
	Thu, 17 Dec 2015 16:55:08 +0300
From: Empty Empty <toadron@yandex.ru>
To: grub-devel@gnu.org
Subject: A strange situation in the Git
MIME-Version: 1.0
Message-Id: <2551361450360508@web21g.yandex.ru>
X-Mailer: Yamail [ http://yandex.ru ] 5.0
Date: Thu, 17 Dec 2015 16:55:08 +0300
Content-Type: text/html; charset=koi8-r
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 87.250.241.192
X-Mailman-Approved-At: Thu, 17 Dec 2015 11:50:47 -0500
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
X-List-Received-Date: Thu, 17 Dec 2015 13:55:18 -0000

<div>I decided to ask information about the vulnerability, "Back to 28"=9A=
and learned that the bug is fixed by a hash number:=9A<span>451d80e52d851=
432e109771bb8febafca7a5f1f2</span></div><div><a href=3D"http://git.savann=
ah.gnu.org/cgit/grub.git/commit/?id=3D451d80e52d851432e109771bb8febafca7a=
5f1f2">http://git.savannah.gnu.org/cgit/grub.git/commit/?id=3D451d80e52d8=
51432e109771bb8febafca7a5f1f2</a>=9ABut an error on this page, which is n=
ot so !?</div>

