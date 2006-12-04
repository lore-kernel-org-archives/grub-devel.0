Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GrKRh-0002x9-9R
	for mharc-grub-devel@gnu.org; Mon, 04 Dec 2006 15:29:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GrKRf-0002uP-30
	for grub-devel@gnu.org; Mon, 04 Dec 2006 15:29:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GrKRb-0002rg-CR
	for grub-devel@gnu.org; Mon, 04 Dec 2006 15:29:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GrKRb-0002rV-84
	for grub-devel@gnu.org; Mon, 04 Dec 2006 15:29:43 -0500
Received: from [194.109.24.28] (helo=smtp-vbr8.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GrKRa-0006MW-7z
	for grub-devel@gnu.org; Mon, 04 Dec 2006 15:29:42 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id kB4KTet5019082
	for <grub-devel@gnu.org>; Mon, 4 Dec 2006 21:29:41 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1164913211.4067.46.camel@diesel> <87k61c3e94.fsf@xs4all.nl>
	<200612021815.52993.okuji@enbug.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 04 Dec 2006 21:40:30 +0100
In-Reply-To: <200612021815.52993.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sat, 2 Dec 2006 18:15:52 +0100")
Message-ID: <87y7pn1jk1.fsf@xs4all.nl>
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
X-List-Received-Date: Mon, 04 Dec 2006 20:29:47 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Thursday 30 November 2006 20:50, Marco Gerards wrote:
>> Perhaps, I was thinking about something like:
>>
>> menuentry "foo" --beep=pitch,duration
>>
>> In that case it looks like a command.
>
> I don't like this, either. My preference is to use a style sheet. How the menu 
> interface appears should be defined by a style sheet instead of commands. I 
> wanted to implement such support, but I haven't done yet.

Well, the point that I am trying to make is that I would like to use
hooks for this in some way.  So you are not agreeing with the first
alternative I suggested.  But you ignored the second alternative,
which was the most important part in my email.

Can you explain what the style sheet would look like?  In that case we
can discuss some things so we are all agree so we can work towards the
same goal.

--
Marco



