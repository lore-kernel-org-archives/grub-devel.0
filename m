Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q37Hs-00009U-6L
	for mharc-grub-devel@gnu.org; Fri, 25 Mar 2011 09:42:48 -0400
Received: from [140.186.70.92] (port=45076 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q2pL4-0006wW-6V
	for grub-devel@gnu.org; Thu, 24 Mar 2011 14:32:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kf@trixtar.org>) id 1Q2pL3-0004g1-2u
	for grub-devel@gnu.org; Thu, 24 Mar 2011 14:32:54 -0400
Date: Thu, 24 Mar 2011 14:32:54 -0400
Message-Id: <E1Q2pL3-0004g1-2u@eggs.gnu.org>
Received: from 64-141-114-112.static.dns77.com ([64.141.114.112]:39174
	helo=su5.dns77.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kf@trixtar.org>)
	id 1Q2pL0-0004fL-2z; Thu, 24 Mar 2011 14:32:50 -0400
Received: from [206.162.189.236] (helo=ironbox-m1.site)
	by su5.dns77.com with esmtpa (Exim 4.69)
	(envelope-from <kf@trixtar.org>)
	id 1Q2pKt-0000Ip-PA; Thu, 24 Mar 2011 12:32:43 -0600
From: kf@trixtar.org
To: Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F602C47A30@ex2.zuv.uni-muenchen.de>
References: <239CEBDEE83EB949A48B6DB812AA19F602C47A30@ex2.zuv.uni-muenchen.de>
X-Mailer: Sylpheed 3.1.0beta6 (GTK+ 2.20.1; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - su5.dns77.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - trixtar.org
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 64.141.114.112
X-Mailman-Approved-At: Fri, 25 Mar 2011 09:42:46 -0400
Cc: help-grub@gnu.org, grub-devel@gnu.org
Subject: Re: Full documentation for GRUB2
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
X-List-Received-Date: Thu, 24 Mar 2011 18:32:59 -0000


I agree.  I tried myself to work on it last year but like you didn't get very far and you cannot improve on any doc without intimate knowlege of the system.  Mind you I wasn't impressed by the grub1 manual either :-))

Grub is such a complex package that I'd really like to see a lot of effort go into the docs, including literal examples that serve as syntax illustrations as would be entered in the terminal at every step.

Manual writing is a separate art & science. Ideally a good manual makes it impossible for the reader to walk away without having at least understood everything on first reading regardless of mother tongue or cuture.  And THAT is no small task.  




On Thu, 24 Mar 2011 16:06:18 +0100
"Treutwein Bernhard" <Bernhard.Treutwein@Verwaltung.Uni-Muenchen.DE> wrote:

> Hi Bill & Robert,
> 
> [...]
> > > Is there some complete official documentation of GRUB2, or is GRUB2 full
> > > documentation only in source code?;-)
> >
> > I think the Grub2 developers would welcome volunteers to help write
> > documentation.
> 
> this is kind of a hen & egg problem.
> 
> I would love to help improving the documentation (as I did already for
> Grub Legacy), but I have no idea where to start. Currently I see that 
> the "official" Grub Manual is in a difficult state. It appears to me
> that it is a copy of the Grub Legacy manual, where some parts are
> updated others are plainly wrong (due to being only copied), e.g.
> the remark in the second paragraph of chapter 3 Installation
> http://www.gnu.org/software/grub/manual/grub.html#Installation
> where it is stated that you could install grub by running grub
> itself from a floppy, which isn't possible with Grub 2 anymore.
> 
> I have no idea how I can find out how to use modules where I 
> have to guess how to use them. There was a nice remark on
> by phcoder on the request list that there are usb mass storage
> and uhci & ehci modules, which I tried and I was able to confirm
> that insmod'ing uhci.mod and usbms.mod on a system, which is not
> able to boot via bios from usb, enabled this system to boot
> from usb by chainloading (usb0)+1. But it is very time consuming
> and frustrating to experiment with different modules just for 
> documentation.
> 
> How can I find out more information about the modules?
> 
> Is digging into the source an option, is documentation available
> there in comments? I was not able to browse source in Savannah's
> Bazaar since this option is apparently broken?
> 
> BTW: I ask for mercy for cross-posting this to help-grub and grub-devel
>      but I am really unsure where it should go ...
> 
> regards
> --
>   Bernhard Treutwein
> 
> _______________________________________________
> Help-grub mailing list
> Help-grub@gnu.org
> http://lists.gnu.org/mailman/listinfo/help-grub

