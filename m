Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EbPFF-0002Cz-6k
	for mharc-grub-devel@gnu.org; Sun, 13 Nov 2005 16:18:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EbPFD-0002CO-QM
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:18:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EbPFA-0002AF-BT
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:18:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EbPF7-00029w-PJ
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:18:29 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EbPF1-0007Dr-Mv
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:18:24 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 3AA35865D
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 22:16:03 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 06033-02 for <grub-devel@gnu.org>;
	Sun, 13 Nov 2005 22:16:02 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 7F7218274
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 22:16:02 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 3DEFDC045
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 22:16:02 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200511132106.37668.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 13 Nov 2005 22:16:03 +0100
In-Reply-To: <200511132106.37668.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Sun, 13 Nov 2005 21:06:31 +0000")
Message-ID: <87zmo8fdv0.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Support for including *.mk files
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
X-List-Received-Date: Sun, 13 Nov 2005 21:18:36 -0000

Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:

> Since having to edit 4 rmk files every time a system independent change is made
> is a bit silly, here is a patch to allow the common rules to be split off to
> a shared file.  I will submit a patch to do so later.
>
> Also I add ".DELETE_ON_ERROR:" to make make delete targets if there is an
> error building them.

Damn, we were talking about adding such feature today on IRC.  It's
nice to see that you did more than talking. :-)

It's just that I know very little about the build system, so I wait a
bit so people can comment on your patch.  It would be nice if you can
send in the patch that actually splits up the rmk files so I can see
why you made some changes in this patch.

Thanks,
Marco



