Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C5tMR-0002gp-Ox
	for mharc-grub-devel@gnu.org; Fri, 10 Sep 2004 17:55:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C5tMQ-0002ge-2C
	for grub-devel@gnu.org; Fri, 10 Sep 2004 17:55:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C5tMO-0002gK-Dz
	for grub-devel@gnu.org; Fri, 10 Sep 2004 17:55:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C5tMO-0002gA-9Z
	for grub-devel@gnu.org; Fri, 10 Sep 2004 17:55:12 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C5tGx-0008K3-8I
	for grub-devel@gnu.org; Fri, 10 Sep 2004 17:49:35 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id EF0388CEC
	for <grub-devel@gnu.org>; Fri, 10 Sep 2004 23:49:14 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 00557-06 for <grub-devel@gnu.org>;
	Fri, 10 Sep 2004 23:49:13 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C548C8CE1
	for <grub-devel@gnu.org>; Fri, 10 Sep 2004 23:49:13 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 79022C045
	for <grub-devel@gnu.org>; Fri, 10 Sep 2004 23:49:13 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200409102249.52916.okuji@enbug.org>
	<87fz5pvmux.fsf@marco.marco-g.com>
	<200409102340.58376.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 10 Sep 2004 21:49:21 +0000
In-Reply-To: <200409102340.58376.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 10 Sep 2004 23:40:58 +0200")
Message-ID: <87brgdvlpa.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: menu enchancement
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
X-List-Received-Date: Fri, 10 Sep 2004 21:55:14 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Friday 10 September 2004 23:24, Marco Gerards wrote:
>> > - Saving a boot entry
>>
>> Was this possible on GRUB Legacy?  How does this work?
>
> Oh, you don't know? I'm really surprised, since it was discussed many 
> times on bug-grub.
>
> The current implementation uses a file on a filesystem as a storage to 
> record an entry. Please take a look at the section "How to make your 
> system robust" in the manual. It should be interesting, IMO.

Sure, I will do that.  I think that was around a period I was very
busy and did not read all the emails there in detail.

>> > - Graphical interface
>>
>> I hope the user interface will be modular some way.  Of course this
>> means I am willing to work on this.
>
> I agree. But, honestly, I don't know how to make it better. ;)

That is something to think about.  It will be fun. :)

>> This is something that is important to me.  The console on the
>> powerbook I have is a lot bigger than 80x25.  So this is on my
>> personal todo already.
>
> If yours is larger, there should be no problem... Do you want to use it 
> from corner to corner? It sounds "too much" for me...

No, but it just has to work properly.  I think an interface to get the
dimensions is the best.

> BTW, I wrote a summary of commands in the wiki. If you find out anything 
> wrong, please fix it!

Sure!

Thanks,
Marco



