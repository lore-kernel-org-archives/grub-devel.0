Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ETzXX-00028O-PS
	for mharc-grub-devel@gnu.org; Mon, 24 Oct 2005 06:26:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ETzXU-00025H-95
	for grub-devel@gnu.org; Mon, 24 Oct 2005 06:26:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ETzXN-0001ze-OE
	for grub-devel@gnu.org; Mon, 24 Oct 2005 06:26:44 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ETzXN-0001zR-7A
	for grub-devel@gnu.org; Mon, 24 Oct 2005 06:26:41 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ETzXM-0008IW-HB
	for grub-devel@gnu.org; Mon, 24 Oct 2005 06:26:40 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 543488C78
	for <grub-devel@gnu.org>; Mon, 24 Oct 2005 12:26:38 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 20684-05 for <grub-devel@gnu.org>;
	Mon, 24 Oct 2005 12:26:37 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 695348C3A
	for <grub-devel@gnu.org>; Mon, 24 Oct 2005 12:26:37 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 2A992C045
	for <grub-devel@gnu.org>; Mon, 24 Oct 2005 12:26:37 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200510211417.41141.T.E.Baldwin99@members.leeds.ac.uk>
	<87ek6eo6nn.fsf@student.han.nl>
	<200510232315.10472.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 24 Oct 2005 12:26:37 +0200
In-Reply-To: <200510232315.10472.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Sun, 23 Oct 2005 23:15:09 +0100")
Message-ID: <8764rnmcrm.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [patch] 64 bit disk address support (= 8192EiB disks)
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
X-List-Received-Date: Mon, 24 Oct 2005 10:26:49 -0000

Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:

>> I still have to look at the RISC OS patches you sent in so far.  I
>> hope you can still wait a bit, my own hacking already consumes all
>> time I have... :-/.  Sorry for this very long delay.
>
> I've merged some bug fixes into the patches they correct, and added rules for
> your parser. See: http://www.majoroak.f2s.com/tim/grub/RISC_OS/

I just committed this patch to CVS.  What are the rules/bug-fixes you
added?

> Good luck with your exams.

Thanks!

--
Marco



