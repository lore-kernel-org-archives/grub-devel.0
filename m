Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ph6ix-0006f5-Kq
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2011 15:39:47 -0500
Received: from [140.186.70.92] (port=51698 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ph6iu-0006cV-MM
	for grub-devel@gnu.org; Sun, 23 Jan 2011 15:39:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Ph6it-0002zF-M9
	for grub-devel@gnu.org; Sun, 23 Jan 2011 15:39:44 -0500
Received: from lo.gmane.org ([80.91.229.12]:57932)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Ph6it-0002y2-GS
	for grub-devel@gnu.org; Sun, 23 Jan 2011 15:39:43 -0500
Received: from list by lo.gmane.org with local (Exim 4.69)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1Ph6io-0006cg-UK
	for grub-devel@gnu.org; Sun, 23 Jan 2011 21:39:38 +0100
Received: from adsl-69-234-182-203.dsl.irvnca.pacbell.net ([69.234.182.203])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 23 Jan 2011 21:39:38 +0100
Received: from w41ter by adsl-69-234-182-203.dsl.irvnca.pacbell.net with local
	(Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 23 Jan 2011 21:39:38 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: walt <w41ter@gmail.com>
Date: Sun, 23 Jan 2011 12:39:26 -0800
Message-ID: <ihi3lv$2ik$1@dough.gmane.org>
References: <AANLkTimI6GhO01kgo7icpoGRegNrvgT-JQe_ddW5BP5w@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@dough.gmane.org
X-Gmane-NNTP-Posting-Host: adsl-69-234-182-203.dsl.irvnca.pacbell.net
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:2.0b10pre) Gecko/20110121 Thunderbird/3.3a2
In-Reply-To: <AANLkTimI6GhO01kgo7icpoGRegNrvgT-JQe_ddW5BP5w@mail.gmail.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Sun, 23 Jan 2011 20:39:45 -0000

On 07/02/2010 05:39 AM, Robert Millan wrote:

> ...
> When it comes to GPT, GRUB solved this by using a new instance of the
> same unmanaged extension of the MBR: the BIOS Boot Partition...

Hi, I'm following grub2 again after a long absence, so I'm way behind,
sorry.

I have grub2 working perfectly (thank you :) on my standard x86 and
x86_64 machines, but only if install grub2 to a DOS-partitioned disk.

When I try to install grub2 to a GPT-partitioned disk, the installer
refuses because there is no BIOS Boot Partition.

Is there a way to make this configuration work?  (I've used gdisk to
convert DOS partition tables to GPT, so far.)

Thanks!


