Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhA5b-0001Gx-F5
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2011 19:15:23 -0500
Received: from [140.186.70.92] (port=49755 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhA5Y-0001Go-WD
	for grub-devel@gnu.org; Sun, 23 Jan 2011 19:15:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1PhA5X-0007Zb-Rm
	for grub-devel@gnu.org; Sun, 23 Jan 2011 19:15:20 -0500
Received: from babylon.hostgo.com ([65.19.169.34]:44427)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1PhA5X-0007ZO-MT
	for grub-devel@gnu.org; Sun, 23 Jan 2011 19:15:19 -0500
Received: from c-24-61-43-208.hsd1.ma.comcast.net ([24.61.43.208]
	helo=[192.168.1.135])
	by babylon.hostgo.com with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1PhA5Q-0002sd-Mn; Sun, 23 Jan 2011 19:15:12 -0500
Message-ID: <4D3CC4A0.7000502@isaac.cedarswampstudios.org>
Date: Sun, 23 Jan 2011 19:15:28 -0500
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.13) Gecko/20101230 Lanikai/3.1.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTimI6GhO01kgo7icpoGRegNrvgT-JQe_ddW5BP5w@mail.gmail.com>
	<ihi3lv$2ik$1@dough.gmane.org>
In-Reply-To: <ihi3lv$2ik$1@dough.gmane.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - babylon.hostgo.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - isaac.cedarswampstudios.org
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4-2.6
Cc: walt <w41ter@gmail.com>
Subject: Re: hybrid DOS/GPT and BIOS Boot Partition
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 24 Jan 2011 00:15:22 -0000

On 01/23/11 15:39, walt wrote:
> Is there a way to make this configuration work? (I've used gdisk to
> convert DOS partition tables to GPT, so far.)

Yes... make a BIOS Boot Partition!

Such a partition couldn't hurt with DOS tables, too (I think there isn't 
a way to mark the partition table type as such in msdos tables, though? 
So maybe it can't be done / done easily.)

Basically, on msdos partitions, there's usually a post-MBR "gap" where 
there are no partitions and a part of GRUB is put there.  It can't be 
put in a filesystem because filesystems can shift their files around, 
and it's loaded by the <512 byte MBR, which can't be very smart.  GPT 
tends to fill up all the space you'd have a post-MBR gap in, so you have 
to do the more-explicit-and-reasonable approach of making a partition 
for the GRUB data (in GRUB2 we call it core.img).

[if my terminology is wrong, someone correct me]

-Isaac

