Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0Yoq-0006j9-Dm
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 06:21:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0Yoj-0006hO-KV
	for grub-devel@gnu.org; Sun, 03 May 2009 06:21:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0Yog-0006gc-0g
	for grub-devel@gnu.org; Sun, 03 May 2009 06:21:03 -0400
Received: from [199.232.76.173] (port=40201 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0Yoe-0006gI-Ju
	for grub-devel@gnu.org; Sun, 03 May 2009 06:21:00 -0400
Received: from ironport-smtp01.maxnet.net.nz ([123.100.71.100]:32744)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <daniel@centurion.net.nz>) id 1M0Yoe-00066I-48
	for grub-devel@gnu.org; Sun, 03 May 2009 06:21:00 -0400
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: ApoEAHMM/UnAqAK+/2dsb2JhbADMD4N9BQ
X-IronPort-AV: E=Sophos;i="4.40,285,1238932800"; d="scan'208";a="119958369"
Received: from smtp01.maxnet.net.nz ([123.100.71.110])
	by ironport-smtp01.maxnet.net.nz with ESMTP; 03 May 2009 22:20:54 +1200
Received: from [192.168.2.190] (121-73-135-210.cable.telstraclear.net
	[121.73.135.210])
	by smtp01.maxnet.net.nz (Postfix) with ESMTPA id 7E3B9A3B6F
	for <grub-devel@gnu.org>; Sun,  3 May 2009 22:20:54 +1200 (NZST)
From: Daniel Reurich <daniel@centurion.net.nz>
To: grub-devel@gnu.org
Content-Type: text/plain
Organization: Centurion Computer Technology (2005) Ltd
Date: Sun, 03 May 2009 22:20:52 +1200
Message-Id: <1241346052.4862.43.camel@ezra>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Access to harddisks spread acrross multiple controllers.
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
X-List-Received-Date: Sun, 03 May 2009 10:21:07 -0000

Hi,

I've been discussing the merits, potential implementations and failure
modes of booting from raid 4|5|6 volumes. One of the big complaints is
that bootloaders are limited when using int13h to accessing harddisks
plugged into the controller booting from, making it impossible to
assemble raid 4|5|6 array in this case.

I want to know if this is a limitation imposed on grub2, or is it smart
enough to access the disks on all controllers on the host.


-- 
Daniel Reurich

Centurion Computer Technology (2005) Ltd
Ph 021 797 722



