Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KnqdR-0007g7-TR
	for mharc-grub-devel@gnu.org; Thu, 09 Oct 2008 04:12:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KnqdP-0007bG-6c
	for grub-devel@gnu.org; Thu, 09 Oct 2008 04:12:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KnqdO-0007ZL-3T
	for grub-devel@gnu.org; Thu, 09 Oct 2008 04:12:34 -0400
Received: from [199.232.76.173] (port=37976 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KnqdN-0007Z9-TZ
	for grub-devel@gnu.org; Thu, 09 Oct 2008 04:12:33 -0400
Received: from mx20.gnu.org ([199.232.41.8]:25044)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <mangoo@wpkg.org>) id 1KnqdN-00037D-FO
	for grub-devel@gnu.org; Thu, 09 Oct 2008 04:12:33 -0400
Received: from mx03.syneticon.net ([87.79.32.166])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mangoo@wpkg.org>) id 1KnqdM-0000l4-Jb
	for grub-devel@gnu.org; Thu, 09 Oct 2008 04:12:32 -0400
Received: from localhost (filter1.syneticon.net [192.168.113.3])
	by mx03.syneticon.net (Postfix) with ESMTP id 445519369
	for <grub-devel@gnu.org>; Thu,  9 Oct 2008 10:12:32 +0200 (CEST)
X-Virus-Scanned: amavisd-new at mx03.syneticon.net
Received: from mx03.syneticon.net ([192.168.113.4])
	by localhost (mx03.syneticon.net [192.168.113.3]) (amavisd-new,
	port 10025) with ESMTP id bj8pbGzGsmoO for <grub-devel@gnu.org>;
	Thu,  9 Oct 2008 10:12:27 +0200 (CEST)
Received: from [192.168.10.145] (koln-4db48193.pool.einsundeins.de
	[77.180.129.147]) by mx03.syneticon.net (Postfix) with ESMTP
	for <grub-devel@gnu.org>; Thu,  9 Oct 2008 10:12:27 +0200 (CEST)
Message-ID: <48EDBCEA.6020507@wpkg.org>
Date: Thu, 09 Oct 2008 10:12:26 +0200
From: Tomasz Chmielewski <mangoo@wpkg.org>
User-Agent: Thunderbird 2.0.0.17 (X11/20080929)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: what RAID levels does GRUB2 support?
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
X-List-Received-Date: Thu, 09 Oct 2008 08:12:35 -0000

According to http://grub.enbug.org/LVMandRAID, "GRUB has support for LVM 
and RAID since version 1.95" and "Installing GRUB while /boot is on RAID 
and/or LVM should be straightforward".

However, it doesn't specify what RAID levels are supported.

RAID-1 is certainly supported. What about other RAID levels, like 
RAID-5, RAID-0 or RAID-10?

Will GRUB2 boot a Linux system from such RAID levels without a separate 
/boot partition?


-- 
Tomasz Chmielewski
http://wpkg.org


