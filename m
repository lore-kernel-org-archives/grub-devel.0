Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GLecS-0005Ny-D5
	for mharc-grub-devel@gnu.org; Fri, 08 Sep 2006 07:34:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GLecR-0005Ns-7p
	for grub-devel@gnu.org; Fri, 08 Sep 2006 07:33:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GLecQ-0005NS-CI
	for grub-devel@gnu.org; Fri, 08 Sep 2006 07:33:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GLecQ-0005NH-6C
	for grub-devel@gnu.org; Fri, 08 Sep 2006 07:33:58 -0400
Received: from [86.107.248.1] (helo=mail.ambra.ro)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GLed0-0005fL-9D
	for grub-devel@gnu.org; Fri, 08 Sep 2006 07:34:34 -0400
Received: from localhost (localhost [127.0.0.1])
	by mail.ambra.ro (Postfix) with ESMTP id A67DA75F37
	for <grub-devel@gnu.org>; Fri,  8 Sep 2006 13:57:24 +0300 (EEST)
Received: from mail.ambra.ro ([127.0.0.1])
	by localhost (mail68 [127.0.0.1]) (amavisd-new, port 10024) with ESMTP
	id 21765-08 for <grub-devel@gnu.org>;
	Fri,  8 Sep 2006 13:57:22 +0300 (EEST)
Received: from [127.0.0.1] (ppp901058647.ambra.ro [86.105.90.47])
	by mail.ambra.ro (Postfix) with ESMTP id 6C22175F28
	for <grub-devel@gnu.org>; Fri,  8 Sep 2006 13:57:22 +0300 (EEST)
Message-ID: <45014D1A.5090305@ambra.ro>
Date: Fri, 08 Sep 2006 13:59:38 +0300
From: Sterpu Victor <victor@ambra.ro>
User-Agent: Mozilla Thunderbird 1.0.2 (Windows/20050317)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Antivirus: avast! (VPS 0636-2, 07.09.2006), Outbound message
X-Antivirus-Status: Clean
X-Virus-Scanned: by amavisd-new at ambra.ro
Subject: grub on centos with raid1 and lvm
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
X-List-Received-Date: Fri, 08 Sep 2006 11:33:59 -0000

I have grub installed on a centos with RAID1 and LVM.
After a reboot I can't boot from none of the hard drives.
I receive only the grub console.

I tryed reinstalling grub, but without succes:
root (hd0,0)
setup (hd0)
kernel /vmlinuz-2.6.9-11.ELsmp root=/dev/VolGroup00/LogVol00
boot

And the message is "cannot open root device VolGroup00/LogVol00 or 
unknown-block(0,0)".


