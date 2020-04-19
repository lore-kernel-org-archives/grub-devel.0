Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jQGEy-0005ki-7Y
	for mharc-grub-devel@gnu.org; Sun, 19 Apr 2020 16:08:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60638 helo=eggs1p.gnu.org)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <grub@rwx.work>) id 1jQGEw-0005iL-5D
 for grub-devel@gnu.org; Sun, 19 Apr 2020 16:08:30 -0400
Received: from Debian-exim by eggs1p.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <grub@rwx.work>) id 1jQGEv-0000YH-Kb
 for grub-devel@gnu.org; Sun, 19 Apr 2020 16:08:29 -0400
Received: from mout-p-103.mailbox.org ([80.241.56.161]:29136)
 by eggs1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <grub@rwx.work>) id 1jQGEu-0000Tf-J9
 for grub-devel@gnu.org; Sun, 19 Apr 2020 16:08:29 -0400
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:105:465:1:2:0])
 (using TLSv1.2 with cipher ECDHE-RSA-CHACHA20-POLY1305 (256/256 bits))
 (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 49519P0TfFzKmTw
 for <grub-devel@gnu.org>; Sun, 19 Apr 2020 22:08:25 +0200 (CEST)
X-Virus-Scanned: amavisd-new at heinlein-support.de
Received: from smtp2.mailbox.org ([80.241.60.241])
 by spamfilter01.heinlein-hosting.de (spamfilter01.heinlein-hosting.de
 [80.241.56.115]) (amavisd-new, port 10030)
 with ESMTP id ppNB9d-_fnYw for <grub-devel@gnu.org>;
 Sun, 19 Apr 2020 22:08:21 +0200 (CEST)
To: grub-devel@gnu.org
From: Marc Beninca <grub@rwx.work>
Subject: ZSTD support for SquashFS module ?
Message-ID: <98896a8e-9894-c7a5-a52c-6284404ae1af@rwx.work>
Date: Sun, 19 Apr 2020 22:08:19 +0200
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: EFF11168A
X-Rspamd-Score: -3.00 / 15.00 / 15.00
Received-SPF: none client-ip=80.241.56.161; envelope-from=grub@rwx.work;
 helo=mout-p-103.mailbox.org
X-detected-operating-system: by eggs1p.gnu.org: Linux 2.2.x-3.x [generic]
X-Received-From: 80.241.56.161
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 19 Apr 2020 20:08:30 -0000

Hello,

I recently migrated from xz to zstd for my squashfs files,
and from GRUB version 2.02 to version 2.04,
which was the occasion for me to notice that :
– the zstd module has been implemented
   – the btrfs module uses it for zstd compressed volumes
   – but the squash4 module doesn't for zstd compressed images

Is there any plan in the development roadmap to make
squash4 module support zstd compressed squashfs files?

(which would avoid current need to keep extracted vmlinuz/initrd.img files,
in addition to the squashfs system image, to be able to call linux/initrd)

Thank you in advance.

