Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2UAD-0008Ou-H4
	for mharc-grub-devel@gnu.org; Tue, 09 Aug 2005 09:29:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2U9S-00084h-Qf
	for grub-devel@gnu.org; Tue, 09 Aug 2005 09:28:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2U9K-00080Z-6k
	for grub-devel@gnu.org; Tue, 09 Aug 2005 09:28:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2U9J-00080B-KS
	for grub-devel@gnu.org; Tue, 09 Aug 2005 09:28:09 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E2UIa-0004el-06
	for grub-devel@gnu.org; Tue, 09 Aug 2005 09:37:44 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 8686C873B
	for <grub-devel@gnu.org>; Tue,  9 Aug 2005 15:23:20 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 29785-03 for <grub-devel@gnu.org>;
	Tue,  9 Aug 2005 14:33:34 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 6AC05871F
	for <grub-devel@gnu.org>; Tue,  9 Aug 2005 15:23:18 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 3C280C046
	for <grub-devel@gnu.org>; Tue,  9 Aug 2005 15:23:18 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200508061704.47518.okuji@enbug.org>
	<200508071615.08363.okuji@enbug.org>
	<857725666e3cacec7ab10a6f1d4c690d@penguinppc.org>
	<200508090836.30891.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 09 Aug 2005 15:23:18 +0200
In-Reply-To: <200508090836.30891.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Tue, 9 Aug 2005 08:36:30 +0200")
Message-ID: <87acjrqm61.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: arch-specific files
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
X-List-Received-Date: Tue, 09 Aug 2005 13:28:24 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Tuesday 09 August 2005 05:37, Hollis Blanchard wrote:
>> Since "of" is a very common English word, it is not a good file or
>> variable name. We have standardized on the full "ieee1275" for both, so
>> I have renamed this file.
>
> OK. That makes sense. Just a question: why do we still use "of" in some places 
> then? Like ofconsole.c. Why isn't it just console.c?

It can be renamed if you think it is important..  I have chosen this
name in case another type of console is required for powerpc/ieee1275.
For example on the old world mac there is no console support in open
firmware AFAIK.  But the old world port related things do belong in
powerpc/ieee1275.

--
Marco



