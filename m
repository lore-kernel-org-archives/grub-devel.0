Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HbLaU-0008ED-Bz
	for mharc-grub-devel@gnu.org; Tue, 10 Apr 2007 15:01:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HbLaS-00089x-MJ
	for grub-devel@gnu.org; Tue, 10 Apr 2007 15:01:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HbLaQ-00087E-6Z
	for grub-devel@gnu.org; Tue, 10 Apr 2007 15:01:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HbLaP-00087B-UW
	for grub-devel@gnu.org; Tue, 10 Apr 2007 15:01:01 -0400
Received: from mx09.ms.so-net.ne.jp ([202.238.82.9])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <h-ozeki@ck2.so-net.ne.jp>) id 1HbLWQ-0008Gx-Kb
	for grub-devel@gnu.org; Tue, 10 Apr 2007 14:56:55 -0400
Received: from temjin (pddf83a.gifunt01.ap.so-net.ne.jp [218.221.248.58])
	by mx09.ms.so-net.ne.jp  with ESMTP id l3AIuQGE010571
	for <grub-devel@gnu.org>; Wed, 11 Apr 2007 03:56:43 +0900 (JST)
From: "Hitoshi Ozeki" <h-ozeki@ck2.so-net.ne.jp>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Wed, 11 Apr 2007 03:56:26 +0900
Message-ID: <000001c77ba1$fb0246d0$030010ac@ozeki>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6822
Importance: Normal
Thread-Index: AcdxbtZb8nloLKgWSO2dDa5xepMQRAKK437A
In-Reply-To: <200703282125.06774.okuji@enbug.org>
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3028
X-detected-kernel: Solaris 9.1
Subject: RE: I write a patch for Japanese NEC i386 old computers.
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
X-List-Received-Date: Tue, 10 Apr 2007 19:01:04 -0000

Hello, all.

Okuji-san wrote about the different(128-2048 bytes) sector-size support:
	 I think there are two different ways to address this issue. One way
is to use  
	 variable sector size. This looks elegant, but this affects the disk
device 
	 API very much. The other is to use fixed sector size, as it is for
now, but 
	 align boundaries at a device driver level. The latter way is used
for GRUB 
	 Legacy to support CDROM, and it works well.
	 I don't know which way is better. What do you think?


Maybe, The implement of GRUB legacy comes from PC architecture.
On the PC architecture BIOS, regards 512 bytes as a block. And
BIOS requires a number of blocks.

On NEC PC-9800 series, Disk BIOS requires data size in byte,
not a number of sectors. Data size must be divisible by sector size.
And the partition table starts with LBA sector 1, and its length
equals to sector size.

It's too difficult to change the API.

I think to set the GRUB_DISK_SECTOR_SIZE as the least.
(As far as I know, The least hardware sector size is 128 bytes.)
and add the variable to 'struct grub_disk'. Its variable stores 
 sector size(blocks per sector).

In this case, A name of 'GRUB_DISK_SECTOR_SIZE' does not match
the actual situation. I'd like its name changed.

-- 
 Hitoshi Ozeki h-ozeki@ck2.so-net.ne.jp




