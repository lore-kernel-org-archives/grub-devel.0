Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BZBCD-0002Jj-HI
	for mharc-grub-devel@gnu.org; Sat, 12 Jun 2004 12:17:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BZBCB-0002Je-RB
	for grub-devel@gnu.org; Sat, 12 Jun 2004 12:17:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BZBC9-0002JS-Tz
	for grub-devel@gnu.org; Sat, 12 Jun 2004 12:17:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BZBC9-0002JP-Pt
	for grub-devel@gnu.org; Sat, 12 Jun 2004 12:17:25 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BZBAy-0003zD-7D
	for grub-devel@gnu.org; Sat, 12 Jun 2004 12:16:12 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 81D3390F2
	for <grub-devel@gnu.org>; Sat, 12 Jun 2004 18:08:20 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 24941-06 for <grub-devel@gnu.org>;
	Sat, 12 Jun 2004 18:08:19 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id EC108907A
	for <grub-devel@gnu.org>; Sat, 12 Jun 2004 18:08:18 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 301EAC047
	for <grub-devel@gnu.org>; Sat, 12 Jun 2004 17:08:17 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <600B91D5E4B8D211A58C00902724252C01BC06BB@piramida.hermes.si>
	<200406111615.56874.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 12 Jun 2004 18:11:15 +0200
In-Reply-To: <200406111615.56874.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 11 Jun 2004 16:15:56 +0200")
Message-ID: <87hdtgwycc.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Grub 1 troubleshooting, linux boot delayed problem
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Sat, 12 Jun 2004 16:17:28 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> Your question is irrevalent with this list. Read the manual and/or the 
> web site for information on where to use.
>
> ... Why do people send questions to this list again and again? Is it so 
> unclear?

And I asked myself the same question several times.

How about these possible causes:

- The GRUB 2 section is the first that appears.  When looking for a
  mailinglist it is the first list that appears.  
- Perhaps it's how people think.  If you have to choose between
  bug-grub or grub-devel, what would you choose?  I would first figure
  out what would be the right list, but it seems people don't do this.
- `GRUB Legacy is no longer under development. This means GRUB Legacy
  is soon to become abandoned and the only modifications made to it
  will be in regards to bug fixes.'  That sounds like it is an
  abandoned, old version no one uses.  I think many people don't know
  or care which version they use.

I will think about how to change this later this week and propose a
solution (+patch).

--
Marco



