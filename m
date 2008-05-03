Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JsQl5-00015D-3c
	for mharc-grub-devel@gnu.org; Sat, 03 May 2008 19:03:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JsQl2-00013C-Uc
	for grub-devel@gnu.org; Sat, 03 May 2008 19:03:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JsQl1-00011W-Cx
	for grub-devel@gnu.org; Sat, 03 May 2008 19:03:08 -0400
Received: from [199.232.76.173] (port=39745 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JsQl1-000115-64
	for grub-devel@gnu.org; Sat, 03 May 2008 19:03:07 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JsQl0-0003xl-1u
	for grub-devel@gnu.org; Sat, 03 May 2008 19:03:06 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 03 May 2008 19:03:05 -0400
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id BC487619058
	for <grub-devel@gnu.org>; Sat,  3 May 2008 19:03:04 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <07ec306a05bba69def5dfe841f998b94@62.123.21.220>
References: <07ec306a05bba69def5dfe841f998b94@62.123.21.220>
Content-Type: text/plain
Date: Sat, 03 May 2008 19:03:04 -0400
Message-Id: <1209855784.24895.8.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.1 (2.22.1-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: chainloader problem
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
X-List-Received-Date: Sat, 03 May 2008 23:03:09 -0000

On Sat, 2008-05-03 at 18:54 +0200, Marco Vega Trucillo wrote:

> I got grub-1.96 shell... then 
> chainloader (hd0)+1
> boot
> and my first disk start....
> 
> Have you some idea about this strange issues ?

I have a trouble understanding you, but anyway, the "chainloader"
command is broken in version 1.96.  Please try the current CVS version
of GRUB 2.

-- 
Regards,
Pavel Roskin


