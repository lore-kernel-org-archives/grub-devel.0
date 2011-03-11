Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PxzW5-0000fJ-SX
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2011 05:24:17 -0500
Received: from [140.186.70.92] (port=53874 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PxzW0-0000cB-Jq
	for grub-devel@gnu.org; Fri, 11 Mar 2011 05:24:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <erlend.hoel@gmail.com>) id 1PxzVy-0006ja-Mq
	for grub-devel@gnu.org; Fri, 11 Mar 2011 05:24:11 -0500
Received: from mail-gx0-f169.google.com ([209.85.161.169]:37205)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <erlend.hoel@gmail.com>) id 1PxzVy-0006jQ-KT
	for grub-devel@gnu.org; Fri, 11 Mar 2011 05:24:10 -0500
Received: by gxk23 with SMTP id 23so75633gxk.0
	for <grub-devel@gnu.org>; Fri, 11 Mar 2011 02:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=TihJcowTGssT+l9YnQVjHtSm+m1TNrdZSaNhBxCa+n8=;
	b=K3jOy6vQebPQD0PCS1NFwEnpSDVZemVMLliI5Gb9BT/FSmqJprdv1MNhRxGHv2YjTG
	XYiWCowvcv5lg5pcE3eQhWIBvf21qAWds8kQGyeuYE4gJEuT50PVFiG/Yyp1qtTP39zb
	4GGI95fz6z1gOzgTR3218IBoBqxP31CAMYX6s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=GSK4WnLJZ3+a7NIkh5T4MtoWHR/4tbGAb1XUcFniU4qVw5+iLOC7NNF4ZxS5TqYt0S
	SNt2xS2aIkUZo5itI8kU21fWeLVZwvQtsyH1irUMP0q6K1ysjfQSGS1YZr5Berv37ffR
	z6Vnvlcc172kSxFBSGMiKlHdwSG7MxF7YgSCE=
MIME-Version: 1.0
Received: by 10.100.18.14 with SMTP id 14mr964108anr.144.1299839049501; Fri,
	11 Mar 2011 02:24:09 -0800 (PST)
Received: by 10.100.207.7 with HTTP; Fri, 11 Mar 2011 02:24:09 -0800 (PST)
Date: Fri, 11 Mar 2011 11:24:09 +0100
Message-ID: <AANLkTi=OW219tTY=Lg++4=4MXfjjtx3=Q_XR9=4=2A6r@mail.gmail.com>
From: Erlend Hoel <erlend.hoel@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.169
Subject: Hybrid MBR support in GRUB2!
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 11 Mar 2011 10:24:15 -0000

### IF BORED OR IMPATIENT, SKIP THIS PART! :-) ###

First of all, hello everybody!  This is my first post to grub-devel.
I've done a bit of reading in the archives and tried some searches,
but I couldn't find that the question I am about to asked has been
asked already, or indeed, whether it's been answered.

Is it possible to "force" GRUB to do old-style parttool operations on
the MBR header even if a GPT is detected?  In other words, to
manipulate a Hybrid MBR.

Lest you ask yourself "Who would want to do that and why?" let me
describe my situation:  I'm trying to multiboot Windows XP, Windows 7
(32-bit), Windows 7 (64-bit), Mac OS X Snow Leopard 10.6.6, Ubuntu
Desktop 10.10 (64-bits), CentOS 5.5 ... for starters. :-)

I'm going to pause for a moment just to address any potential "Well
that's just crazy" and/or "That's not what we intended GRUB for" type
of comments.  Although if that's your first impulse, then, fair
enough.  But really, isn't GRUB about providing choice?  And if that's
(at least partially) true, then isn't *more* choice an even *better*
choice? :-P  I bring this up because I've seen signs that GRUB is
trying to move away from chainloading, and while I understand that
from a "purity of design" point of view, the reality is that booting
several "impure" operating systems in parallel on the same computer
seems to give at least this user a greater satisfaction than a pure
design.

So, with all that groundwork in place (and forgive me for wasting your
time thus far):

### SKIP TO HERE! ###

It seems to me that GRUB detects a GUID partition table and
automatically prefers it over the MBR even if the latter is a
so-called "Hybrid MBR", and that is even if I specifically do not
"insmod part_gpt".

The problem with that is that I can't use parttool to perform
operations on the (fake) MBR entries so that I can hide/unhide the
only-MBR-aware OS'es from each other.

### SKIP THE REST IF YOU LIKE, IT'S MORE CHATTY STUFF ###

I'm aware of the possible workaround of basically dropping GPT and
going back to MBR.  But ... The reason I'm using GPT in the first
place is ... well, I like it! :-)

And Mac OS X required GPT when I was installing.  I've seen (mentioned
here:  http://refit.sourceforge.net/myths/ at the part that says
"Myth: Mac OS X requires GPT") that I could do my install on a GPT
partition and then clone the whole thing back to a MBR partition,
though I haven't tested it, and I don't know if it means that Mac OS X
would boot from a logical partition within an extended MBR partition.
In any case, that seems like a bigger step backward than getting GRUB
to do what I'd like.

### EMAIL ENDS BELOW! ###

Is something like this already possible today, in ways I haven't
discovered?  If not, is something like this planned?  If not, how much
work would it be to enable it?  (if I'm lucky, it's just a question of
disabling a "are we on a GPT or an MBR" inside parttool -- if I'm
unlucky, it means duplication of data structures if GRUB currently
either only loads and relates to the MBR _or_ the GPT table)

Thanks for your time.  Sorry for my long-windedness;  I tried to
mitigate it with helpful clauses. :-)

Best regards,
Erlend

