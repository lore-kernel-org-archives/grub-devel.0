Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWeHE-0006es-31
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 17:06:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWeHC-0006eZ-Eu
	for grub-devel@gnu.org; Mon, 09 Feb 2009 17:06:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWeH9-0006d4-9Q
	for grub-devel@gnu.org; Mon, 09 Feb 2009 17:06:49 -0500
Received: from [199.232.76.173] (port=57804 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWeH9-0006d1-2J
	for grub-devel@gnu.org; Mon, 09 Feb 2009 17:06:47 -0500
Received: from makefile.in ([64.79.213.230]:50380)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bsd@makefile.in>) id 1LWeH8-00029o-Ee
	for grub-devel@gnu.org; Mon, 09 Feb 2009 17:06:46 -0500
Received: from aquamarine.localnet (pool-96-233-22-4.bstnma.east.verizon.net
	[96.233.22.4]) by makefile.in (Postfix) with ESMTP id 52DED417C4C4
	for <grub-devel@gnu.org>; Mon,  9 Feb 2009 14:06:42 -0800 (PST)
From: Bandan <bsd@makefile.in>
To: grub-devel@gnu.org
Date: Mon, 9 Feb 2009 15:06:39 -0500
User-Agent: KMail/1.11.0 (Linux/2.6.28-gentoo; KDE/4.2.0; x86_64; ; )
References: <497F303B.30608@gmail.com> <497F78D2.8000706@nic.fi>
	<200901272030.33342.bsd@makefile.in>
In-Reply-To: <200901272030.33342.bsd@makefile.in>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200902091506.40161.bsd@makefile.in>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Grub 2 command : uppermem (patch proposal)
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
X-List-Received-Date: Mon, 09 Feb 2009 22:06:50 -0000

Hi, 

(Somehow I lost some of my emails, so copy pasting for reference.)

Robert, please have a look at http://savannah.gnu.org/bugs/?18471 for the 
related bug report on grub-legacy. This description is wrt grub-legacy and I 
will soon follow up with my observations with grub2.

In short, the systems have a memory hole somewhere at the beginning of the 
map, and the main problem is due to the fact that grub(legacy) does not find a 
contiguous memory region. So, if we have a large initrd or if we try to load a 
multiboot module (as in XEN), grub will bail out with error 28. 

With load_initrd(), we came up with a way to get away with the initial read of 
the initrd (please see patch attached with the above bug) and place it where 
the Linux kernel expects it to be. But with load_module(), it appeared there 
was no easy way out. So, we used uppermem to fool grub and place the multiboot 
module somewhere around 15M beyond the uppermem limit set by us. This took 
care of the problem temporarily.

I hadn't had a chance to try Grub2 on these machines, a first glance at 
grub_multiboot() and related functions tells me that things are significantly 
different from the way load_module() used to  work. I will soon try out grub2 
on these machines and come up with my observations.

Thanks,
Bandan

 
On Tue, Jan 27, 2009 at 08:30:32PM -0500, Bandan Das wrote:
> Hello List,
> 
> I was going through the Grub 2 TODO here : http://grub.enbug.org/TodoList 
and 
> I see that one of the many commands that need to be implemented is 
> "uppermem". 

The text in that list was a bit confusing.  We don't have to implement _all_
missing commands, only those we find useful.

> Having played around with uppermem quite a bit (thanks to the weird systems 
I 
> have to work with) on Grub Legacy, I was wondering if a patch for the same 
> would be considered for inclusion? Please note that I haven't started work 
on 
> it yet. I wanted to make sure that it's something desirable before putting 
up 
> a patch.

Could you describe your problem in more detail, so we can discuss if it's
something that makes uppermem worthy or we'd rather solve it in some other
way?  We don't want to leave your use case out in the cold, only to see if it
can be supported in a better way.

-- 
Robert Millan



