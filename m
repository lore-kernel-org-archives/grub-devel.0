Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cjYT3-00047d-C2
	for mharc-grub-devel@gnu.org; Thu, 02 Mar 2017 16:40:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34173)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cjYT1-00047H-9K
	for grub-devel@gnu.org; Thu, 02 Mar 2017 16:40:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cjYT0-0000jg-Ds
	for grub-devel@gnu.org; Thu, 02 Mar 2017 16:40:55 -0500
Received: from mail-oi0-x230.google.com ([2607:f8b0:4003:c06::230]:36589)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1cjYT0-0000hc-3r
	for grub-devel@gnu.org; Thu, 02 Mar 2017 16:40:54 -0500
Received: by mail-oi0-x230.google.com with SMTP id f192so46612718oic.3
	for <grub-devel@gnu.org>; Thu, 02 Mar 2017 13:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:from:date:message-id:subject:to;
	bh=inGb+wv80qfsMc1zNbeEjyCpWFt914ZtTVow7g9a4TY=;
	b=eA5RmLtTPaDY5hN0rX8XfOIu3DUup62c4vgwQPJdr8pRHqujseT6ngPPHVxQLlbAKk
	6C3eXZoNwx/zDtHeI71wkH8zkdubsR4UEz6adHwzJroH9j5MMJKaoLwqcq3GktAmYtGv
	HteVrD5g2soOSX5gbu8xjRi9AoJ9tET5le3bNnCl1ZAo8qe+qEb8ynBIX9zZN3omrWsF
	6gnl+ALdfspQDv5Hk0x3ssqmxGd2d4mYl0U8MKRF+lZUoXeiW+BbrAntc45uTZB498XT
	oPrJ7HBmOWiHvwSqCuC0FFygvTc0/ZsHNUeyFYQiGIn66bORbFLdwi9Zx4eGKRCL2oBr
	InjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=inGb+wv80qfsMc1zNbeEjyCpWFt914ZtTVow7g9a4TY=;
	b=RJTr7Is5enm/G/80CNRWp/SAc8IUd8IZ/NESTlMKXBnKNaMcG6+ZUBds3c3ia+kdrV
	J/PJ9hbzuSbhh4nYUexSvovMPgp+1lqxjSTFcxg2kHUFb/dWt300V4/OqXOwu2BZ3NZY
	1PDnAeDgtrVwpuEnG3jas5J8qZfSuAOT+cHMyjF6WccLVHorKkPl7PIXFQOKXNoYhIc8
	yYB1oU7QCij22AaK7uvAX7F6IH91x2R81Nik5m1/yJKhWdmrQfBBZTTkQZiK3hE8rCJM
	O29WdB20C5YKfes8Q75G+Giw/pnffnQn8P71FxIZInPEGG30RqDQp56y93dlU8LfB0Fx
	BYYw==
X-Gm-Message-State: AMke39kh3x0SCGjr7dooF6wXSVbe/kRs+kwyH6HolgBKe8rTB9etCiK6Q24oDmqRQFkUFqdm0dpj6VZz7zrZMg==
X-Received: by 10.202.117.81 with SMTP id q78mr7266871oic.182.1488490851300;
	Thu, 02 Mar 2017 13:40:51 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.129.16 with HTTP; Thu, 2 Mar 2017 13:40:50 -0800 (PST)
X-Originating-IP: [2604:ba00:2:1:9522:7c06:2385:72ab]
From: Robert LeBlanc <robert@leblancnet.us>
Date: Thu, 2 Mar 2017 14:40:50 -0700
Message-ID: <CAANLjFoVbytniNFJeiA-ujcVdh2+=BbFrZ_ZL7127YiR=Padkg@mail.gmail.com>
Subject: Menu for booting BTRFS snapshots
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::230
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
X-List-Received-Date: Thu, 02 Mar 2017 21:40:56 -0000

I'm trying to add some menuentry items to move between btrfs
snapshots. I've added the following in the non-snapshot
/etc/grub.d/40_custom.

menuentry 'RXE Snapshot' {
       load_env -f /snaps/rxe-boot/grub2/grubenv
       configfile /snaps/rxe-boot/grub2/grub.cfg
}

It loads the config for my RXE snapshot, but in doesn't select the
default menuentry as specified in the snapshot's grubenv. This makes
it so that it won't boot automatically into a snapshot kernel (I
created a 09_header file to add a noop menuentry that tells me I'm
using the RXE snapshot config and that is what is selected). It
doesn't matter if load_env is before or after configfile. Other than
this, it works as expected.

I don't think I can use chainload because it is a 'directory' on the
btrfs file system.

Any ideas on how to accomplish what I want?

Thank you,
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

