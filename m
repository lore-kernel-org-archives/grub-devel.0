Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EwMAz-0004hN-BN
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2006 11:16:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EwMAw-0004gx-Rq
	for grub-devel@gnu.org; Tue, 10 Jan 2006 11:16:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EwMAu-0004gS-GD
	for grub-devel@gnu.org; Tue, 10 Jan 2006 11:16:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EwMAt-0004gM-Sa
	for grub-devel@gnu.org; Tue, 10 Jan 2006 11:16:44 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EwMDN-00031w-As
	for grub-devel@gnu.org; Tue, 10 Jan 2006 11:19:17 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 762E53C8971B0
	for <grub-devel@gnu.org>; Tue, 10 Jan 2006 17:47:56 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id EED623C3206CD
	for <grub-devel@gnu.org>; Tue, 10 Jan 2006 17:47:55 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 10 Jan 2006 17:14:33 +0100
User-Agent: KMail/1.7.2
References: <14954CF8-129C-4272-BAA4-762807DE765D@speakeasy.net>
	<200601091606.03959.okuji@enbug.org>
	<1136830438.16127.58.camel@localhost.localdomain>
In-Reply-To: <1136830438.16127.58.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200601101714.33951.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.500000, version=0.17.2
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
X-List-Received-Date: Tue, 10 Jan 2006 16:16:47 -0000

On Monday 09 January 2006 07:13 pm, Peter Jones wrote:
> There's no FUD here.  The grub project *has* chosen to ignore the
> implications of this, and you continue to do so.

As I said, I don't take your claim serious until you show a good reason. This 
is not ignoring but rejecting.

> This is just plain insulting; I've sent you numerous patches for various
> things and tried, on several occasions fairly successfully, to cooperate
> with you.  I've got more patches which could be beneficial as well,
> though mostly they're in a state where they're not suitable for upstream
> yet, and I expect you know this if you're even paying the slightest bit
> of attention to how people are using grub.

I'm sorry if I just forget your contribution, but I really don't remember what 
you have done under the term of cooperation.

> The fact that we disagree on this point hardly justifies the insinuation
> that I'm not "an engineer or a programmer".  Above that, I *have* cited
> technical reasons, and you don't seem to be interested in them.

I simply don't know your job, so I can't say if you are a programmer or not. 
And, I don't see any technical reason in the context of GRUB at all.

> > - You feel that it is safer
>
> I haven't said anything about what I "feel", and you're putting it this
> way to try to unrealistically discredit my statements.  It is
> demonstrably safer not to have executable stacks, and I have mentioned
> that and quoted the figures to do so.  Nested functions mandate the use
> of executable stacks.  Thus, it is safer not to use nested functions.

You have not mentioned why executable stacks are bad in GRUB. When you talk 
about them, you always start talking about other projects.

> > - Everybody is going to disable executable stacks
>
> I don't think I've said everybody, but I have said that the trend is
> towards more OSes doing this.  Is this somehow not clearly true.

OK.

> Off the top of my head, this discussion has been pretty constant for the
> last 10 or so years on linux-kernel, and was fairly prominent in the
> last year on the mailing lists for binutils, gcc, and glibc.  It's also
> been a topic of discussion on quite a few other lists, and as far as I'm
> aware no other project has had any serious problem with making their
> stacks non-executable when there was no technical reason for them to be
> executable.  Your like of nested functions isn't a technical reason --
> you think it's pretty, and that's pretty much the end of the reasoning.

I have already mentioned my technical reasons in a past mail. IIRC, you didn't 
reply to them. If you don't think they are technical, I don't understand what 
you think are technical. The question is very similar to "why we use local 
functions".

> You clearly do not.  It isn't *at all* about any marketing point of
> view.  Programs with executable stacks are demonstrably exploited more
> than those without, and that includes programs not foreseen to be run in
> a way where overruns could result in an exploit.  That's the real world,
> which you're ignoring.

Again, about other projects. I'm not interested in other projects in this 
discussion.

> If I've insulted you, I apologize, for I've had no intent on doing so.
> I do, however, continue to recognize that the grub project is ignoring
> security concerns.  I'm still dismayed over this, because I'd like grub
> to continue getting better.  And I'm going to continue trying to help
> make it so in the foreseeable future, both regarding this problem and
> others, even though I understand that some times you'll refuse to take
> what I say into account, or make some other choice.  You're free to do
> so, but insulting me because I mentioned when you've done so is really
> pretty petty.

I'm just waiting until you start thinking GRUB rather than other projects.

My feeling is that you overly extend some cases to the general principle. I 
know that executable stacks are harmful in some types of projects, in 
particular network servers, because clients may trigger buffer overrun. But 
this does not prove that they are harmful in *all* projects. Mathematically 
speaking, this is not always true, as well as setuid is not always harmful.

Also, note that I have never seen any bug report about a security hole in 
GRUB. The reason is simple; there is no way to execute arbitrary code as 
another user in GRUB. Correct me if I'm wrong.

Okuji


