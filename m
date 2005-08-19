Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E5vQN-00077j-50
	for mharc-grub-devel@gnu.org; Thu, 18 Aug 2005 21:11:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E5vQ5-000702-TA
	for grub-devel@gnu.org; Thu, 18 Aug 2005 21:11:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E5vPp-0006uG-Oc
	for grub-devel@gnu.org; Thu, 18 Aug 2005 21:11:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E5vPm-0006q2-N6
	for grub-devel@gnu.org; Thu, 18 Aug 2005 21:11:22 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E5vaX-0000aK-EK
	for grub-devel@gnu.org; Thu, 18 Aug 2005 21:22:29 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id DFD4011F22F18
	for <grub-devel@gnu.org>; Fri, 19 Aug 2005 03:05:52 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	19 Aug 05 01:05:48 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 19 Aug 2005 03:04:34 +0200
User-Agent: KMail/1.7.2
References: <20050818224604.26628.qmail@web35308.mail.mud.yahoo.com>
In-Reply-To: <20050818224604.26628.qmail@web35308.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508190304.34292.okuji@enbug.org>
Subject: Re: [QUESTION] Multiboot again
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
X-List-Received-Date: Fri, 19 Aug 2005 01:11:50 -0000

On Friday 19 August 2005 00:46, Ruslan Nikolaev wrote:
> Kernel usual running in negative virtual address space. For example GRUB
> Legacy masks entry_point and all memory addresses of program segments with
> 0xFFFFFF when loading FreeBSD ELF. In contrast for multiboot ELF it loads
> directly.

I am afraid that you are a bit confused. The mask 0xFFFFF for FreeBSD is just 
a convention in the boot protocol of FreeBSD. Honestly, I have no idea why it 
is necessary, but this does have any relation with the address space.

> I have a question: how can I run kernel in negative address space and use
> multiboot ELF. May be it is a very stupid question... but I really needs to
> know about it :)

I don't see what you mean by "negative address". Addresses are always counted 
from 0...

Okuji


