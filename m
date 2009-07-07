Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MNzG8-0004w8-IN
	for mharc-grub-devel@gnu.org; Mon, 06 Jul 2009 21:14:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MNzG7-0004vE-RQ
	for grub-devel@gnu.org; Mon, 06 Jul 2009 21:14:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MNzG3-0004o0-IB
	for grub-devel@gnu.org; Mon, 06 Jul 2009 21:14:11 -0400
Received: from [199.232.76.173] (port=49027 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MNzG3-0004na-5d
	for grub-devel@gnu.org; Mon, 06 Jul 2009 21:14:07 -0400
Received: from main.gmane.org ([80.91.229.2]:34861 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1MNzG2-0004Al-JI
	for grub-devel@gnu.org; Mon, 06 Jul 2009 21:14:06 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1MNzG1-0006Jd-II
	for grub-devel@gnu.org; Tue, 07 Jul 2009 01:14:05 +0000
Received: from ppp121-45-187-234.lns11.adl2.internode.on.net ([121.45.187.234])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 07 Jul 2009 01:14:05 +0000
Received: from arthur.marsh by ppp121-45-187-234.lns11.adl2.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 07 Jul 2009 01:14:05 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Tue, 07 Jul 2009 10:41:10 +0930
Message-ID: <pujai6-5b9.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
References: <4A51AE6A.6060708@impulze.org>	<2m2ai6-i7b.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
	<1246927104.31361.43.camel@mj>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp121-45-187-234.lns11.adl2.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
In-Reply-To: <1246927104.31361.43.camel@mj>
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Caseless UUID comparsion in search command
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
X-List-Received-Date: Tue, 07 Jul 2009 01:14:12 -0000

Pavel Roskin wrote, on 2009-07-07 10:08:
> On Tue, 2009-07-07 at 05:46 +0930, Arthur Marsh wrote:
>> Daniel Mierswa wrote, on 06/07/09 17:27:
>>> Just like some time ago in search_fs_uuid() the search_fs() function of
>>> search also needs to be caseless when comparing UUIDs, for some reason
>>> GRUB2 didn't find my UUID although I entered it as reported by blkid. To
>>> be on the safe side, just use strncasecmp. :) Patch against git master
>>> and ChangeLog attached. I await your feedback. :-)
>> Thanks, I tried it, but still didn't get any further with the following bug:
>>
>> https://savannah.gnu.org/bugs/?26834 search for UUID fails with 
>> dedicated /boot filesystem on disk larger than what BIOS sees
> 
> That's because ext3 UUID is lower case, so case sensitivity shouldn't be
> an issue.
> 
> While trying to reproduce the issue, I found and fixed a memory
> corruption bug affecting arguments of long options, but your case is not
> affected.  You would only be affected it you use "--set=root" instead of
> just "--set".
> 
> I could not reproduce the problem by setting up a separate partition,
> and by instructing qemu to access part of the device.  I don't think
> GRUB would fail to find a device by it's UUID if it can load the kernel
> from it.  It's more like the UUID from grub.cfg doesn't match the one
> GRUB sees.
> 
> Please show the output of "ls -l (hd0,1)" on the GRUB command line and
> the output of "tune2fs -l /dev/hda1 |grep UUID" in Linux.
> 

using grub-emu at the moment. I'll try in real grub when I reboot.

Partition hd0,1: Filesystem type ext2, Last modification time 2009-07-07
  00:49:27 Tuesday, UUID bfdeb6d6-0b77-4beb-a63d-bdc3e455b8ea

tune2fs -l /dev/hda1 |grep UUID
Filesystem UUID:        bfdeb6d6-0b77-4beb-a63d-bdc3e455b8ea

Regards,

Arthur.



