Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OvlJ0-0002fd-CX
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2010 02:17:18 -0400
Received: from [140.186.70.92] (port=45000 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OvlIw-0002eR-T6
	for grub-devel@gnu.org; Wed, 15 Sep 2010 02:17:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <idv1985@mail.ru>) id 1OvlIv-0002z3-R5
	for grub-devel@gnu.org; Wed, 15 Sep 2010 02:17:14 -0400
Received: from f189.mail.ru ([217.69.128.136]:38429)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <idv1985@mail.ru>) id 1OvlIv-0002yn-FN
	for grub-devel@gnu.org; Wed, 15 Sep 2010 02:17:13 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail; 
	h=Message-Id:Content-Transfer-Encoding:Content-Type:Reply-To:In-Reply-To:References:Date:Mime-Version:Subject:To:From;
	bh=l4vP6n6RAhyYw0JAds/saIb+5KAB59eXT+6/Idx5MpY=; 
	b=lAF3+BOPnQbdas6ANecqrcEWJ5bX2w/gPF1iUTnxc338edp+VCE65dOtIyaVf7quUCHqK4w+sY72ssXwQfOUGcdwLe0ExG3b7IyUXA929O0OBJmDB/LMHMdniA58PBeh;
Received: from mail by f189.mail.ru with local id 1OvlIs-0003Qz-00
	for grub-devel@gnu.org; Wed, 15 Sep 2010 10:17:10 +0400
Received: from [109.188.35.199] by win.mail.ru with HTTP;
	Wed, 15 Sep 2010 10:17:10 +0400
From: =?koi8-r?Q?=E4=CD=C9=D4=D2=C9=CA_=E9=CC=D8=C9=CE?= <idv1985@mail.ru>
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0
X-Mailer: mPOP Web-Mail 2.19
X-Originating-IP: [109.188.35.199]
Date: Wed, 15 Sep 2010 10:17:10 +0400
References: <20100914221507.5af5666a@gmail.com>
In-Reply-To: <20100914221507.5af5666a@gmail.com>
Content-Type: text/plain; charset=koi8-r
Content-Transfer-Encoding: 8bit
Message-Id: <E1OvlIs-0003Qz-00.idv1985-mail-ru@f189.mail.ru>
X-Spam: Not detected
X-Mras: Ok
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-install on unmounted partitions
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Sep 2010 06:17:16 -0000

If you are talking about grub2 (not legacy)

Yes, usually disk must be mounted because grub-install copies grub files to --root-directory
for example grub-install --root-directory=/mnt /dev/sdb will copy grub files to /mnt/boot/grub and install grub to /dev/sdb (if /dev/sdb1 is mounted on /mnt)

You can also not use grub-install and use grub-mkimage to create core.img and then use grub-setup to write boot sector and then manually copy files to prefix dir.

If you are talking abount grub-legacy, then i never used grub-install and manualy copied files and:
grub> root (hd0,1)
grub> setup (hd0)
grub> quit

I assume you can do this (and grub-install) on mounted partition too.

