Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O0WFJ-0000rU-50
	for mharc-grub-devel@gnu.org; Sat, 10 Apr 2010 04:40:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O0WFG-0000pM-8s
	for grub-devel@gnu.org; Sat, 10 Apr 2010 04:40:50 -0400
Received: from [140.186.70.92] (port=60670 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O0WFE-0000o7-CB
	for grub-devel@gnu.org; Sat, 10 Apr 2010 04:40:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <simon.kitching@xnet.co.nz>) id 1O0WFC-0003tI-Bg
	for grub-devel@gnu.org; Sat, 10 Apr 2010 04:40:48 -0400
Received: from ananke.wxnz.net ([58.28.4.122]:52669)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <simon.kitching@xnet.co.nz>) id 1O0WFC-0003sS-2y
	for grub-devel@gnu.org; Sat, 10 Apr 2010 04:40:46 -0400
Received: from [192.168.1.81] (ip-118-90-14-220.xdsl.xnet.co.nz
	[118.90.14.220])
	by ananke.wxnz.net (Postfix) with ESMTP id 9C08E170731
	for <grub-devel@gnu.org>; Sat, 10 Apr 2010 20:40:40 +1200 (NZST)
From: Simon Kitching <simon.kitching@xnet.co.nz>
To: grub-devel@gnu.org
In-Reply-To: <4BBB7650.5090600@isaac.cedarswampstudios.org>
References: <1270542164.5667.36.camel@simon-laptop>
	<4BBB7650.5090600@isaac.cedarswampstudios.org>
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 10 Apr 2010 20:40:29 +1200
Message-ID: <1270888829.15996.8.camel@simon-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.3 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: search and boot using GPT GUID values
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 10 Apr 2010 08:40:50 -0000

On Tue, 2010-04-06 at 13:58 -0400, Isaac Dupree wrote:
> On 04/06/10 04:22, Simon Kitching wrote:
> > So what do you think about
> >    (a) adding root=GUID as a kernel option
> 
> That's something you need to ask Linux folks, not GRUB folks.  For 
> non-initrd usage, it sounds plausible to me that you'd have a chance of 
> achieving some linux-kernel-change (as long as you restrict the 
> code-bloat to when GPT or a similar partition-table-format-with-uuids is 
> enabled in the kernel-config).  But it ought to work in common initrds 
> too, not just non-initrd mode! (Distributors, such as Debian, I think 
> are the people who arrange initrds currently...)  So you have a few 
> people to chase down, and ask, and possibly follow up by sending patches 
> to, etc... good luck! Be ingenious in response to flames!

Yes, I'm willing to have a go at the linux side of this (and have my
flame-proof underwear ready). I just wanted to see if anyone here was
going to tell me this (or some equivalent functionality) already exists,
or it was a stupid idea for other reasons.

Good point about having to fix with-initrd case as well as
without-initrd; it certainly would be inconsistent otherwise.

I don't expect to make *rapid* progress on this, but IMO it's worth a
try.

> 
> >    (b) optionally using the search command from (1) above
> > so that something like the following can be done:
> 
> gpt-guid has been discussed on this GRUB list quite recently -- did you 
> see Vladmir's post?
> http://www.mail-archive.com/grub-devel@gnu.org/msg15345.html
> 

Thanks for the link; I just subscribed recently and had missed that
thread. That is exactly the functionality I was looking for, and I'm
glad the general concept seems to meet with support (although there were
some concerns about the details of the proposed patch). I'll test George
Buranov's patch and add feedback on that thread.

Regards,
Simon




