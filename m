Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LzWbB-0001bh-RE
	for mharc-grub-devel@gnu.org; Thu, 30 Apr 2009 09:46:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LzWbA-0001bc-Es
	for grub-devel@gnu.org; Thu, 30 Apr 2009 09:46:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LzWb9-0001bQ-5t
	for grub-devel@gnu.org; Thu, 30 Apr 2009 09:46:47 -0400
Received: from [199.232.76.173] (port=39080 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LzWb9-0001bN-0U
	for grub-devel@gnu.org; Thu, 30 Apr 2009 09:46:47 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:48965 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LzWb8-0003sb-M3
	for grub-devel@gnu.org; Thu, 30 Apr 2009 09:46:46 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id C1925C8D92C;
	Thu, 30 Apr 2009 06:46:39 -0700 (PDT)
Date: Thu, 30 Apr 2009 06:46:39 -0700 (PDT)
Message-Id: <20090430.064639.21286241.davem@davemloft.net>
To: grub-devel@gnu.org, phcoder@gmail.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <d7ead6de0904300636l3147e7f7gda276a01889cd6f0@mail.gmail.com>
References: <49E1051F.6090704@gmail.com>
	<d7ead6de0904260742v5d9623b0l12724576ee2a3ffa@mail.gmail.com>
	<d7ead6de0904300636l3147e7f7gda276a01889cd6f0@mail.gmail.com>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: mmap services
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
X-List-Received-Date: Thu, 30 Apr 2009 13:46:48 -0000

From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 30 Apr 2009 15:36:36 +0200

> Rediffed and reposted due to request by David Miller

I've looked these over and I'm completely OK with these
changes as long as at least basic testing occurs for
the BIOS, ACPI, and EFI cases that are effected by this
change.


