Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDl1L-0002cz-SK
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2007 13:51:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDl1I-0002cj-QI
	for grub-devel@gnu.org; Wed, 25 Jul 2007 13:51:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDl1F-0002cT-Pb
	for grub-devel@gnu.org; Wed, 25 Jul 2007 13:51:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDl1F-0002cK-31
	for grub-devel@gnu.org; Wed, 25 Jul 2007 13:51:29 -0400
Received: from wx-out-0506.google.com ([66.249.82.238])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <slightlyunconventional@gmail.com>)
	id 1IDl1E-0004yY-L9
	for grub-devel@gnu.org; Wed, 25 Jul 2007 13:51:28 -0400
Received: by wx-out-0506.google.com with SMTP id s7so249025wxc
	for <grub-devel@gnu.org>; Wed, 25 Jul 2007 10:51:28 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:sender:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=EqqNI1c/LYEN/Yph8PBFr7/Odstnk7unE30VofdmrZg9OacjpcP7edL52fBkAgwn+8y5nt4Qr6BHc1dwWLchgfhLcZgugPoM//txm3nxWTtbAd8tqrfOI6mVzvRQBjkehQ0FCqunDEAVcVJBlbV1/eZBYwZjxm3m5Yl7XOCC5qM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:sender:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=Y5X0ehDiTcAbfCfOwiIji6hFHj6jB298iTGteKCon4oM067YO1sJrWbvqldSPK5kXWgxwY3wSvFX50m8Ii/yHNpEdqkyTCOfF0BJUyHvKAmF92MFWYYF7360WR+Y96YKWJYUiU2MLmbDrFPGYnwljhul3OQKie+UPV7onGhqyRQ=
Received: by 10.90.49.1 with SMTP id w1mr884240agw.1185385887908;
	Wed, 25 Jul 2007 10:51:27 -0700 (PDT)
Received: by 10.90.34.12 with HTTP; Wed, 25 Jul 2007 10:51:27 -0700 (PDT)
Message-ID: <fb412d760707251051u3b07dc32l1a5642fbee9bd8b4@mail.gmail.com>
Date: Wed, 25 Jul 2007 12:51:27 -0500
From: "Hollis Blanchard" <hollis@penguinppc.org>
Sender: slightlyunconventional@gmail.com
To: "Robert Millan" <rmh@aybabtu.com>
In-Reply-To: <20070724195946.GA3336@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1183565937.7721.41.camel@diesel>
	<20070710100444.GA5222@sahara.iti.upv.es>
	<20070710140823.GA8909@aragorn> <1184099550.9495.76.camel@basalt>
	<20070713220829.GA20231@aragorn> <20070724195946.GA3336@aragorn>
X-Google-Sender-Auth: 1429a64f35eb5d68
X-detected-kernel: Linux 2.6 (newer, 2)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: memory management issue (Re: another regression on Efika)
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
X-List-Received-Date: Wed, 25 Jul 2007 17:51:33 -0000

On 7/24/07, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Jul 14, 2007 at 12:08:30AM +0200, Robert Millan wrote:
> > On Tue, Jul 10, 2007 at 03:32:30PM -0500, Hollis Blanchard wrote:
> > > > > In short, whatever is causing these crashes is not only an Efika issue.
> > > > > I suspect Apple, or Apple powerbooks at least, are also affected. I got
> > > > > Sjoerd to try this on his powerbook, and he confirms this fixes for him.
> > > > > Paul also tried, with the same results. Not all the powerbooks are the
> > > > > very same model, there are different model revisions involved.
> > > >
> > > > The error Jordi was seeing before reverting your commits was very similar to
> > > > what I get on my Efika (something like "claim failed").
> > > >
> > > > Hollis, do you still think this is a firmware bug?
> > >
> > > Could somebody please debug it and report back if it is really a GRUB
> > > issue? It could be as simple as adjusting the link address, or it could
> > > mean instrumenting grub_available_iterate() and checking that output
> > > with the contents of /memory/available.
> >
> > It turns out that grub_claim_heap() was asked to claim a region that starts
> > after the heap limit.  The start address (0x19111e4) is correctly obtained
> > from /memory/available.
> >
> > Should heap limit be increased?
>
> The attached patch fixes the problem for Efika, although I'm not 1:1 sure of
> its correctness.
>
> It seems to me that heaplimit is meant to be used as a relative offset, not
> as an absolute memory address.  This makes the current code fail when the
> start address in /memory/available is higher than heaplimit, and I don't
> think there's anything that can grant us this won't happen.  From this POV,
> it's clear that moving from relative to absolute address is wrong.
>
> OTOH, your commit indicates (as per variable names, etc) that this change
> was done intentionally; so I have to assume there would be a reason for that.
> Please can you clarify?
>
> Btw, the attached patch doesn't fix the problem for Jordi (Mac).  Maybe
> we're talking about two separate bugs after all.

I was indeed trying to make it absolute. GRUB is linked at 0x10000, or
64KB. Add in all the modules and you still are only using a couple
hundred KB.

I don't remember *why* I was trying to make it absolute; I'm sure it
was to fix a problem (rather than I was bored). If we could get away
from this anachronistic Changelog crap, the commit message would have
told us exactly what we need to know.

I *think* it was because we have a relocation problem with OSes that
are linked at 4MB, which is the case with Xen (and I believe yaboot).
If GRUB is using that memory, we simply can't load anything there.

I think we can add some somewhat-special-case logic that says if there
is nothing available below HEAP_LIMIT, claim something beginning as
low as we can. That reduces functionality on such platforms (as
described above), but there's little we can do about that unless
firmware is fixed.

My big question is this: why is Efika firmware saying that 0x19111e4
(around 25MB) is the first available address?

BTW, does Jordi have any details on this Mac problem?

-Hollis


