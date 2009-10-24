Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1fzz-0003F7-Ho
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 08:45:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1fzp-0003DW-Va
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:45:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1fzk-0003CY-4f
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:45:24 -0400
Received: from [199.232.76.173] (port=34656 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1fzi-0003CA-A2
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:45:19 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:53723 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N1fzh-0007Ly-Lc
	for grub-devel@gnu.org; Sat, 24 Oct 2009 08:45:18 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N1fze-0000i8-O0
	for grub-devel@gnu.org; Sat, 24 Oct 2009 14:45:15 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N1fzb-0007gM-3g
	for grub-devel@gnu.org; Sat, 24 Oct 2009 14:45:11 +0200
Date: Sat, 24 Oct 2009 14:45:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091024124511.GB28987@thorin>
References: <ca0f59980910220217p11cfeb6x75895dd6c0935d89@mail.gmail.com>
	<20091022221708.GA8123@thorin>
	<ca0f59980910230006x7ae63b7fq5e220f98dccd83ca@mail.gmail.com>
	<20091023134528.GA7119@thorin>
	<20091023140837.GX28534@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091023140837.GX28534@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Experimental branch for GRUB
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
X-List-Received-Date: Sat, 24 Oct 2009 12:45:27 -0000

On Fri, Oct 23, 2009 at 03:08:37PM +0100, Colin Watson wrote:
> On Fri, Oct 23, 2009 at 03:45:28PM +0200, Robert Millan wrote:
> > 
> > I think building deb from snapshots of this experimental branch is a good
> > idea, and it can be done in any place you see fit, BUT if a proprietary
> > solution is used, the GNU project can't endorse those (e.g. we wouldn't
> > link to them).  I haven't followed the latest developments on which parts
> > of Launchpad have been liberated.
> 
> Launchpad is entirely free software now (contrary to an earlier plan you
> may have heard of which involved holding back a couple of components;
> that plan was later discarded). I haven't thought much about whether it
> would be actively better for GRUB development, but I don't think there's
> an ideological reason preventing it nowadays.

Thank you Colin for clarifiing this.  Then I have no objection with endorsing
binary packages built with this service.

(A different question is whether we would consider them official; but this
depends on whether they originate from an official source tree, not on which
facility was used to build them)

> I'd be overjoyed to make use of Bazaar for GRUB development; I use it
> for as many Ubuntu projects as possible, and these days for most of my
> personal projects too since it generally does a good job of not getting
> in my way. It would be easiest to do so if the Debian source package
> were maintained in it too, as a straightforward branch of the
> appropriate upstream revision; that way, it would be possible to simply
> 'bzr merge' changes.

Slightly off-topic, but let's ignore that just this time ;-)

Speaking as Debian maintainer, I have no objection to it.  However, Felix
would have to agree as well.  I'm fine with staying with SVN in the Debian
package too.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


