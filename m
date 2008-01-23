Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHksN-0006Xr-NS
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 14:03:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHksK-0006Ws-Jl
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:03:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHksH-0006Vb-N1
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:03:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHksH-0006VU-LA
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:03:01 -0500
Received: from smtp-vbr13.xs4all.nl ([194.109.24.33])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JHksH-0004ta-7j
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:03:01 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr13.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0NJ2jFF046278;
	Wed, 23 Jan 2008 20:02:50 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080121165209.GA2557@thorin> <1200937626.4686.17.camel@dv>
	<20080121210641.GC15119@thorin> <1200967864.32578.52.camel@dv>
	<20080122140251.GB11484@thorin>
	<20080122095543.tou1iwfz5woc08c4@webmail.spamcop.net>
	<20080122151701.GB13487@thorin>
	<20080123025100.kom2z5wm2o0okk40@webmail.spamcop.net>
	<20080123091543.GC31675@thorin>
	<20080123102219.ihmctn7ddcsk8ko0@webmail.spamcop.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 23 Jan 2008 20:03:59 +0100
In-Reply-To: <20080123102219.ihmctn7ddcsk8ko0@webmail.spamcop.net> (Pavel
	Roskin's message of "Wed, 23 Jan 2008 10:22:19 -0500")
Message-ID: <87ejc8cqjk.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Cc: Robert Millan <rmh@aybabtu.com>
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
X-List-Received-Date: Wed, 23 Jan 2008 19:03:04 -0000

Pavel Roskin <proski@gnu.org> writes:

> Quoting Robert Millan <rmh@aybabtu.com>:
>
>> On Wed, Jan 23, 2008 at 02:51:00AM -0500, Pavel Roskin wrote:
>>>
>>> I think I'll submit a patch that introduces the gap between the core
>>> end and the modules.  It's better that nothing.  There was a gap
>>> before, just much bigger.
>>
>> Ah, we had this before?  You mean before Hollis removed it, right?
>
> Yes.  That's it:
>
> -/* Where grub-mkimage places the core modules in memory.  */
> -#define GRUB_IEEE1275_MODULE_BASE 0x00300000
>
> It's not exactly a gap per se, but if the modules are placed at 3 Mb,
> there would be a gap.
>
>> What I mean is that we have things like --image-type=prep|whatever.  Although
>> maybe it is confusing..
>
> I see.  Considering that there is enough space on a CD, I'd go with
> universal images, if at all possible.

If you mean UDF, it is not supported (yet).

--
Marco



