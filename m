Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L6VtG-000458-E1
	for mharc-grub-devel@gnu.org; Sat, 29 Nov 2008 14:54:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L6VtE-00043m-4f
	for grub-devel@gnu.org; Sat, 29 Nov 2008 14:54:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L6VtC-00043D-Gn
	for grub-devel@gnu.org; Sat, 29 Nov 2008 14:54:03 -0500
Received: from [199.232.76.173] (port=35479 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L6VtC-00043A-Bt
	for grub-devel@gnu.org; Sat, 29 Nov 2008 14:54:02 -0500
Received: from main.gmane.org ([80.91.229.2]:44935 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1L6VtB-0000YF-Oc
	for grub-devel@gnu.org; Sat, 29 Nov 2008 14:54:02 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1L6Vt3-0005cx-I1
	for grub-devel@gnu.org; Sat, 29 Nov 2008 19:53:53 +0000
Received: from ppp150-101-64-61.as1.adl6.internode.on.net ([150.101.64.61])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 29 Nov 2008 19:53:53 +0000
Received: from arthur.marsh by ppp150-101-64-61.as1.adl6.internode.on.net with
	local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 29 Nov 2008 19:53:53 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Sun, 30 Nov 2008 06:15:36 +1030
Message-ID: <0oi806-g9l.ln1@ppp150-101-64-129.as1.adl6.internode.on.net>
References: <904501.20152.qm@web54402.mail.yahoo.com>
	<49300FF9.2000005@linux.intel.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp150-101-64-61.as1.adl6.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.17 (X11/20081018)
In-Reply-To: <49300FF9.2000005@linux.intel.com>
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Cc: discuss@lesswatts.org, power@bughost.org
Subject: Re: Parallel kernel loading and keystroke capture in GRUB2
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
X-List-Received-Date: Sat, 29 Nov 2008 19:54:04 -0000

Arjan van de Ven wrote, on 2008-11-29 02:06:
> Vlad wrote:
>> Hi,
>> 
>> In a recent demonstration of how to boot Linux in 5 seconds [1],
>> PowerTOP developers did not use GRUB2, even though GRUB2 is a
>> necessary component of any production and consumer Linux system or
>> multi-boot environment. As I see it, the greatest disadvantage of
>> GRUB2 is that it needlessly wastes the time in which it gives the
>> user the chance to stall the boot sequence in order to make changes
>> to the boot settings. Of course, having this option available is a
>> necesity in case the user's hardware requires tweaking the
>> parameters passed to the kernel. However, GRUB2 should be loading
>> the default kernel during this time, instead of deferring this
>> IO-bound task to after the timeout has elapsed.
> 
> we used grub 1.
>> Since popular Linux distros typically display the GRUB2 intro
>> message for 30 seconds,
> 
> I'm not aware of mainstream distributions using grub2 yet. Also, I'm
> not aware of any distro using 30 seconds as timeout, the longest I've
> seen is 5 seconds.

Debian GNU/Linux offers grub2 as an option on installation.

Arthur.



