Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4JdL-0003u9-Ov
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2005 10:38:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4JdI-0003sv-Ou
	for grub-devel@gnu.org; Sun, 14 Aug 2005 10:38:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4JdG-0003rq-HZ
	for grub-devel@gnu.org; Sun, 14 Aug 2005 10:38:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4JdF-0003py-2v
	for grub-devel@gnu.org; Sun, 14 Aug 2005 10:38:37 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4JmI-0001n7-LC
	for grub-devel@gnu.org; Sun, 14 Aug 2005 10:47:58 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 29972FF65C04
	for <grub-devel@gnu.org>; Sun, 14 Aug 2005 16:32:22 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	14 Aug 05 14:32:22 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 14 Aug 2005 16:31:15 +0200
User-Agent: KMail/1.7.2
References: <200508071939.45278.okuji@enbug.org>
	<200508122211.30478.okuji@enbug.org> <42FEF726.2090201@gmail.com>
In-Reply-To: <42FEF726.2090201@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200508141631.15781.okuji@enbug.org>
Subject: Re: GRUB 1.90 is released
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
X-List-Received-Date: Sun, 14 Aug 2005 14:38:41 -0000

On Sunday 14 August 2005 09:47, Vladimir Serbinenko wrote:
> >Do you mean 80386? Of course, no. I don't have such an old CPU.
> But some people use old PC like a home servers.

So?

> Perhaps if we read a huge block of memory it will do the trick?

Only if you prove that the current implementation does not work, I will 
consider it.

I have already investigated how other systems deal with Gate A20. For example, 
Linux does not do such a thing, but nobody has reported that it does not 
work.

> >BTW, why do you say 2 microseconds? Where does this come from?
>
> outb    %al, $0x80
> In documentation it's written that it causes a wait of 1 microsecond

Did you really read the code? GRUB tries to enable Gate A20 until it is 
enabled. What is wrong with this?

> On the same page it's written that some laptops have the problem with
> 0x0 and 0x100000 addresses. Perhaps we should move the test address?

GRUB does not use such addresses.

Okuji


