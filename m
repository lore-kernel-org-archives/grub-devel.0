Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDqEU-0006m2-3W
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2007 19:25:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDqER-0006lk-GJ
	for grub-devel@gnu.org; Wed, 25 Jul 2007 19:25:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDqEQ-0006lY-3o
	for grub-devel@gnu.org; Wed, 25 Jul 2007 19:25:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDqEP-0006lV-V3
	for grub-devel@gnu.org; Wed, 25 Jul 2007 19:25:25 -0400
Received: from wx-out-0506.google.com ([66.249.82.228])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <slightlyunconventional@gmail.com>)
	id 1IDqEP-0001dG-Jw
	for grub-devel@gnu.org; Wed, 25 Jul 2007 19:25:25 -0400
Received: by wx-out-0506.google.com with SMTP id s7so321515wxc
	for <grub-devel@gnu.org>; Wed, 25 Jul 2007 16:25:25 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=VxT3/lMnOecy/SbuEDWz7pU7xXnX857qdu52KtXsqKvY57+9W8pBEsRkqndi8uV6Qq9Xj94bQpD6pfiw1vkxIDBn1xqYufHrkyHN2jAcbRaNfiMb7vwOPGuUmquRfJr89Ufj/tKRi7YZ7oDv6paRmmWeZ0Zyyux2rTrZ6JFTHR0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=Y04qMtAIzHmD0UlB+LhMbv0h+IjNKBXUUU3S8UY+xRBy8Rg5MWdYwUZkKKsV+IcI4yKBF87TlcE6Nd38Ihf+cGPnqutigegAHlH4RrCST1ZIeAvMfalU8WdtbR/xf248HE0tnE+PT/iX44UDMJ6FgATbU9KlKUpsCGstzjJl0O0=
Received: by 10.70.113.16 with SMTP id l16mr1933246wxc.1185405925016;
	Wed, 25 Jul 2007 16:25:25 -0700 (PDT)
Received: by 10.90.34.12 with HTTP; Wed, 25 Jul 2007 16:25:24 -0700 (PDT)
Message-ID: <fb412d760707251625i4fff2a57w88bfde40feda76b6@mail.gmail.com>
Date: Wed, 25 Jul 2007 18:25:24 -0500
From: "Hollis Blanchard" <hollis@penguinppc.org>
Sender: slightlyunconventional@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070725200805.GA17393@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1183565937.7721.41.camel@diesel>
	<20070710100444.GA5222@sahara.iti.upv.es>
	<20070710140823.GA8909@aragorn> <1184099550.9495.76.camel@basalt>
	<20070713220829.GA20231@aragorn> <20070724195946.GA3336@aragorn>
	<fb412d760707251051u3b07dc32l1a5642fbee9bd8b4@mail.gmail.com>
	<20070725200805.GA17393@aragorn>
X-Google-Sender-Auth: 7636c0f36f7d5d4b
X-detected-kernel: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Wed, 25 Jul 2007 23:25:28 -0000

On 7/25/07, Robert Millan <rmh@aybabtu.com> wrote:
> On Wed, Jul 25, 2007 at 12:51:27PM -0500, Hollis Blanchard wrote:
> >
> > I was indeed trying to make it absolute. GRUB is linked at 0x10000, or
> > 64KB. Add in all the modules and you still are only using a couple
> > hundred KB.
>
> But if GRUB is linked at 0x10000, how come the firmware loads it since
> that's below the 0x19111e4 limit?  (or am I missing some physical vs logical
> issue here?)

No, you are correct; obviously firmware is doing something wrong. The
question is can we accommodate it, and if so, how?

> > I don't remember *why* I was trying to make it absolute; I'm sure it
> > was to fix a problem (rather than I was bored). If we could get away
> > from this anachronistic Changelog crap, the commit message would have
> > told us exactly what we need to know.
>
> I pasted the ChangeLog entries in an earlier mail.  Do you mean the CVS commit
> message might have more information?

I mean if this were any other project I participate in, I would have
explicitly spelled out why the commit was done.

> > I *think* it was because we have a relocation problem with OSes that
> > are linked at 4MB, which is the case with Xen (and I believe yaboot).
> > If GRUB is using that memory, we simply can't load anything there.
> >
> > I think we can add some somewhat-special-case logic that says if there
> > is nothing available below HEAP_LIMIT, claim something beginning as
> > low as we can. That reduces functionality on such platforms (as
> > described above), but there's little we can do about that unless
> > firmware is fixed.
>
> So the purpose of HEAP_LIMIT is to support code that is linked at fixed
> addresses?

Yes. This includes yaboot, Xen, and Linux zImages. I think zImages
relocate themselves no matter where they were loaded though.

> > My big question is this: why is Efika firmware saying that 0x19111e4
> > (around 25MB) is the first available address?
>
> What is wrong with that?  Is it general practice that all firmwares load
> at low addresses so that non-relocatable code can be linked at 4MB or such?

Not at all. IBM pSeries firmwares load at a default of 12MB, and I've
seen others that load at the top of RAM to stay out of the way.

It's clear that Efika firmware isn't *really* using all memory below
25MB; we know this because we managed to load grub there. This
undoubtedly an Efika firmware bug, but as I described earlier I think
we can devise another workaround for it without hurting the common
case.

-Hollis


