Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cs6p5-0005vX-Ek
	for mharc-grub-devel@gnu.org; Fri, 21 Jan 2005 17:00:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cs6om-0005qH-5h
	for grub-devel@gnu.org; Fri, 21 Jan 2005 16:59:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cs6od-0005jX-2c
	for grub-devel@gnu.org; Fri, 21 Jan 2005 16:59:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cs6oc-0005hf-P4
	for grub-devel@gnu.org; Fri, 21 Jan 2005 16:59:38 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Cs6ZQ-000332-Rg
	for grub-devel@gnu.org; Fri, 21 Jan 2005 16:43:57 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 8F5CF9061
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 22:37:43 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 15610-05 for <grub-devel@gnu.org>;
	Fri, 21 Jan 2005 22:37:41 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 7F42D85B1
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 22:37:41 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 33C08C047
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 22:37:41 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87mzv3vdvt.fsf@marco.marco-g.com>
	<200501211432.54494.okuji@enbug.org>
	<87ekgefubf.fsf@marco.marco-g.com>
	<200501212146.20829.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 21 Jan 2005 21:37:29 +0000
In-Reply-To: <200501212146.20829.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 21 Jan 2005 21:46:20 +0100")
Message-ID: <871xcefopy.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Loopback device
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
X-List-Received-Date: Fri, 21 Jan 2005 21:59:54 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

>> Unfortunately it does not work well, but I believe that is a
>> filesystem problem.  Can I commit this patch?  I will put the
>> filesystem problem on the wiki so it is documented to have a look at
>> it later.
>
> Please.

Committed and updated the wiki.

--
Marco



