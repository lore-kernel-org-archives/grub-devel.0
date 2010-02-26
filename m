Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nl74j-0006uN-1N
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2010 15:46:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nl74g-0006tY-Qk
	for grub-devel@gnu.org; Fri, 26 Feb 2010 15:46:14 -0500
Received: from [140.186.70.92] (port=42147 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nl74b-0006rf-Ui
	for grub-devel@gnu.org; Fri, 26 Feb 2010 15:46:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1Nl74a-00038A-GN
	for grub-devel@gnu.org; Fri, 26 Feb 2010 15:46:09 -0500
Received: from gateway10.websitewelcome.com ([64.5.50.8]:58522)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1Nl74a-00037o-C4
	for grub-devel@gnu.org; Fri, 26 Feb 2010 15:46:08 -0500
Received: (qmail 7817 invoked from network); 26 Feb 2010 20:48:01 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway10.websitewelcome.com with SMTP; 26 Feb 2010 20:48:01 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:Content-Transfer-Encoding;
	b=HH5oqtb7Z13tcva536LLMXsoRTvr+iFism5vNvGFSTYfNU5HVjHQ+3ITsZ84heACDPtsfaIl5dNSk90oIOjkJKl1CkaOgmjAW9Ja6B+K1OzFZtAZc5tc/VUjqxyPax5U;
Received: from c-67-185-87-185.hsd1.wa.comcast.net ([67.185.87.185]:56261
	helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>) id 1Nl74X-0008Rt-6Y
	for grub-devel@gnu.org; Fri, 26 Feb 2010 14:46:05 -0600
Date: Fri, 26 Feb 2010 12:46:02 -0800
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20100226124602.50f846ec@svelte>
In-Reply-To: <a5d587fb1002180550n2b1a05c2ja5e32174c97a3f77@mail.gmail.com>
References: <a5d587fb1002180550n2b1a05c2ja5e32174c97a3f77@mail.gmail.com>
X-Mailer: Claws Mail 3.7.2 (GTK+ 2.18.3; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gfxmenu status? [was: Serial and graphical console at the same
 time]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Feb 2010 20:46:15 -0000

On Thu, 18 Feb 2010 14:50:15 +0100
Michal Suchanek <hramrach@centrum.cz> wrote:

> On 18 February 2010 01:48, Colin Watson <cjwatson@ubuntu.com> wrote:
> > On Wed, Feb 17, 2010 at 05:37:16PM -0700, Joey Korkames wrote:
> >> Christian Auby writes:
> >>> How would I go about setting up grub2 with both serial console and
> >>> graphical console?
> >>
> >> You can't run simultaneous consoles with a stock grub2 build.
> >> The experimental branch does support it though:
> >> http://robertmh.wordpress.com/2009/12/25/multiple-grub-terminals/#comment-520
> >
> > The relevant code was merged into trunk on 2010-01-09.
> >
> 
> How does the gfxmenu work in this case?
> 
> And how does it work in the simpler cases, anyway?
> 
> Is there some documentation or at least samples?
> 
> Everywhere it's said the menu is MVC based. I am not expert on MVC but
> I don't see anything remotely reminiscent of MV separation, the wiki
> pages describe just a UI toolkit without most of the MVC parts.

I think that only the menu/menuitems are the model, but there are two
views on the menu model: (1) the text-mode menu and (2) the graphical
menu.  The GUI component model is fairly limited at this point but
there's no reason it couldn't be expanded to a wider variety of widgets
that might support MVC (for instance a text area that uses a model
separate from its view).

Regards,
Colin


