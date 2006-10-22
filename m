Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gbiwl-0002Tq-I6
	for mharc-grub-devel@gnu.org; Sun, 22 Oct 2006 15:25:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gbiwk-0002TW-B7
	for grub-devel@gnu.org; Sun, 22 Oct 2006 15:25:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gbiwi-0002SZ-If
	for grub-devel@gnu.org; Sun, 22 Oct 2006 15:25:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gbiwi-0002SW-Ci
	for grub-devel@gnu.org; Sun, 22 Oct 2006 15:25:20 -0400
Received: from [87.230.0.242] (helo=lvps87-230-0-242.dedicated.hosteurope.de)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1Gbiwi-0007zp-2T
	for grub-devel@gnu.org; Sun, 22 Oct 2006 15:25:20 -0400
Received: (qmail 9826 invoked from network); 22 Oct 2006 21:25:18 +0200
Received: from m3054p027.adsl.highway.telekom.at (HELO ?192.168.0.96?)
	(88.117.29.187)
	by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	22 Oct 2006 21:25:18 +0200
Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <BCDC7B62-3BBA-4608-9590-3B7C5A706606@it-loops.com>
References: <31FDD234-0D1F-419A-A22B-1DAF743AA8DC@it-loops.com>
	<BCDC7B62-3BBA-4608-9590-3B7C5A706606@it-loops.com>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <609E8EB7-5709-41B1-B9BC-82C687F04EC9@it-loops.com>
Content-Transfer-Encoding: 7bit
From: Michael Guntsche <mike@it-loops.com>
Date: Sun, 22 Oct 2006 21:25:17 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.2)
Subject: Re: Grub2 does not detect PVs if they are not at the beginning of
	the disk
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
X-List-Received-Date: Sun, 22 Oct 2006 19:25:22 -0000


On Oct 22, 2006, at 20:11, Michael Guntsche wrote:

>
> Ok, answering my own Mail. I hacked around the last day to change  
> the way the disks get parsed. For now this has only been tested  
> with grub-emu on three different machines (thanks Thomas) and it  
> works there.
>

Please ignore this patch. As Jeroen knows and told me  
"grub_device_iterate" also iterates over the partitions of a disk. So  
all that is really needed is the (*lv) patch and a core.img with the  
correct order of the modules.


Michael


