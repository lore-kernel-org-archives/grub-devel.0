Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Leaui-0001eg-BM
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2009 15:08:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Leaug-0001cN-GW
	for grub-devel@gnu.org; Tue, 03 Mar 2009 15:08:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Leauf-0001bA-KW
	for grub-devel@gnu.org; Tue, 03 Mar 2009 15:08:26 -0500
Received: from [199.232.76.173] (port=37297 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Leauf-0001b0-Gc
	for grub-devel@gnu.org; Tue, 03 Mar 2009 15:08:25 -0500
Received: from ironport-smtp02.maxnet.net.nz ([123.100.71.102]:12480)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1Leaue-0007FO-WD
	for grub-devel@gnu.org; Tue, 03 Mar 2009 15:08:25 -0500
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: ApoEAP8crUnAqAJa/2dsb2JhbADYI4QGBg
X-IronPort-AV: E=Sophos;i="4.38,297,1233486000"; d="scan'208";a="114624095"
Received: from smtp02.maxnet.net.nz ([123.100.71.111])
	by ironport-smtp02.maxnet.net.nz with ESMTP; 04 Mar 2009 09:04:16 +1300
Received: from [192.168.2.90] (121-73-135-210.cable.telstraclear.net
	[121.73.135.210])
	by smtp02.maxnet.net.nz (Postfix) with ESMTPA id CE1816BD7C
	for <grub-devel@gnu.org>; Wed,  4 Mar 2009 09:04:16 +1300 (NZDT)
From: "Centurion Computer Technology (2005) Ltd" <daniel@centurion.net.nz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Wed, 04 Mar 2009 09:04:16 +1300
Message-Id: <1236110656.5292.171.camel@localhost.localdomain>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Detection and installation of Grub on Raid1 disks.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Mar 2009 20:08:26 -0000

Hi,

I've just tried installing debian lenny on Raid1 with Grub2 for boot.

The disks are raided using the command to create the raid:
mdadm -C /dev/md/d0 -ap2 -l1 /dev/sda /dev/sdb

I've tried both the lenny v1.96+20080724-16 and experimental v196
+20081201-1 on x86

I can't get grub-install to work (fails with grub setup), and grub-probe
only works properly for the symlink /dev/md_d0p1 not the /dev/md/d0p1

If I run grub-emu everything I can acess the raid disks and partions
fine using the (md0) and (md0,n) fine, but I obviously can't install
from there like I used to do from grub-legacy  (I found it to be the
most reliable way of installing grub legacy anyway).

Has anything chaged since the december build that may have fixed this?

If not, I'll pull the latest svn and have a hack and see if I can solve
this.

Thanks,
 
-- 
Daniel Reurich

Centurion Computer Technology (2005) Limited.
Ph: 021 797 722



