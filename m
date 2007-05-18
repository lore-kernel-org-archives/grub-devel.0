Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hox7i-0006UB-Sm
	for mharc-grub-devel@gnu.org; Fri, 18 May 2007 03:43:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hox7g-0006TZ-GD
	for grub-devel@gnu.org; Fri, 18 May 2007 03:43:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hox7e-0006Ss-L5
	for grub-devel@gnu.org; Fri, 18 May 2007 03:43:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hox7e-0006Sp-FN
	for grub-devel@gnu.org; Fri, 18 May 2007 03:43:34 -0400
Received: from lvps87-230-0-242.dedicated.hosteurope.de ([87.230.0.242])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mike@it-loops.com>) id 1HowzQ-0000Jn-Se
	for grub-devel@gnu.org; Fri, 18 May 2007 03:35:05 -0400
Received: (qmail 22337 invoked from network); 18 May 2007 09:34:55 +0200
Received: from m2977p011.adsl.highway.telekom.at (HELO ?192.168.0.96?)
	(88.117.20.11) by lvps87-230-0-242.dedicated.hosteurope.de with SMTP;
	18 May 2007 09:34:55 +0200
Mime-Version: 1.0 (Apple Message framework v752.3)
In-Reply-To: <87fy5vuj1s.wl@dekkers.cx>
References: <20070106165916.GA7895@lapse.madduck.net>
	<20070504232907.GA19279@aragorn> <87fy5vuj1s.wl@dekkers.cx>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <78F35194-7B4C-4D8A-9F22-0B5D9DDD9B38@it-loops.com>
Content-Transfer-Encoding: 7bit
From: Michael Guntsche <mike@it-loops.com>
Date: Fri, 18 May 2007 09:34:53 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.3)
X-detected-kernel: Linux 2.4-2.6
Subject: Re: Bug#381150: still not able to handle partitionable arrays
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
X-List-Received-Date: Fri, 18 May 2007 07:43:36 -0000


On May 18, 2007, at 1:28, Jeroen Dekkers wrote:

>
> My latest commit to GRUB2 CVS should fix this.
>
> Jeroen Dekkers

Hello,

This also seems to fix the detection for LVM devices. grub-probe -t 
{drive,device} works now, partmap on the other hand still fails.

<snip>
grub-probe: info: changing current directory to /dev/mapper
grub-probe: info: opening fatoftheland-main
grub-probe: error: Cannot detect partition map for fatoftheland-main

For now I install everything manually but maybe this can be fixed as  
well.

Kind regards,
Michael


