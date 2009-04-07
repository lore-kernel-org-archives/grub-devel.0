Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LqzVY-0006y4-3c
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2009 20:49:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LqzVW-0006wk-PB
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:49:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LqzVS-0006qL-4E
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:49:42 -0400
Received: from [199.232.76.173] (port=45649 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LqzVR-0006qE-Tg
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:49:37 -0400
Received: from c60.cesmail.net ([216.154.195.49]:16730)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LqzVR-0001WE-FF
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:49:37 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 06 Apr 2009 20:49:36 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id EAF3934C6D
	for <grub-devel@gnu.org>; Mon,  6 Apr 2009 20:50:45 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200904070931.09559.okuji@enbug.org>
References: <1239032043.8986.27.camel@mj> <200904070931.09559.okuji@enbug.org>
Content-Type: text/plain
Date: Mon, 06 Apr 2009 20:49:34 -0400
Message-Id: <1239065374.15621.202.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Video mode fixes in linux loader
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
X-List-Received-Date: Tue, 07 Apr 2009 00:49:43 -0000

On Tue, 2009-04-07 at 09:31 +0900, Yoshinori K. Okuji wrote:
> > +  free_pages();
> 
> Please insert a space before the parenthesis.

Done.

> This is not due to you, but the comment above is not synchronized with the 
> code apparently. Can you fix it?

Fixed and committed.

-- 
Regards,
Pavel Roskin


