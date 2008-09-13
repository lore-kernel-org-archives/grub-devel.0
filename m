Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KeN9e-0006fO-OK
	for mharc-grub-devel@gnu.org; Sat, 13 Sep 2008 00:54:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KeN9c-0006eu-S3
	for grub-devel@gnu.org; Sat, 13 Sep 2008 00:54:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KeN9b-0006eM-1K
	for grub-devel@gnu.org; Sat, 13 Sep 2008 00:54:40 -0400
Received: from [199.232.76.173] (port=33394 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KeN9a-0006eI-SP
	for grub-devel@gnu.org; Sat, 13 Sep 2008 00:54:38 -0400
Received: from main.gmane.org ([80.91.229.2]:48630 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1KeN9a-0000cz-De
	for grub-devel@gnu.org; Sat, 13 Sep 2008 00:54:38 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1KeN92-0006ub-LO
	for grub-devel@gnu.org; Sat, 13 Sep 2008 04:54:34 +0000
Received: from 144.137.222.235 ([144.137.222.235])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 13 Sep 2008 04:54:04 +0000
Received: from arthur.marsh by 144.137.222.235 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 13 Sep 2008 04:54:04 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Sat, 13 Sep 2008 14:22:47 +0930
Message-ID: <vhtrp5-h3m.ln1@CPE-124-182-251-164.sa.bigpond.net.au>
References: <78f747be0809102016y7a5a1208t632760e4ee8f0b5f@mail.gmail.com>
	<48CA801B.6080607@nic.fi>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: 144.137.222.235
User-Agent: Mozilla-Thunderbird 2.0.0.16 (X11/20080724)
In-Reply-To: <48CA801B.6080607@nic.fi>
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: setting the system clock before launching operating system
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
X-List-Received-Date: Sat, 13 Sep 2008 04:54:41 -0000

Vesa Jääskeläinen wrote, on 2008-09-13 00:13:
> Geoff Karl wrote:
>> I would like to be able to set the clock to a particular time
>> automatically before launching an operating system.
>>
>> Anyone have any ideas if this can be done during the boot loader process?
> 
> Yes it can be done. But why?

Some machines (e.g. a Compaq Armada 1750) don't have the option to set 
the time via BIOS or set-up boot floppy.

When the time had been lost, I'd have start-up problems with fsck 
checking when the file system had last been checked.

Being able to set the time in grub or a program directly launchable from 
grub would help avoid these problems.

Arthur.



