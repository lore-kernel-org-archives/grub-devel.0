Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJRc5-0005jR-HM
	for mharc-grub-devel@gnu.org; Mon, 18 Oct 2004 03:07:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJRc3-0005jM-NB
	for grub-devel@gnu.org; Mon, 18 Oct 2004 03:07:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJRc3-0005jA-8v
	for grub-devel@gnu.org; Mon, 18 Oct 2004 03:07:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJRc3-0005j7-6J
	for grub-devel@gnu.org; Mon, 18 Oct 2004 03:07:23 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CJRUS-0003wt-Ih
	for grub-devel@gnu.org; Mon, 18 Oct 2004 02:59:32 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id E86A29460
	for <grub-devel@gnu.org>; Mon, 18 Oct 2004 08:56:11 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 27536-03 for <grub-devel@gnu.org>;
	Mon, 18 Oct 2004 08:56:09 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 858879451
	for <grub-devel@gnu.org>; Mon, 18 Oct 2004 08:56:07 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 0721DC046
	for <grub-devel@gnu.org>; Mon, 18 Oct 2004 08:56:07 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87pt3kj56d.fsf@marco.marco-g.com>
	<200410172237.05155.okuji@enbug.org>
	<87vfd9m5pn.fsf@marco.marco-g.com>
	<200410172342.16896.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 18 Oct 2004 06:56:10 +0000
In-Reply-To: <200410172342.16896.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 17 Oct 2004 23:42:16 +0200")
Message-ID: <87y8i4pl9x.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: NESTED_FUNC_ATTR (was: Re: iso9660 support)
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
X-List-Received-Date: Mon, 18 Oct 2004 07:07:23 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Sunday 17 October 2004 22:48, Marco Gerards wrote:
>> Do you remember how much is gained by doing this?
>
> I don't remember well, but my paper in Japanese says that it was about 
> 2KB. Since the kernel has grown a bit more since that time, I guess the 
> gain could be about 3KB in the current implementation. -mregparm=3 has 
> a significant effect on functions with a few arguments.

Nice.  Is there more interesting information like this in the Japanese
paper you wrote?  I know this is a really vague question. :/

Thanks,
Marco



