Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ov0jO-00032v-44
	for mharc-grub-devel@gnu.org; Tue, 15 Nov 2022 13:32:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <steve@einval.com>) id 1ov0jM-0002yY-EH
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:32:20 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <steve@einval.com>) id 1ov0jJ-0005Ef-HH
 for grub-devel@gnu.org; Tue, 15 Nov 2022 13:32:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=einval.com; 
 s=default;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Subject:Cc:To:From:Date:From:Reply-To:Subject:Content-ID:Content-Description:
 In-Reply-To:References:X-Debbugs-Cc;
 bh=E30dLJbuMkYl3QI9zyGoswjBJ8SvnmyrmLylvt5YUdg=; b=QVP+lVG2rzcfItYaW68b7BU4Wn
 ZMtihkOXXpTwlZore3b0+qJJIyoLyd1OUAQfqg/7jU3MiMHUFRkcNy3vJtr44Xy0RqwDZQhOZyy+I
 I8loheVL7WCfSyLVOtTIIJNqDE0WeVhDTht+UsC0LBHS+VXPo/NcSGyQJfgtjP1YJo1eTfb9b2ElJ
 zU4RbKThQGAY6gZrbxkf2NDtG7CmWJtGpR99f1AWK+tv6z5+VwhCbk1DOBLTsIU1ymv4pwURgopUU
 fTB9YgSMCPic70nGMD8J3RfY7kwb0r8dW2s970LdrlhYhJSN1njgzXGQ408dswK3k4R/QRT2k2Dwc
 SdkaspWg==;
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.92)
 (envelope-from <steve@einval.com>)
 id 1ov0jE-0000Bs-Lx; Tue, 15 Nov 2022 18:32:12 +0000
Received: from steve by tack.einval.org with local (Exim 4.94.2)
 (envelope-from <steve@einval.com>)
 id 1ov0in-00D5K0-CD; Tue, 15 Nov 2022 18:31:45 +0000
Date: Tue, 15 Nov 2022 18:31:45 +0000
From: Steve McIntyre <steve@einval.com>
To: grub-devel@gnu.org
Cc: 1021846@bugs.debian.org, programmer11180@programist.ru,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [programmer11180@programist.ru: Bug#1021846: grub-install is broken
 since 2.06-3: error: unknown filesystem]
Message-ID: <20221115183132.GJ3245702@tack.einval.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-attached: none
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: pass client-ip=93.93.131.118; envelope-from=steve@einval.com;
 helo=cheddar.halon.org.uk
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Nov 2022 18:32:20 -0000

Hi all!

программист некто (in CC) reported this bug a few weeks back in
Debian. Since I applied the bundle of filesystem bounds-checking fixes
a few months back, he can't run grub-install. He's done the work to
determine that the patch that breaks things for him is

2d014248d540c7e087934a94b6e7a2aa7fc2c704 fs/f2fs: Do not read past the end of nat journal entries

The full thread of our discussion is at https://bugs.debian.org/1021846

I don't have any knowledge of f2fs to go any further here. Help please! :-)

----- Forwarded message from программист некто <programmer11180@programist.ru> -----

From: программист некто <programmer11180@programist.ru>
To: submit@bugs.debian.org
Date: Sat, 15 Oct 2022 23:54:36 +0300
Subject: Bug#1021846: grub-install is broken since 2.06-3: error: unknown filesystem
Message-Id: <3168731665867229@wf4nrjvtssjecb53.iva.yp-c.yandex.net>

Package: grub-pc
Version: 2.06-3~deb11u1
Severity: critical

Hello. Since version 2.06-3, grub-install is broken: it fails with "error: unknown filesystem".
I test command /usr/sbin/grub-install -v /dev/sda
in some versions. Results in mail attachments.
Versions older than 2.06-3 works without error (2.06-2 and lower).
Tested versions: 2.04-20, 2.06-1, 2.06-2, 2.06-3~deb10u1, 2.06-3~deb11u1, 2.06-4.

Disk partitions:

# fdisk --list-details
Disk /dev/sda: 29,82 GiB, 32017047552 bytes, 62533296 sectors
Disk model: TS32GSSD370S
Units: sectors of 1 * 512 = 512 bytes
Sector size (logical/physical): 512 bytes / 512 bytes
I/O size (minimum/optimal): 512 bytes / 512 bytes
Disklabel type: dos
Disk identifier: 0xc7177f7e

Device Boot Start End Sectors Id Type Start-C/H/S End-C/H/S Attrs
/dev/sda1 2048 22763519 22761472 83 Linux 4/4/1 1023/254/2
/dev/sda2 * 25866240 62531583 36665344 7 HPFS/ 1023/254/2 1023/254/2 80

$ disktype /dev/sda1
--- /dev/sda1
Block device, size 10.85 GiB (11653873664 bytes)
F2FS file system (version 1.14)

$ disktype /dev/sda2
--- /dev/sda2
Block device, size 17.48 GiB (18772656128 bytes)
NTFS file system
Volume size 17.48 GiB (18772652032 bytes, 36665336 sectors)








----- End forwarded message -----
-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
  Mature Sporty Personal
  More Innovation More Adult
  A Man in Dandism
  Powered Midship Specialty


