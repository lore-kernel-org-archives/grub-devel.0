Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LRzGR-0006dz-9Z
	for mharc-grub-devel@gnu.org; Tue, 27 Jan 2009 20:30:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LRzGP-0006da-8v
	for grub-devel@gnu.org; Tue, 27 Jan 2009 20:30:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LRzGN-0006dC-VD
	for grub-devel@gnu.org; Tue, 27 Jan 2009 20:30:44 -0500
Received: from [199.232.76.173] (port=33456 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LRzGN-0006d3-PY
	for grub-devel@gnu.org; Tue, 27 Jan 2009 20:30:43 -0500
Received: from makefile.in ([64.79.213.230]:45813)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bsd@makefile.in>) id 1LRzGN-0004qM-GW
	for grub-devel@gnu.org; Tue, 27 Jan 2009 20:30:43 -0500
Received: from aquamarine.localnet (pool-96-233-20-186.bstnma.east.verizon.net
	[96.233.20.186]) by makefile.in (Postfix) with ESMTP id 4FB5C417C4C4
	for <grub-devel@gnu.org>; Tue, 27 Jan 2009 17:30:38 -0800 (PST)
From: Bandan Das <bsd@makefile.in>
Organization: Home
To: grub-devel@gnu.org
Date: Tue, 27 Jan 2009 20:30:32 -0500
User-Agent: KMail/1.10.3 (Linux/2.6.28-gentoo; KDE/4.1.3; x86_64; ; )
References: <497F303B.30608@gmail.com> <497F750E.5080906@gmail.com>
	<497F78D2.8000706@nic.fi>
In-Reply-To: <497F78D2.8000706@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200901272030.33342.bsd@makefile.in>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Grub 2 command : uppermem (patch proposal)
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
X-List-Received-Date: Wed, 28 Jan 2009 01:30:45 -0000

Hello List,

I was going through the Grub 2 TODO here : http://grub.enbug.org/TodoList and 
I see that one of the many commands that need to be implemented is "uppermem". 

Having played around with uppermem quite a bit (thanks to the weird systems I 
have to work with) on Grub Legacy, I was wondering if a patch for the same 
would be considered for inclusion? Please note that I haven't started work on 
it yet. I wanted to make sure that it's something desirable before putting up 
a patch.

Thanks,
Bandan

-- 
BSD



