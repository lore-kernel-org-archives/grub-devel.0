Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BdW92-0003NF-8n
	for mharc-grub-devel@gnu.org; Thu, 24 Jun 2004 11:28:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BdW8x-0003N0-9n
	for grub-devel@gnu.org; Thu, 24 Jun 2004 11:28:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BdW8v-0003Lt-J7
	for grub-devel@gnu.org; Thu, 24 Jun 2004 11:28:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BdW8v-0003Lq-Fc
	for grub-devel@gnu.org; Thu, 24 Jun 2004 11:28:01 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BdW71-00078z-K5
	for grub-devel@gnu.org; Thu, 24 Jun 2004 11:26:03 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 163328254
	for <grub-devel@gnu.org>; Thu, 24 Jun 2004 17:26:03 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 20017-03 for <grub-devel@gnu.org>;
	Thu, 24 Jun 2004 17:26:01 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 91145822F
	for <grub-devel@gnu.org>; Thu, 24 Jun 2004 17:26:01 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 9C921C045
	for <grub-devel@gnu.org>; Thu, 24 Jun 2004 16:26:00 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622114156.GB21527@artax.karlin.mff.cuni.cz>
	<874qp3wda0.fsf@marco.marco-g.com>
	<20040623115827.GA13787@artax.karlin.mff.cuni.cz>
	<87hdt2cj8y.fsf@marco.marco-g.com>
	<20040624084402.GA31040@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 24 Jun 2004 17:26:05 +0200
In-Reply-To: <20040624084402.GA31040@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Thu, 24 Jun 2004 10:44:02 +0200")
Message-ID: <87r7s5dlki.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: normal mode chainloader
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
X-List-Received-Date: Thu, 24 Jun 2004 15:28:03 -0000

ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr) writes:

>> I have still some questions about the patch.  How do both loaders
>> (that is both in normal mode and rescue mode) find the generic
>> chainloader?  If I understand it correctly, the chain.mod depends on
>> _chain.mod, but how does this work?
>
>
> The chain.mod (normal mode chainloader) contains only the code for
> parsing arguments (static chainloader_command()).
> This function calls symbol (grub_chainloader_cmd() that is in _chain.mod
> (rescue mode chainloader), which does all the work.
> In _chain.mod the function that impements rescue command chainloader
> (grub_rescue_cmd_chainloader()) was splitted to function that does
> argument paring, and the already mentioned function
> (grub_chainloader_cmd()) that does the work.

But how is _chain loaded?  If it is not in core you can not call those
functions, right?

What do you think about what I proposed (with #ifdef)?  I don't think
such hard dependency would be right, if that would be the case.

Thanks,
Marco



