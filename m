Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtXrQ-0005yD-Rk
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 21:54:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtXrO-0005xF-RY
	for grub-devel@gnu.org; Mon, 13 Apr 2009 21:54:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtXrK-0005wT-GL
	for grub-devel@gnu.org; Mon, 13 Apr 2009 21:54:50 -0400
Received: from [199.232.76.173] (port=39692 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtXrK-0005wQ-BN
	for grub-devel@gnu.org; Mon, 13 Apr 2009 21:54:46 -0400
Received: from c60.cesmail.net ([216.154.195.49]:15879)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LtXrJ-0008T5-Tf
	for grub-devel@gnu.org; Mon, 13 Apr 2009 21:54:46 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 13 Apr 2009 21:54:44 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 2D2EC34C6A
	for <grub-devel@gnu.org>; Mon, 13 Apr 2009 21:56:17 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <49E3E185.3040609@verizon.net>
References: <49E3E185.3040609@verizon.net>
Content-Type: text/plain
Date: Mon, 13 Apr 2009 21:54:42 -0400
Message-Id: <1239674082.14603.6.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-fstest build issue in grub2-r2071 +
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
X-List-Received-Date: Tue, 14 Apr 2009 01:54:51 -0000

On Mon, 2009-04-13 at 21:06 -0400, John Stanley wrote:
> Hi all,
> 
> I have built grub2-r2065 and it works nicely for me so far for linux 
> boots (love the graphics!!). However, beginning with r2071, I am unable 
> to build it with the "--enable-grub-fstest" option  due to several 
> undefined refs:

It started in r2067.

> To handle this (I'm now building r2101), I add normal/datetime to the 
> grub-fstest build specs,

Fixed in subversion.  Thank you!

-- 
Regards,
Pavel Roskin


