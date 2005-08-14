Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4RS7-0005f9-7W
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2005 18:59:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4RRt-0005cS-PT
	for grub-devel@gnu.org; Sun, 14 Aug 2005 18:59:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4RRd-0005Si-Ax
	for grub-devel@gnu.org; Sun, 14 Aug 2005 18:59:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4RRc-0005Pd-V7
	for grub-devel@gnu.org; Sun, 14 Aug 2005 18:59:09 -0400
Received: from [68.164.221.210] (helo=mailgate.ka8zrt.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4RcD-0001g6-Eq
	for grub-devel@gnu.org; Sun, 14 Aug 2005 19:10:05 -0400
Received: from pell.home.ka8zrt.com (pell.home.ka8zrt.com [192.168.0.2])
	by mailgate.ka8zrt.com (8.13.4/8.12.10) with ESMTP id j7EMsCXA028622
	for <grub-devel@gnu.org>; Sun, 14 Aug 2005 18:54:12 -0400 (EDT)
Received: from pell.home.ka8zrt.com (localhost [127.0.0.1])
	by pell.home.ka8zrt.com (8.12.10/8.12.10) with ESMTP id j7EMsBkm004113
	for <grub-devel@gnu.org>; Sun, 14 Aug 2005 18:54:11 -0400 (EDT)
Received: (from cinnion@localhost)
	by pell.home.ka8zrt.com (8.12.10/8.12.10/Submit) id j7EMsBHa004112
	for grub-devel@gnu.org; Sun, 14 Aug 2005 18:54:11 -0400 (EDT)
Date: Sun, 14 Aug 2005 18:54:11 -0400
From: Douglas Wade Needham <site.grub@ka8zrt.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050814225411.GA4037@pell.home.ka8zrt.com>
References: <42FF0C53.1070601@gmail.com>
	<20050814132946.GB27055@pell.home.ka8zrt.com>
	<200508141712.06190.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200508141712.06190.okuji@enbug.org>
User-Agent: Mutt/1.4.2i
X-Mailer-Info: http://www.math.fu-berlin.de/~guckes/mutt/
X-Editor: Emacs 20.7.1
X-Loop: cinnion@ka8zrt.com
Subject: Re: [DISCUSSION] Scripts and menus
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
X-List-Received-Date: Sun, 14 Aug 2005 22:59:38 -0000

Quoting Yoshinori K. Okuji (okuji@enbug.org):
> On Sunday 14 August 2005 15:29, Douglas Wade Needham wrote:
> > BTW...If 1.9 is supposed to be indicating that we are nearing a 2.0
> > release, I don't think that now would be the time for such a major
> > change.  After nearly 30 years of programming, one of the problems I
> > have seen in too many Open Source projects is that a release cycle is
> > supposedly started, but...
> 
> Do not care about the version number. For now, GRUB 2 is at an alpha stage. 
> Rather, you must not stop thinking how to improve GRUB 2. So I appreciate 
> that Vladimir is thinking various possibilities.
>
> Possibly, we will have to begin stabilizing GRUB 2 in near future, maybe in 6 
> months. Once we decide this, we should not make any (user-visible) 
> incompatible change, because the requirement for a boot loader is more severe 
> than other software. So, reversely, we should consider what we can change as 
> much as possible at this moment. If we miss this occasion, the next chance is 
> GRUB 3.

I agree that we should not continue to think about improvements, etc.  
However, if we are talking alpha/beta/rc stages, then we should be
talking about a release branch, into which we only put controlled
changes.  Otherwise, we will not get the stability during testing, and
the end result will likely be far from what we want, either in time or
in quality.

- Doug


