Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHhQm-0007Hm-Q3
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 10:22:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHhQk-0007Gu-K5
	for grub-devel@gnu.org; Wed, 23 Jan 2008 10:22:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHhQi-0007G8-Rr
	for grub-devel@gnu.org; Wed, 23 Jan 2008 10:22:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHhQi-0007G5-LC
	for grub-devel@gnu.org; Wed, 23 Jan 2008 10:22:20 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JHhQi-0005kA-F8
	for grub-devel@gnu.org; Wed, 23 Jan 2008 10:22:20 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 23 Jan 2008 10:22:19 -0500
Received: from pool-96-227-20-21.phlapa.east.verizon.net
	(pool-96-227-20-21.phlapa.east.verizon.net [96.227.20.21]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Wed, 23 Jan 2008
	10:22:19 -0500
Message-ID: <20080123102219.ihmctn7ddcsk8ko0@webmail.spamcop.net>
Date: Wed, 23 Jan 2008 10:22:19 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20080121165209.GA2557@thorin> <1200937626.4686.17.camel@dv>
	<20080121210641.GC15119@thorin> <1200967864.32578.52.camel@dv>
	<20080122140251.GB11484@thorin>
	<20080122095543.tou1iwfz5woc08c4@webmail.spamcop.net>
	<20080122151701.GB13487@thorin>
	<20080123025100.kom2z5wm2o0okk40@webmail.spamcop.net>
	<20080123091543.GC31675@thorin>
In-Reply-To: <20080123091543.GC31675@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: [PATCH] memdisk + grub-mkrescue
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
X-List-Received-Date: Wed, 23 Jan 2008 15:22:23 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Wed, Jan 23, 2008 at 02:51:00AM -0500, Pavel Roskin wrote:
>>
>> I think I'll submit a patch that introduces the gap between the core
>> end and the modules.  It's better that nothing.  There was a gap
>> before, just much bigger.
>
> Ah, we had this before?  You mean before Hollis removed it, right?

Yes.  That's it:

-/* Where grub-mkimage places the core modules in memory.  */
-#define GRUB_IEEE1275_MODULE_BASE 0x00300000

It's not exactly a gap per se, but if the modules are placed at 3 Mb,  
there would be a gap.

> What I mean is that we have things like --image-type=prep|whatever.  Although
> maybe it is confusing..

I see.  Considering that there is enough space on a CD, I'd go with  
universal images, if at all possible.

-- 
Regards,
Pavel Roskin


