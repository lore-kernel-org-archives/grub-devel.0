Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EwGbx-000692-BW
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2006 05:20:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EwGbn-00067M-WA
	for grub-devel@gnu.org; Tue, 10 Jan 2006 05:20:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EwGbe-000666-S0
	for grub-devel@gnu.org; Tue, 10 Jan 2006 05:20:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EwGba-00064r-Hi
	for grub-devel@gnu.org; Tue, 10 Jan 2006 05:19:55 -0500
Received: from [194.109.24.30] (helo=smtp-vbr10.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EwGe1-0000cg-11
	for grub-devel@gnu.org; Tue, 10 Jan 2006 05:22:25 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr10.xs4all.nl (8.13.3/8.13.3) with ESMTP id k0AAHbGA057332
	for <grub-devel@gnu.org>; Tue, 10 Jan 2006 11:17:48 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <14954CF8-129C-4272-BAA4-762807DE765D@speakeasy.net>
	<87aces8b7k.fsf@xs4all.nl>
	<1135757326.25959.10.camel@localhost.localdomain>
	<200601091606.03959.okuji@enbug.org>
	<1136830438.16127.58.camel@localhost.localdomain>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Tue, 10 Jan 2006 11:17:37 +0100
In-Reply-To: <1136830438.16127.58.camel@localhost.localdomain> (Peter Jones's
	message of "Mon, 09 Jan 2006 13:13:58 -0500")
Message-ID: <873bjw2xq6.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Nested Function Patches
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
X-List-Received-Date: Tue, 10 Jan 2006 10:20:12 -0000

Peter Jones <pjones@redhat.com> writes:

> On Mon, 2006-01-09 at 16:06 +0100, Yoshinori K. Okuji wrote:
>> On Wednesday 28 December 2005 09:08 am, Peter Jones wrote:
>> > That's taking the very unrealistic point of view that using nested
>> > functions isn't broken.  It is, in a great many ways which have already
>> > been discussed in depth, and which you've, rather disturbingly, chosen
>> > to ignore.  Using "features" which require an executable stack is still
>> > just a bad idea.
>> >
>> > It's too bad that the grub project has chosen to ignore the pragmatic
>> > implications of code structure and style.
>> 
>> I'm sick of your FUD.
>
> There's no FUD here.  The grub project *has* chosen to ignore the
> implications of this, and you continue to do so.

I have added looking at this issue to the TODO list and written a page
with information about this issue on the wiki.  Why do you call this
ignoring?  Perhaps we do not do exactly what you want us to do, but we
are aware of the situation.  I think it is our business to deal with
in in the way we think is appropriate.

>>  If you are an engineer or programmer, show a technical 
>> reason.
>
> This is just plain insulting; I've sent you numerous patches for various
> things and tried, on several occasions fairly successfully, to cooperate
> with you.  I've got more patches which could be beneficial as well,
> though mostly they're in a state where they're not suitable for upstream
> yet, and I expect you know this if you're even paying the slightest bit
> of attention to how people are using grub.

Sorry, but what are you talking about?  I haven't seen patches for
GRUB 2 from you.  Perhaps I have missed something and we can work this
out.

Can you explain what you mean with "how people are using grub"?

> The fact that we disagree on this point hardly justifies the insinuation
> that I'm not "an engineer or a programmer".  Above that, I *have* cited
> technical reasons, and you don't seem to be interested in them.

And I would suggest we will keep this discussion technical.  I think
Okuji means that you didn't show us exactly why nested functions
should be removed.  You seem to forget that:

 a) Nested functions don't cause problems in every occasion.

 b) The GCC developers didn't consider removing nested functions.  So
    they are not deprecated or broken like you suggested.  I think
    this is what Okuji referred to when he said FUD.

 c) GRUB is just like GCC a GNU project.

>> - You feel that it is safer
>
> I haven't said anything about what I "feel", and you're putting it this
> way to try to unrealistically discredit my statements.  It is
> demonstrably safer not to have executable stacks, and I have mentioned
> that and quoted the figures to do so.  Nested functions mandate the use
> of executable stacks.  Thus, it is safer not to use nested functions.

Why don't you send an email describing these problems, or perhaps a
patch, to the GCC developers?  Your opinion how to deal with stacks
conflict with the idea how nested functions are implemented.  So these
implementation issues are a bit off-topic here, I think.  Have you
contacted the GCC developers already?  I did.

>> - Everybody is going to disable executable stacks
>
> I don't think I've said everybody, but I have said that the trend is
> towards more OSes doing this.  Is this somehow not clearly true.
>
>> Where is such a discussion in depth? Is this time before renaissance?
>
> Off the top of my head, this discussion has been pretty constant for the
> last 10 or so years on linux-kernel, and was fairly prominent in the
> last year on the mailing lists for binutils, gcc, and glibc.  It's also
> been a topic of discussion on quite a few other lists, and as far as I'm
> aware no other project has had any serious problem with making their
> stacks non-executable when there was no technical reason for them to be
> executable.  Your like of nested functions isn't a technical reason --
> you think it's pretty, and that's pretty much the end of the reasoning.

It is.

About the discussions on the linux kernel mailinglist.  I have seen
patches in the past that disable executable stacks, but don't break
nested functions.  Why weren't those used instead?  But I am afraid
that is also off-topic here.

> I'm not going to argue about if those aesthetic values are reasonable or
> not, but I will reiterate that there has been no technical reason
> presented, even when very politely without any hint of ridicule or
> chastising, for using any feature which requires an executable stack.
> So don't talk about me spreading FUD when I haven't, or of not citing
> technical reasons.  I have, and you've cited only aesthetic ones.

Those reasons are as good as any other.  If the code is somehow
crippled it will make it hard to maintain.

>> I understand the behavior of Red Hat, since Red Hat is after all a commercial 
>> entity, so it must make business from marketing point of view.
>
> You clearly do not.  It isn't *at all* about any marketing point of
> view.  Programs with executable stacks are demonstrably exploited more
> than those without, and that includes programs not foreseen to be run in
> a way where overruns could result in an exploit.  That's the real world,
> which you're ignoring.

You could also say that the people who disabled execution on the stack
ignored existing features.  Instead of changing the way trampolines
are implemented, you just have thrown the switch and disabled all
this.  As you see it is just a matter of perspective.

Too bad this discussion is rapidly heading in the wrong direction.
Perhaps we don't all agree on the direction of GRUB, but I think that
is up to the GRUB maintainers.  But certainly we need to be able and
remain to be able to discuss on issues on a technical level.

--
Marco



