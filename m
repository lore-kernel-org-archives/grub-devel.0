Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJI0Q-0000yA-VT
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 16:51:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJI0P-0000y1-5P
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:51:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJI0O-0000xp-P2
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:51:52 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJI0O-0000xm-Mb
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:51:52 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CJHsm-0006o3-Sm
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:44:01 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 45C5592E9
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:37:21 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 05553-07 for <grub-devel@gnu.org>;
	Sun, 17 Oct 2004 22:37:19 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 926F992AF
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:37:19 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 4C72EC047
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:37:19 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87pt3kj56d.fsf@marco.marco-g.com>
	<20041015002042.GB1434@artax.karlin.mff.cuni.cz>
	<877jpsaiho.fsf@night.trouble.net>
	<200410151040.13611.okuji@enbug.org>
	<20041017184953.GA24688@artax.karlin.mff.cuni.cz>
	<878ya5nncv.fsf@marco.marco-g.com>
	<20041017203115.GA12214@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 17 Oct 2004 20:37:22 +0000
In-Reply-To: <20041017203115.GA12214@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Sun, 17 Oct 2004 22:31:15 +0200")
Message-ID: <87zn2lm67x.fsf@marco.marco-g.com>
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
X-List-Received-Date: Sun, 17 Oct 2004 20:51:53 -0000

Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> writes:

>> I really hope install mechanisms will not be added to grub-emu in a
>> way people will all start using it.  But that is just a matter of
>> personal taste.
>> 
>
> Hmm, so you want to have grub-setup, and install mechanism in grub
> (because of some grub rescue floppy, or so). I thought there will be one
> mechanism common for both cases. (This is grub legacy feature, isn't
> it?)

Personally I have not thought a lot about how to install it.  AFAIK
grub-setup can handle any case.  Which cases are you thinking about
and how do you want to see those implemented?

Thanks,
Marco



