Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1H9OT7-0000Mc-Cg
	for mharc-grub-devel@gnu.org; Tue, 23 Jan 2007 11:25:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1H9OT5-0000In-Ps
	for grub-devel@gnu.org; Tue, 23 Jan 2007 11:25:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1H9OT1-00005M-C0
	for grub-devel@gnu.org; Tue, 23 Jan 2007 11:25:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1H9OT1-000051-3B
	for grub-devel@gnu.org; Tue, 23 Jan 2007 11:25:51 -0500
Received: from [213.239.212.131] (helo=mail2.syneticon.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1H9OT0-0003uR-Mp
	for grub-devel@gnu.org; Tue, 23 Jan 2007 11:25:50 -0500
Received: from localhost (localhost [127.0.0.1])
	by mail2.syneticon.net (Postfix) with ESMTP id 265AD5253F
	for <grub-devel@gnu.org>; Tue, 23 Jan 2007 17:25:50 +0100 (CET)
Received: from mail2.syneticon.net ([127.0.0.1])
	by localhost (linux [127.0.0.1]) (amavisd-new, port 10024) with ESMTP
	id 19668-12 for <grub-devel@gnu.org>;
	Tue, 23 Jan 2007 17:25:35 +0100 (CET)
Received: from postfix1.syneticon.net (postfix1.syneticon.net [192.168.112.6])
	by mail2.syneticon.net (Postfix) with ESMTP
	for <grub-devel@gnu.org>; Tue, 23 Jan 2007 17:25:35 +0100 (CET)
Received: from localhost (filter1.syneticon.net [192.168.113.3])
	by postfix1.syneticon.net (Postfix) with ESMTP id 262779481
	for <grub-devel@gnu.org>; Tue, 23 Jan 2007 17:25:35 +0100 (CET)
Received: from postfix1.syneticon.net ([192.168.113.4])
	by localhost (192.168.113.3 [192.168.113.3]) (amavisd-new, port 10025)
	with ESMTP id ppuYruDkIC5F for <grub-devel@gnu.org>;
	Tue, 23 Jan 2007 17:25:32 +0100 (CET)
Received: from [81.173.239.91] (xdsl-81-173-239-91.netcologne.de
	[81.173.239.91]) by postfix1.syneticon.net (Postfix) with ESMTP
	for <grub-devel@gnu.org>; Tue, 23 Jan 2007 17:25:32 +0100 (CET)
Message-ID: <45B636FB.7070507@wpkg.org>
Date: Tue, 23 Jan 2007 17:25:31 +0100
From: Tomasz Chmielewski <mangoo@wpkg.org>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.0.8) Gecko/20061110 Mandriva/1.5.0.8-1mdv2007.1 (2007.1)
	Thunderbird/1.5.0.8 Mnenhy/0.7.4.666
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-2; format=flowed
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: amavisd-new at syneticon.de
Subject: grub2 and booting from LVM - possible?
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
X-List-Received-Date: Tue, 23 Jan 2007 16:25:56 -0000

According to grub wiki, "Installing GRUB while /boot is on RAID and/or 
LVM should be straightforward"[1].

However, I installed the latest version from cvs, but I'm having a hard 
time trying to get grub2 to work, when the whole system (including 
/boot) is on LVM-2, which is on RAID-1.

Any clues on that?


[1] http://grub.enbug.org/LVMandRAID


-- 
Tomasz Chmielewski
http://wpkg.org


