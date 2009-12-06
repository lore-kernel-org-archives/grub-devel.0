Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NH7Ko-0002c2-Fx
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2009 21:58:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NH7Kl-0002bf-T2
	for grub-devel@gnu.org; Sat, 05 Dec 2009 21:58:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NH7Kg-0002Zh-8l
	for grub-devel@gnu.org; Sat, 05 Dec 2009 21:58:50 -0500
Received: from [199.232.76.173] (port=44548 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NH7Kg-0002Za-3f
	for grub-devel@gnu.org; Sat, 05 Dec 2009 21:58:46 -0500
Received: from lo.gmane.org ([80.91.229.12]:34266)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1NH7Kf-0006WU-Nw
	for grub-devel@gnu.org; Sat, 05 Dec 2009 21:58:45 -0500
Received: from list by lo.gmane.org with local (Exim 4.50) id 1NH7Kc-0004oD-Ph
	for grub-devel@gnu.org; Sun, 06 Dec 2009 03:58:42 +0100
Received: from ppp118-210-249-193.lns20.adl6.internode.on.net
	([118.210.249.193])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 06 Dec 2009 03:58:42 +0100
Received: from arthur.marsh by ppp118-210-249-193.lns20.adl6.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 06 Dec 2009 03:58:42 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Sun, 06 Dec 2009 13:25:43 +1030
Message-ID: <l2jru6-ik6.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp118-210-249-193.lns20.adl6.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20091109)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: kern/device.c and https://savannah.gnu.org/bugs/?26834
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 06 Dec 2009 02:58:52 -0000

Hi, I rebuilt grub2 from Debian unstable sources with the following 
patch applied and have no longer had to manually remove the "search" 
line in my grub.gfg in order to boot on a hard disk with /boot partition 
visible to the BIOS where the entire disk is bigger than what the BIOS 
recognises.

This *is* a relatively common configuration for old machines with 
replaced hard disks.

Someone suggested posting this patch here. I forget who posted it in 
IRC, but it worked (-:.

There is still one error message about a filesystem with a particular 
UUID not being found, but the boot process is now automatic.

Arthur.

*** kern/device.c       2009-11-30 13:12:15.000000000 +1030
--- ../device.c 2009-11-30 19:27:03.000000000 +1030
*************** grub_device_iterate (int (*hook) (const
*** 109,114 ****
--- 109,116 ----
           (void) grub_partition_iterate (dev->disk, iterate_partition);
           grub_device_close (dev);

+         grub_errno = GRUB_ERR_NONE;
+
           p = ents;
           while (p != NULL)
             {



