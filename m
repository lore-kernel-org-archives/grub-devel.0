Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuTJy-0003qt-TX
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2006 07:34:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuTJx-0003pz-Ht
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:34:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuTJv-0003p9-P0
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:34:49 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuTJv-0003p3-He
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:34:47 -0500
Received: from [194.109.24.34] (helo=smtp-vbr14.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuTJu-0003jM-Pn
	for grub-devel@gnu.org; Wed, 13 Dec 2006 07:34:47 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr14.xs4all.nl (8.13.8/8.13.8) with ESMTP id kBDCYjeX005584
	for <grub-devel@gnu.org>; Wed, 13 Dec 2006 13:34:45 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1164913211.4067.46.camel@diesel>
	<200612021815.52993.okuji@enbug.org> <87y7pn1jk1.fsf@xs4all.nl>
	<200612052102.58151.okuji@enbug.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 13 Dec 2006 13:45:57 +0100
In-Reply-To: <200612052102.58151.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Tue, 5 Dec 2006 21:02:57 +0100")
Message-ID: <874ps00xru.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: grub2 accessibility: beeps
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
X-List-Received-Date: Wed, 13 Dec 2006 12:34:49 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Monday 04 December 2006 21:40, Marco Gerards wrote:
>> Well, the point that I am trying to make is that I would like to use
>> hooks for this in some way.  So you are not agreeing with the first
>> alternative I suggested.  But you ignored the second alternative,
>> which was the most important part in my email.
>
> You look so offensive to me. Did I ignore it? No! I only didn't mention any 
> opinion about that.

I am not offensive at all, why would I be?  I am merely saying that
your reply is on a part of the email that I do not consider relevant,
while the relevant part is ignored, at least in your reply.  I just
hope you will react on the other part as well, when you have the time.

>> Can you explain what the style sheet would look like?  In that case we
>> can discuss some things so we are all agree so we can work towards the
>> same goal.
>
> I think you remember that I wanted to use a kind of style sheet to specify a 
> fancy menu interface. This fits to the beeping issue. For now, I really don't 
> care how it looks like, as long as it is easy even for non-programmers. I use 
> a CSS-like syntax as an example:

[...]

> I didn't mention anything about your idea on hooks, because I only want to 
> separate visual or sound effects from the config file itself. I don't care so 
> much about the underlying implementation, whether it uses hooks or not. 
> That's because I bet that how to boot operating systems is independent of how 
> the menu looks.

Well, what I proposed is using hooks so you can program the behavior
instead of describing it in some kind of syntax.  A scripting language
is always more expressive than syntax (like arguments as Hollis
proposed, or your style sheet).

But I do think your style sheet proposal is useful, for example for
defining the visual layout of the menu.  Perhaps it can also be used
someway to communicate with the scripts behind the hooks.  But I do
not think it is useful to describe behavior in the style sheet because
this is what scripts are for.

--
Marco



