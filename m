Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CI40B-0004Nn-AN
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2004 07:42:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CI409-0004NQ-FK
	for grub-devel@gnu.org; Thu, 14 Oct 2004 07:42:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CI408-0004Mo-DL
	for grub-devel@gnu.org; Thu, 14 Oct 2004 07:42:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CI408-0004Ml-BN
	for grub-devel@gnu.org; Thu, 14 Oct 2004 07:42:32 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CI3sk-0003K8-76
	for grub-devel@gnu.org; Thu, 14 Oct 2004 07:34:54 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id B97248DB0
	for <grub-devel@gnu.org>; Thu, 14 Oct 2004 13:34:53 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 28050-02 for <grub-devel@gnu.org>;
	Thu, 14 Oct 2004 13:34:52 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 019648C6F
	for <grub-devel@gnu.org>; Thu, 14 Oct 2004 13:34:52 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 624D9C045
	for <grub-devel@gnu.org>; Thu, 14 Oct 2004 13:34:49 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200410091742.27861.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 14 Oct 2004 11:34:48 +0000
In-Reply-To: <200410091742.27861.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Sat, 9 Oct 2004 17:42:20 +0100")
Message-ID: <87655djzxj.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [patch] Dynamic Loader Bugs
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
X-List-Received-Date: Thu, 14 Oct 2004 11:42:33 -0000

Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:

> 1. Gcc 3.4 will delete the module initialization and finalisation functions as 
> they appear to be unused.

Why do you use the used attribute here?  Isn't that what is default?

> 2. grub_dl_load_file contains a null pointer dereference.

Right.  I have seen this bug too.

> 3. The modules contain common symbols, which the dynamic loader can't handle.

What does this mean?  Can you give an example about this.

> 4. The dynamic loader uses the size of common symbols as their address, 
> instead of returning an error.
>
> Attached is a patch which fixes points 1 to 3.

This patch fixes 2 as well, right?

Can you fix bug #4 as well?

I hope someone else with more knowledge about modules can reply as
well.  The patch seems ok to me at first sight, but I am not too sure.

Can you please use "diff -up" next time when making a patch?  That
makes it easier to read.

Thanks,
Marco



