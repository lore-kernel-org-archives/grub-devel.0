Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DlBva-0006db-Pu
	for mharc-grub-devel@gnu.org; Wed, 22 Jun 2005 16:34:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DlBvY-0006by-UF
	for grub-devel@gnu.org; Wed, 22 Jun 2005 16:34:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DlBvY-0006bV-3E
	for grub-devel@gnu.org; Wed, 22 Jun 2005 16:34:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DlBsV-0005o4-52
	for grub-devel@gnu.org; Wed, 22 Jun 2005 16:31:19 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DlBf2-0005F0-2k
	for grub-devel@gnu.org; Wed, 22 Jun 2005 16:17:24 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id EFF918EA5
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 22:14:08 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 30681-03 for <grub-devel@gnu.org>;
	Wed, 22 Jun 2005 21:17:45 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 8C6768E98
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 22:14:05 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id DA3E2C048
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 22:14:03 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050621231410.GA26213@miracle>
	<200506221914.18800.okuji@enbug.org> <87is06clfx.fsf@student.han.nl>
	<200506222107.50112.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 22 Jun 2005 22:14:17 +0200
In-Reply-To: <200506222107.50112.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Wed, 22 Jun 2005 21:07:49 +0200")
Message-ID: <87aclicfom.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [patch] printf long format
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
X-List-Received-Date: Wed, 22 Jun 2005 20:34:29 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Wednesday 22 June 2005 20:09, Marco Gerards wrote:
>> In that case I will just stop nagging, unless blank lines are changed
>> in files that do not have other changes or when it makes a patch
>> really hard to read.  Is that fine for you?
>
> No problem.
>
> BTW, is there any way to have Emacs to remove trailing space when saving? As 
> far as I know, this is possible with before_save_hook, but this requires 
> modifying .emacs. Instead, I'd like to specify this within source files like 
> this:
>
> /*
>  * Local variables:
>  * delete-trailing-whitespace: t
>  * End:
>  */
>
> I guess not possible at the moment...

Why not?

I don't have any objections to changing my .emacs either.

Thanks,
Marco



