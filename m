Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KIUdf-0005Oa-9B
	for mharc-grub-devel@gnu.org; Mon, 14 Jul 2008 16:27:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KIUdd-0005N4-46
	for grub-devel@gnu.org; Mon, 14 Jul 2008 16:27:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KIUdZ-0005KC-7H
	for grub-devel@gnu.org; Mon, 14 Jul 2008 16:27:11 -0400
Received: from [199.232.76.173] (port=58050 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KIUdZ-0005K3-4a
	for grub-devel@gnu.org; Mon, 14 Jul 2008 16:27:09 -0400
Received: from c60.cesmail.net ([216.154.195.49]:63909)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KIUdY-0001G0-Gp
	for grub-devel@gnu.org; Mon, 14 Jul 2008 16:27:09 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 14 Jul 2008 16:27:04 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 19E534F1869
	for <grub-devel@gnu.org>; Mon, 14 Jul 2008 16:27:04 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <487B84FC.7050700@t-online.de>
References: <1216040584.9995.52.camel@dv>  <487B84FC.7050700@t-online.de>
Content-Type: text/plain
Date: Mon, 14 Jul 2008 16:27:03 -0400
Message-Id: <1216067223.28189.25.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Next release?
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
X-List-Received-Date: Mon, 14 Jul 2008 20:27:13 -0000

On Mon, 2008-07-14 at 18:55 +0200, Christian Franke wrote:

> Thanks for considering Cygwin support for the next release.
> 
> The first (and last) grub package released in the Cygwin distribution 
> was based on grub codebase from 2008-03-26. My latest reasonably tested 
> merge is ~2 month old. If desired, I can merge & test all remaining 
> changes to current HEAD and post the patches for review soon.

I'm sorry, I forgot that story.  It may be a more radical change than I
expected.  Anyway, let's see what remains to be done.

> BTW:
> - Supporting "Ltext0" would not help much for Cygwin, because a linker 
> script is required due to the lack of "ld -N" support.

We may want to use linker scripts on all platforms for uniformity.

> - Cygwin liblzo2* packages were released 1 week before the grub package :-)

That means the development package too?  That's good.

-- 
Regards,
Pavel Roskin


