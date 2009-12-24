Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNcXA-0002f0-E0
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2009 20:30:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNcX9-0002dS-5E
	for grub-devel@gnu.org; Wed, 23 Dec 2009 20:30:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNcX4-0002bj-GW
	for grub-devel@gnu.org; Wed, 23 Dec 2009 20:30:30 -0500
Received: from [199.232.76.173] (port=35559 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNcX4-0002bg-B8
	for grub-devel@gnu.org; Wed, 23 Dec 2009 20:30:26 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:40817)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NNcX3-0005vK-Si
	for grub-devel@gnu.org; Wed, 23 Dec 2009 20:30:26 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nBO1UO6P018989
	for <grub-devel@gnu.org>; Wed, 23 Dec 2009 17:30:24 -0800 (PST)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KV400600UQPZI00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Wed,
	23 Dec 2009 17:30:24 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KV40071QUUNCKE0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Wed, 23 Dec 2009 17:30:23 -0800 (PST)
Date: Wed, 23 Dec 2009 17:30:10 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4B32BC89.6090501@gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0912231728530.12423@oretfbsg.Jrfg.Fha.PBZ>
References: <20091222170208.19290@gmx.net> <4B31095D.1030409@gmail.com>
	<20091223230542.287510@gmx.net> <4B32BC89.6090501@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: How to install grub on fakeraid (raid 0) which spans 2 TB?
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
X-List-Received-Date: Thu, 24 Dec 2009 01:30:31 -0000


>> Hello Bruce,
>> 
>> thanks for the suggestion. But in order to do this I would need to
>> remove the perfectly working Windows XP and Windows 7 systems to do
>> this which would be a pity. 
>
> No, not really.  From your post I thought you you were working with a blank 
> HD.  Try this:
>
> P ntfs  300 GB Windows XP SP3 32 Bit
> P ntfs  300 GB Windows 7 32 Bit
> P ext2  100 MB /boot
> E
> L swap    2 GB Linux swap
> L ext4  250 GB Ubuntu Linux 9.10 (Karmic) 32 Bit
> L ntfs 1100 GB data (for data exchange and storage)
> L ext4   48 GB spare space for testing of new OSes
>
> I like to use the first partition as /boot, but there is no requirement to do 
> that.  I think you can use a logical partition too, but I'm not 100% sure.
>
> GRUB normally uses a BIOS call as a part of its internal process.  The 
> extended call is defined for up to 2^48 sectors.  That is far larger than any 
> disk available today.  Any limitation, if it exists, is in the BIOS.

  While the BIOS call supports 48-bit LBA, the MBR partition table is limited 
to 32-bit LBA addresses for partition dimensions.  If you partition the disk 
with a GPT partition table, those limitations are removed, but GPT-partitioned 
disks aren't supported by XP (at least).

  --S


