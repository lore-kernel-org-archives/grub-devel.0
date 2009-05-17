Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5niG-0002cD-Rw
	for mharc-grub-devel@gnu.org; Sun, 17 May 2009 17:16:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5niE-0002bS-SO
	for grub-devel@gnu.org; Sun, 17 May 2009 17:16:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5niA-0002bG-QO
	for grub-devel@gnu.org; Sun, 17 May 2009 17:16:02 -0400
Received: from [199.232.76.173] (port=33053 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5niA-0002bD-Lg
	for grub-devel@gnu.org; Sun, 17 May 2009 17:15:58 -0400
Received: from elasmtp-kukur.atl.sa.earthlink.net ([209.86.89.65]:47371)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1M5niA-0007aq-Bv
	for grub-devel@gnu.org; Sun, 17 May 2009 17:15:58 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-kukur.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1M5ni9-0002YU-NY
	for grub-devel@gnu.org; Sun, 17 May 2009 17:15:57 -0400
Message-ID: <4A107F87.2020009@earthlink.net>
Date: Sun, 17 May 2009 17:20:07 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: Grub2 Development <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd4851c4ffa132964a5222a674349bd05f6e548b785378294e88350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Still getting segmentation fault!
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
X-List-Received-Date: Sun, 17 May 2009 21:16:03 -0000

root[Y]# grub-install /dev/sda --recheck

/usr/sbin/grub-install: line 307:   478 Segmentation fault 
$grub_setup ${setup_verbose} ${setup_force} --directory=${grubdir} 
--device-map=${device_map} ${install_device}


Daniel provided a backtrace earlier in the "Is this bad?" topic, so do 
you need more to run down the problem?

Thanks,
Pat

-- 
        ---Zenwalk v6.x--Linux 2.6.29---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




