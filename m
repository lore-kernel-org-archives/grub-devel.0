Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LT31N-0001Kx-FN
	for mharc-grub-devel@gnu.org; Fri, 30 Jan 2009 18:43:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LT31L-0001Jj-U5
	for grub-devel@gnu.org; Fri, 30 Jan 2009 18:43:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LT31J-0001JX-RF
	for grub-devel@gnu.org; Fri, 30 Jan 2009 18:43:35 -0500
Received: from [199.232.76.173] (port=33141 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LT31J-0001JT-Le
	for grub-devel@gnu.org; Fri, 30 Jan 2009 18:43:33 -0500
Received: from main.gmane.org ([80.91.229.2]:49520 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1LT31J-0008B8-8E
	for grub-devel@gnu.org; Fri, 30 Jan 2009 18:43:33 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1LT31E-0004fl-9j
	for grub-devel@gnu.org; Fri, 30 Jan 2009 23:43:28 +0000
Received: from ppp121-45-62-63.lns11.adl2.internode.on.net ([121.45.62.63])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 30 Jan 2009 23:43:28 +0000
Received: from arthur.marsh by ppp121-45-62-63.lns11.adl2.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Fri, 30 Jan 2009 23:43:28 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Sat, 31 Jan 2009 10:12:28 +1030
Message-ID: <9sfc56-58g.ln1@ppp150-101-64-129.as1.adl6.internode.on.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp121-45-62-63.lns11.adl2.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.19 (X11/20090103)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: update-grub failing only reporting "exiting with value 1" when
 problems with /boot/grub/device.map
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
X-List-Received-Date: Fri, 30 Jan 2009 23:43:36 -0000

Hi, I had an update-grub fail only reporting "exiting with value 1".

I eventually found the problem that /boot/grub/device.map was 
inaccurate, due to having to use different device names as I sometimes 
have usb drives plugged in when booting which can use the /dev/sda name 
like the SCSI disk.

My working /boot/grub/device.map is:

(hd0)   /dev/hda
(hd1)   /dev/disk/by-id/scsi-SIBM_DCAS-34330W_F3T92021

I use the /dev/disk/by-id/* path for the real SCSI disk, and 
/dev/disk/by-label/* path for any usb drives, but others might be using 
/dev/disk/by-uuid/*.

Could someone please fix the update-grub script to better report a 
failure due to problems with /boot/grub/device.map?

Arthur.



