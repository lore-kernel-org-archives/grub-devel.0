Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PzwG4-0004to-AI
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2011 15:19:48 -0400
Received: from [140.186.70.92] (port=45285 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PzwG2-0004td-2D
	for grub-devel@gnu.org; Wed, 16 Mar 2011 15:19:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1PzwG0-0001Df-Sd
	for grub-devel@gnu.org; Wed, 16 Mar 2011 15:19:45 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.123]:37665)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@cfl.rr.com>) id 1PzwG0-0001Cw-Pr
	for grub-devel@gnu.org; Wed, 16 Mar 2011 15:19:44 -0400
Authentication-Results: cdptpa-omtalb.mail.rr.com smtp.user=psusi@cfl.rr.com;
	auth=pass (PLAIN)
X-Authority-Analysis: v=1.1 cv=Nm3SJc7L3wlcojC9snsyzORkYWw1JOu3BeZkTeIwPUk=
	c=1 sm=0 a=yu6fmthpn4kA:10 a=IkcTkHD0fZMA:10
	a=pg4Dpxby4z7sZisWVyJ9NA==:17 a=F7mNTGzGy6MX2AP8zBUA:9
	a=IPl8FBFf3XTbPNBuQf5RZQ6Rr_EA:4 a=QEXdDO2ut3YA:10
	a=pg4Dpxby4z7sZisWVyJ9NA==:117
X-Cloudmark-Score: 0
X-Originating-IP: 72.242.190.170
Received: from [72.242.190.170] ([72.242.190.170:1943] helo=[10.1.1.235])
	by cdptpa-oedge02.mail.rr.com (envelope-from <psusi@cfl.rr.com>)
	(ecelerity 2.2.3.46 r()) with ESMTPA
	id 69/5B-11439-D4D018D4; Wed, 16 Mar 2011 19:19:41 +0000
Message-ID: <4D810D54.1020008@cfl.rr.com>
Date: Wed, 16 Mar 2011 15:19:48 -0400
From: Phillip Susi <psusi@cfl.rr.com>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.9.2.15) Gecko/20110303 Thunderbird/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20110316151332.GC343@caffeine.csclub.uwaterloo.ca>	<4D80D75C.9080007@gmail.com>
	<20110316173216.GE343@caffeine.csclub.uwaterloo.ca>
In-Reply-To: <20110316173216.GE343@caffeine.csclub.uwaterloo.ca>
X-Enigmail-Version: 1.1.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.123
Cc: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: How to debug 'out of disk' error.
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
X-List-Received-Date: Wed, 16 Mar 2011 19:19:47 -0000

On 3/16/2011 1:32 PM, Lennart Sorensen wrote:
> So I now have some debug info:
> 
> version=48
> total_sectors=156312576 C=16383 H=16 S=63
> error: hd0,msdos1 out of disk.
> Entering rescue mode...
> grub rescue>
> 
> So version is returning something, and it is actually getting the disk
> size properly.  I wonder what else could cause the out of disk message
> then.

What does the partition table look like?  It doesn't extend beyond
sector 156312575 does it?

Also I wonder about why H=16.  It should be 255.

