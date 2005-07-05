Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dpr1m-0008T0-Di
	for mharc-grub-devel@gnu.org; Tue, 05 Jul 2005 13:16:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dpr1i-0008S7-Nx
	for grub-devel@gnu.org; Tue, 05 Jul 2005 13:16:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dpr1g-0008RT-N0
	for grub-devel@gnu.org; Tue, 05 Jul 2005 13:16:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dpqwm-0006n0-Lo
	for grub-devel@gnu.org; Tue, 05 Jul 2005 13:11:00 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DpqNi-0002PI-SF
	for grub-devel@gnu.org; Tue, 05 Jul 2005 12:34:47 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 77E8B8479
	for <grub-devel@gnu.org>; Tue,  5 Jul 2005 18:26:07 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 16361-06 for <grub-devel@gnu.org>;
	Tue,  5 Jul 2005 17:31:30 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C77BB8267
	for <grub-devel@gnu.org>; Tue,  5 Jul 2005 18:26:04 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 8C04DC047
	for <grub-devel@gnu.org>; Tue,  5 Jul 2005 18:26:04 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42C85357.20500@yahoo.fr> <200507050105.54961.okuji@enbug.org>
	<87y88ltv78.fsf@student.han.nl> <200507051756.44065.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 05 Jul 2005 18:26:05 +0200
In-Reply-To: <200507051756.44065.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Tue, 5 Jul 2005 17:56:43 +0200")
Message-ID: <873bqtte1u.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: FIXME: These should be dynamically obtained from a terminal.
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
X-List-Received-Date: Tue, 05 Jul 2005 17:16:07 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Tuesday 05 July 2005 12:15, Marco Gerards wrote:
>> The menu should support all kinds of screen sizes anyway.  For example on
>> the PPC the text screen is really big.
>
> I think there are 2 different issues in a high resolution:
>
> - How to adapt the menu without making it too ugly
>
> - How to use bigger fonts
>
> When I use yaboot on my iBook, I always feel that the font is too small. It is 
> almost unreadable. So there must be a way to increase the font size.

Yes, I agree.  It is very small.  It should be possible to increase
it.

If I have the time I will write framebuffer support for GRUB 2 on the
PPC.  But my todo list is big already so I do not know when.  I hope
someone else is interested in doing this. :)

Thanks,
Marco



