Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D1UNE-00066y-T3
	for mharc-grub-devel@gnu.org; Wed, 16 Feb 2005 13:58:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D1UND-00066A-2M
	for grub-devel@gnu.org; Wed, 16 Feb 2005 13:58:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D1UGl-0004sp-MG
	for grub-devel@gnu.org; Wed, 16 Feb 2005 13:51:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D1UGi-0004hz-54
	for grub-devel@gnu.org; Wed, 16 Feb 2005 13:51:24 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D1Tco-0006VY-CJ
	for grub-devel@gnu.org; Wed, 16 Feb 2005 13:10:10 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 428888C47
	for <grub-devel@gnu.org>; Wed, 16 Feb 2005 19:05:11 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 01789-05 for <grub-devel@gnu.org>;
	Wed, 16 Feb 2005 19:05:10 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 6A3C58906
	for <grub-devel@gnu.org>; Wed, 16 Feb 2005 19:05:10 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 263AFC045
	for <grub-devel@gnu.org>; Wed, 16 Feb 2005 19:05:10 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200502142225.36773.okuji@enbug.org>
	<87sm3xy5iz.fsf@marco.marco-g.com>
	<200502152317.17747.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 16 Feb 2005 18:05:27 +0000
In-Reply-To: <200502152317.17747.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Tue, 15 Feb 2005 23:17:17 +0100")
Message-ID: <87ll9o4byw.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: some design issues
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
X-List-Received-Date: Wed, 16 Feb 2005 18:58:07 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Tuesday 15 February 2005 20:41, Marco Gerards wrote:
>> With 2 you mean that the function accesses the current menu all the
>> time?  Is accessing another menu useful in some cases?
>
> I don't understand the first question. As for the second question, I 
> have no idea.

What I meant is that when not passing a pointer for the context the
functions can only access the current menu, right?

--
Marco



