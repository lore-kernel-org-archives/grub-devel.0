Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJHyU-0000jN-At
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 16:49:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJHyT-0000j6-6X
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:49:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJHyS-0000il-FR
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:49:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJHyS-0000ib-AN
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:49:52 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CJHqe-0006Wa-G7
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:41:48 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id D32F28538
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:34:09 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 05308-09 for <grub-devel@gnu.org>;
	Sun, 17 Oct 2004 22:34:07 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 5027584D5
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:34:07 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 0C807C045
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:34:07 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <878ya8144h.fsf@marco.marco-g.com>
	<200410172228.03575.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 17 Oct 2004 20:34:10 +0000
In-Reply-To: <200410172228.03575.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 17 Oct 2004 22:28:03 +0200")
Message-ID: <874qktnkxp.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Framebuffer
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
X-List-Received-Date: Sun, 17 Oct 2004 20:49:53 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Friday 15 October 2004 15:51, Marco Gerards wrote:
>> The main thing that I want to do is creating a generic terminal
>> called "framebuffer".  On its own it is useless, but it can
>> communicate with another kind of modules, video drivers.
>
> How about having a support library like fshelp?

The same idea but the other way around.  A library is fine for me.
The main idea why I suggested videodrivers is that you really
implement drivers and not a terminal.

Thanks,
Marco



