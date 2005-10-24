Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETrhV-0004uO-Fs
	for mharc-grub-devel@gnu.org; Sun, 23 Oct 2005 22:04:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETrhT-0004sw-Bo
	for grub-devel@gnu.org; Sun, 23 Oct 2005 22:04:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETrhR-0004sk-Sc
	for grub-devel@gnu.org; Sun, 23 Oct 2005 22:04:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETrhR-0004sh-Pg
	for grub-devel@gnu.org; Sun, 23 Oct 2005 22:04:33 -0400
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ETrhR-0003mu-L5
	for grub-devel@gnu.org; Sun, 23 Oct 2005 22:04:33 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1ETrhP-0008Og-0R
	for grub-devel@gnu.org; Sun, 23 Oct 2005 22:04:31 -0400
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <a6265da20510231746q12ed69e9hb184b8342d967881@mail.gmail.com>
References: <6c133058b121311fc4d5992867264a45@penguinppc.org>
	<20051024001926.GD16993@panix.com>
	<3d2f53bc6daac407c746c5984d7424b5@penguinppc.org>
	<a6265da20510231746q12ed69e9hb184b8342d967881@mail.gmail.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <f2e4ac2292bc0e8b76630750b34bfae4@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 23 Oct 2005 21:04:29 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec793fb658e16e6efe83b0c9e02e780ebf86350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [PPC] quick test please? device tree path translation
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
X-List-Received-Date: Mon, 24 Oct 2005 02:04:35 -0000

On Oct 23, 2005, at 7:46 PM, Dennis Clarke wrote:
> [dclarke@ppc ~]$ ./ofpathname /dev/hdc
> : bad interpreter: No such file or directory
> [dclarke@ppc ~]$ which bash
> /bin/bash

That can happen if a script acquires some carriage return line endings 
on its way through a Windows system.

-Hollis



