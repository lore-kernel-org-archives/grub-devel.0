Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TvVju-000634-8a
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2013 11:21:22 -0500
Received: from eggs.gnu.org ([208.118.235.92]:39962)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pullururajasekhar@gmail.com>) id 1TvVjp-0005ze-54
	for grub-devel@gnu.org; Wed, 16 Jan 2013 11:21:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pullururajasekhar@gmail.com>) id 1TvVjl-0005e9-OG
	for grub-devel@gnu.org; Wed, 16 Jan 2013 11:21:17 -0500
Received: from mail-lb0-f173.google.com ([209.85.217.173]:33374)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pullururajasekhar@gmail.com>)
	id 1TvVjf-0005bp-An; Wed, 16 Jan 2013 11:21:07 -0500
Received: by mail-lb0-f173.google.com with SMTP id gf7so302239lbb.32
	for <multiple recipients>; Wed, 16 Jan 2013 08:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:date:message-id:subject:from:to
	:content-type; bh=HJ/XyBGXUOhZt1+W7iNX7OayKLv1TB29w8aDha5I8Ms=;
	b=s5UyT4L5qKDb4cN77RLpXAGDc1fsLBGWowfSuK/KzXFra8uivAkhF+ODHjBqnGBzbB
	yjAq+KNgZ1m1oQlYkLh7GlJeeqInpOXSDMBAQX4uWOMdYgZ+4wvl6PmTPuca5fIvrbXG
	pyY/xzXTPV3B+GdGA94K/uisproCR7EU+0Cf31jnpxsvewVmI6GxO7kgxCZmcCYZVgZL
	SXdCQRsRNRBax4L7pWiLRzEr89UJh5OIlKhQWdIwHYSs2Xb3VLgA7Ah/tAALws25vpX5
	rFY3Zh4PetoAGlArme+WW7kWHJVN5T0mQH3PBD+cSDTbEr+5MaNV1VEixOfPxGHjniZ5
	QlKg==
MIME-Version: 1.0
X-Received: by 10.152.110.18 with SMTP id hw18mr1729078lab.22.1358353265322;
	Wed, 16 Jan 2013 08:21:05 -0800 (PST)
Received: by 10.114.24.129 with HTTP; Wed, 16 Jan 2013 08:21:05 -0800 (PST)
Date: Wed, 16 Jan 2013 21:51:05 +0530
Message-ID: <CAGA5_H6EaJNCi8-GdD15w_rh5SzhUwoappPoye_Rjhok7X_U8A@mail.gmail.com>
Subject: Installing grub onto USB-FDD
From: Rajasekhar Pulluru <pullururajasekhar@gmail.com>
To: grub-devel@gnu.org, help-grub@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.173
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
X-List-Received-Date: Wed, 16 Jan 2013 16:21:20 -0000

Dear All,

Need some help on installing grub 1.99 onto USB stick;

1) I need to install grub onto a USB stick that's detected as a floppy in BIOS.

http://www.gnu.org/software/grub/manual/html_node/Installing-GRUB-using-grub_002dinstall.html
listed below steps to install grub onto USB-FDD disk:

     # losetup /dev/loop0 /dev/sdb1
     # mount /dev/loop0 /mnt/usb
     # grub-install --boot-directory=/mnt/usb/bugbios --force
--allow-floppy /dev/loop0

I am trying to install from netbsd machine. I couldn't find losetup
utility in netbsd.
Is there any other method by which I could install grub onto USB from netbsd.

2) I have a different machine on which USB stick is getting detected
as Mass Storage device.
And I tried to install grub using below steps:

1) fdisk sd0 (created partition 0 and made it active)
2) disklabel sd0 (created partition sd0a)
3) newfs_msdos /dev/rsd0a
4) mount /dev/sd0a /mnt
5) grub-install --no-floppy --boot-directory=/mnt --force /dev/rsd0a

But when I tried to select USB as first boot device in BIOS, I get
blank screen and I don't see grub prompt.
What could be the issue?

And I also get below errors when I don't use --force option in grub-install:
grub-setup: warn: Attempting to install GRUB to a partitionless disk
or to a partition.  This is a BAD idea..
grub-setup: warn: Embedding is not possible.  GRUB can only be
installed in this setup by using blocklists.  However, blocklists are
UNRELIABLE and their use is discouraged..
grub-setup: error: will not proceed with blocklists.
What does the above errors indicate?

Appreciate any pointers/help.

Thanks & Regards,
Rajasekhar

