Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aO8iF-0001DP-1R
	for mharc-grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57376)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iC-0001CS-Pd
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8iA-0001pI-4f
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:32 -0500
Received: from sub5.mail.dreamhost.com ([208.113.200.129]:54563
	helo=homiemail-a114.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <shea@shealevy.com>) id 1aO8i9-0001pA-UA
	for grub-devel@gnu.org; Tue, 26 Jan 2016 13:51:30 -0500
Received: from homiemail-a114.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a114.g.dreamhost.com (Postfix) with ESMTP id 13533600CF22F;
	Tue, 26 Jan 2016 10:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=shealevy.com; h=from:to:cc
	:subject:date:message-id; s=shealevy.com; bh=QBUVIGu4oIZkWam0319
	FH3eyuVQ=; b=Sw2vGmpYCbCy/P0LixheJU+PPcz6px8kKwnb5JTNOuStwirqjyg
	9j9q9aXbGaxl9DYzj74ibcoZqbduu3tioB7HFWUJMrOwuhSkRyqhIr3y0GeloYuF
	Aq7hPMe9jsmnqn84nsxUPMfpHN7dbu7d7Y4LZ+Sk7ZsjRHcAjjLLYyq0=
Received: from shlevy-laptop.hsd1.nh.comcast.net.
	(c-73-186-74-217.hsd1.nh.comcast.net [73.186.74.217])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-SHA256 (128/128 bits))
	(No client certificate requested)
	(Authenticated sender: shea@shealevy.com)
	by homiemail-a114.g.dreamhost.com (Postfix) with ESMTPSA id
	A16C6600CF22E; Tue, 26 Jan 2016 10:51:28 -0800 (PST)
From: Shea Levy <shea@shealevy.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 0/7] Add driver for android bootimg filesystem
Date: Tue, 26 Jan 2016 13:51:15 -0500
Message-Id: <1453834282-28691-1-git-send-email-shea@shealevy.com>
X-Mailer: git-send-email 2.7.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 208.113.200.129
Cc: Shea Levy <shea@shealevy.com>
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
X-List-Received-Date: Tue, 26 Jan 2016 18:51:33 -0000

Adds support for the android bootimg filesystem [1]. The kernel and, if
present, the ramdisk are made available as regular files.

[1]: https://android.googlesource.com/platform/system/core/+/506d233e7ac8ca4efa80768153d842c296477f99/mkbootimg/bootimg.h

Shea Levy (7):
  Add stub module for android bootimgs
  android_bootimg: Implement dir
  android_bootimg: Implement open
  android_bootimg: Implement close
  android_bootimg: Implement read
  android_bootimg: style fixes
  Add android_bootimg to changelog

 ChangeLog-2015                 |   4 +
 grub-core/Makefile.core.def    |   7 ++
 grub-core/fs/android_bootimg.c | 255 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 266 insertions(+)
 create mode 100644 grub-core/fs/android_bootimg.c

-- 
2.7.0


