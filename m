Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4jSd-00029a-VZ
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2005 14:13:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4jSa-00027l-SP
	for grub-devel@gnu.org; Mon, 15 Aug 2005 14:13:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4jSX-00026O-UU
	for grub-devel@gnu.org; Mon, 15 Aug 2005 14:13:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4jPr-0000xe-Ke
	for grub-devel@gnu.org; Mon, 15 Aug 2005 14:10:32 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4j8q-0001Rp-4L
	for grub-devel@gnu.org; Mon, 15 Aug 2005 13:52:56 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 542FF86FF
	for <grub-devel@gnu.org>; Mon, 15 Aug 2005 19:37:06 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 17211-07 for <grub-devel@gnu.org>;
	Mon, 15 Aug 2005 19:37:03 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id D938487B9
	for <grub-devel@gnu.org>; Mon, 15 Aug 2005 19:37:03 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 98489C046
	for <grub-devel@gnu.org>; Mon, 15 Aug 2005 19:37:03 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42FF0C53.1070601@gmail.com> <200508141635.29675.okuji@enbug.org>
	<42FF6B6D.4050403@gmail.com> <200508142001.25893.okuji@enbug.org>
	<42FF8DB7.10700@gmail.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 15 Aug 2005 19:37:09 +0200
In-Reply-To: <42FF8DB7.10700@gmail.com> (Vladimir Serbinenko's message of
	"Sun, 14 Aug 2005 20:30:15 +0200")
Message-ID: <87vf27xfsq.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [DISCUSSION] Scripts and menus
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
X-List-Received-Date: Mon, 15 Aug 2005 18:13:21 -0000

Vladimir Serbinenko <phcoder@gmail.com> writes:

Hi Vladimir,

> Ok. At this moment I have one thing to do that will be approximately
> finished
> on Thursday and then I'll do it (on next Monday I suppose my assignment
> will be finished)
>
> Is it ok to create bison parser that will parse command by command and
> create a pseudocode at output that can be easily executed?

It would be nice if you could post your flex/bison code first.  In
that case we can discuss the syntax and how to fill in the
implementation before continuing.  I think being able to verify the
input before getting output is a big enough task to start with.

Thanks,
Marco



