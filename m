Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dl9yM-0001fA-RR
	for mharc-grub-devel@gnu.org; Wed, 22 Jun 2005 14:29:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dl9yK-0001eo-PA
	for grub-devel@gnu.org; Wed, 22 Jun 2005 14:29:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dl9wX-000127-Eg
	for grub-devel@gnu.org; Wed, 22 Jun 2005 14:27:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dl9wJ-0000l2-Qq
	for grub-devel@gnu.org; Wed, 22 Jun 2005 14:27:08 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dl9ki-0006QY-6c
	for grub-devel@gnu.org; Wed, 22 Jun 2005 14:15:08 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 084E38458
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 20:10:09 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 19370-09 for <grub-devel@gnu.org>;
	Wed, 22 Jun 2005 19:13:45 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 2C250850E
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 20:10:06 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 7B569C046
	for <grub-devel@gnu.org>; Wed, 22 Jun 2005 20:09:56 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050621231410.GA26213@miracle>
	<200506221730.42997.okuji@enbug.org> <87r7eucqb0.fsf@student.han.nl>
	<200506221914.18800.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 22 Jun 2005 20:09:54 +0200
In-Reply-To: <200506221914.18800.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Wed, 22 Jun 2005 19:14:18 +0200")
Message-ID: <87is06clfx.fsf@student.han.nl>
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
X-List-Received-Date: Wed, 22 Jun 2005 18:29:13 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Wednesday 22 June 2005 18:24, Marco Gerards wrote:
>> With --ignore-space-change you sometimes miss changes that were made
>> on purpose.
>
> OK, then how about --ignore-blank-lines?
>
> Personally I do not care about including space changes in a patch. But if you 
> really hate it, I believe that we should define a rule here, like always 
> removing trailing spaces. Honestly speaking, I'd like to say, "Don't care too 
> much".

In that case I will just stop nagging, unless blank lines are changed
in files that do not have other changes or when it makes a patch
really hard to read.  Is that fine for you?

Thanks,
Marco



