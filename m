Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICbNL-000384-1f
	for mharc-grub-devel@gnu.org; Sun, 22 Jul 2007 09:21:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICbNI-00037x-JM
	for grub-devel@gnu.org; Sun, 22 Jul 2007 09:21:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICbNG-00037l-5s
	for grub-devel@gnu.org; Sun, 22 Jul 2007 09:21:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICbNG-00037i-0l
	for grub-devel@gnu.org; Sun, 22 Jul 2007 09:21:26 -0400
Received: from smtp-vbr11.xs4all.nl ([194.109.24.31])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1ICbNF-00057j-LW
	for grub-devel@gnu.org; Sun, 22 Jul 2007 09:21:25 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr11.xs4all.nl (8.13.8/8.13.8) with ESMTP id l6MDLOPQ009227
	for <grub-devel@gnu.org>; Sun, 22 Jul 2007 15:21:25 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <9f50a7a00707070853i459cfe90h7f2c2c51d7123266@mail.gmail.com>
	<87lkdsccco.fsf@lab.ossystems.com.br>
	<9f50a7a00707080125x37f55b59t27300292bb085be7@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 22 Jul 2007 15:22:59 +0200
In-Reply-To: <9f50a7a00707080125x37f55b59t27300292bb085be7@mail.gmail.com>
	(Jerone Young's message of "Sun, 8 Jul 2007 03:25:37 -0500")
Message-ID: <87d4ykfu8c.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: [RFC] [PATCH] Add multiboot 2 capabilities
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
X-List-Received-Date: Sun, 22 Jul 2007 13:21:29 -0000

"Jerone Young" <jerone@gmail.com> writes:

> Will do the changes for the coding style (good point).

Do you want me to wait with the review until you did this?  At first
sight I noticed a few GCS related issues.

Is this code completely up-to-date with the draft on the wiki?

I do not mind getting this code into CVS, even while the draft is
unfinished.  This way we can make sure it will not suffer from
bitrot.  Okuji, do you agree?

--
Marco



