Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LxrMi-00028M-If
	for mharc-grub-devel@gnu.org; Sat, 25 Apr 2009 19:33:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LxrMh-00027h-9W
	for grub-devel@gnu.org; Sat, 25 Apr 2009 19:32:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LxrMf-00025Y-7w
	for grub-devel@gnu.org; Sat, 25 Apr 2009 19:32:57 -0400
Received: from [199.232.76.173] (port=59185 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LxrMf-00025N-4t
	for grub-devel@gnu.org; Sat, 25 Apr 2009 19:32:57 -0400
Received: from [74.93.104.97] (port=39335 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LxrMe-0004tS-Ne
	for grub-devel@gnu.org; Sat, 25 Apr 2009 19:32:56 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id E9338C8C181;
	Sat, 25 Apr 2009 16:32:47 -0700 (PDT)
Date: Sat, 25 Apr 2009 16:32:47 -0700 (PDT)
Message-Id: <20090425.163247.103799279.davem@davemloft.net>
To: grub-devel@gnu.org, magicpage91@earthlink.net
From: David Miller <davem@davemloft.net>
In-Reply-To: <49F36487.3030103@earthlink.net>
References: <49F347E2.6060903@earthlink.net> <49F36487.3030103@earthlink.net>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: Faulty grub-mkdevicemap file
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
X-List-Received-Date: Sat, 25 Apr 2009 23:32:59 -0000

From: BandiPat <magicpage91@earthlink.net>
Date: Sat, 25 Apr 2009 15:29:11 -0400

> Here is the error when running grub-install:
> 
> grub-install /dev/sda
> /usr/sbin/grub-install: line 203: 1362 Segmentation fault
> $grub_mkdevicemap --device-map=$device_map $no_floppy
> 
> This is using svn2140 release.

Can you please run grub-mkdevicemap with the proper arguments
under gdb and get a backtrace?

With that, I can fix this bug.

Thanks!


