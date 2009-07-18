Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSERp-0003NF-Gi
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 14:15:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSERm-0003Mx-Pp
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:15:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSERh-0003Jt-7s
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:15:45 -0400
Received: from [199.232.76.173] (port=39934 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSERh-0003Jn-2F
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:15:41 -0400
Received: from aybabtu.com ([69.60.117.155]:49297)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MSERg-00022U-LH
	for grub-devel@gnu.org; Sat, 18 Jul 2009 14:15:40 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSDMG-00034F-AT
	for grub-devel@gnu.org; Sat, 18 Jul 2009 19:06:01 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSERY-0003Si-9s
	for grub-devel@gnu.org; Sat, 18 Jul 2009 20:15:32 +0200
Date: Sat, 18 Jul 2009 20:15:32 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090718181532.GB8867@thorin>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
	<20090714175752.GC10523@thorin> <1247594966.26209.1.camel@mj>
	<ca0f59980907141117s55a4ba09v1776f34163387e4d@mail.gmail.com>
	<20090716152313.GA6771@thorin>
	<d7ead6de0907160910q49597440u7b2cb5aa243e4e2@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0907160910q49597440u7b2cb5aa243e4e2@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: please stop this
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
X-List-Received-Date: Sat, 18 Jul 2009 18:15:47 -0000

On Thu, Jul 16, 2009 at 06:10:48PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >
> > Usually, I only go through the trouble of implementing things when it's
> > clear they will be merged in some form.  But I understand it's not
> > the same for everyone.  So if I missunderstood, please accept my apology.
> In some cases actually implementing something is needed to know
> whether it will give an advantage

Agreed, in some cases it helps.

> > In any case, this kind of changes need wider consensus, and including the
> > maintainers in it.
> The problem is that most comments are in the form "maybe I agree maybe
> I don't". Such kind of discussions may never result in consensus.
> Useful patches lying in bitrot somewhere on the list is unfortunately
> something common. We need a better organisation and more dynamism if
> we want project to advance. New maintainer can make these changes
> happen. And generally I tend to accept a rule "absent person is wrong
> and agrees". Not because I don't respect other people but just because
> I don't see why project would eternally wait for someone to come by. I
> think that main rules are Sane-o-cracy and Do-o-cracy: As long as
> choice is sane and expandable doer decides

I agree we need better organisation, but I don't think even more dynamism is
the answer.  Actually I think we've got _more_ dynamism than we can handle
(I don't think dynamism is bad, but we have to acknowledge our limits).

Some people do lots of work, sometimes things we obviously want, and
sometimes design changes that need careful review and analisys.  The
problem is that our resources to do the latter are not a la par with the
amount of contribution we receive.

What we have now is that often a single person comes up with an idea that
changes GRUB in significant ways, it is proposed, and because we lack the
resources to review it it's not reviewed, or only barely so.  Then the
"absent person is wrong and agrees" rule prevails, change is merged, and
we may later find that this is not really what we wanted.

Marco's been in Catalonia this week.  Last thursday he came to Barcelona and
we had some talk about the situation with GRUB.  I can assure you that he's
concerned about this.  He sees this "maintainer's not here so let's do what
ever we want" approach as a problem, although it's pretty understandable
given the situation (he acknoledges that as well).

> >  And in general, I think we should hold off from big
> > restructuring at this time.  Using branches is a good idea IMHO (be it
> > "someone's branch" or "pupa2" or whatever).
> Having too many branches per developer may prevent GRUB from being
> GRand and Unified.

I think the "Unified" means it supports multiple filesystems, the Multiboot
standard, etc, allowing it to support a wide variety of OSes.  But it's just
a word anyway...

IMO, branches are useful sometimes, because they make it easier to experiment
with new things without risk of breaking our core functionality.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


