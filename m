Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M7UVA-0003zY-I0
	for mharc-grub-devel@gnu.org; Fri, 22 May 2009 09:09:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M7UV3-0003xk-UK
	for grub-devel@gnu.org; Fri, 22 May 2009 09:09:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M7UV0-0003vu-0C
	for grub-devel@gnu.org; Fri, 22 May 2009 09:09:25 -0400
Received: from [199.232.76.173] (port=51435 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M7UUx-0003vV-Iq
	for grub-devel@gnu.org; Fri, 22 May 2009 09:09:20 -0400
Received: from elasmtp-curtail.atl.sa.earthlink.net ([209.86.89.64]:47675)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1M7UUx-0005Db-A9
	for grub-devel@gnu.org; Fri, 22 May 2009 09:09:19 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-curtail.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1M7UUw-0001Xu-Fq
	for grub-devel@gnu.org; Fri, 22 May 2009 09:09:18 -0400
Message-ID: <4A16A51F.8040402@earthlink.net>
Date: Fri, 22 May 2009 09:14:07 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: Grub2 Development <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd480fafde8cfef6ffcbb024e4d998a8d5bea8438e0f32a48e08350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Segmentation fault keeps coming!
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
X-List-Received-Date: Fri, 22 May 2009 13:09:26 -0000

Any hope that this segmentation problem will be fixed soon?  Now at 
svn2230 and still getting the problem.

root# grub-install /dev/sda --recheck
/usr/sbin/grub-install: line 307:  1834 Segmentation fault 
$grub_setup ${setup_verbose} ${setup_force} --directory=${grubdir} 
--device-map=${device_map} ${install_device}

Thanks for any help in repairing this problem!

Pat

-- 
        ---Zenwalk v6.x--Linux 2.6.29---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




