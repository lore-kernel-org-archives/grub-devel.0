Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbgbX-000754-9S
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2009 16:08:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbgbW-00074a-5L
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:08:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbgbR-00070e-J5
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:08:53 -0400
Received: from [199.232.76.173] (port=50700 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbgbR-00070S-Dm
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:08:49 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:39212 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MbgbQ-0001BM-Si
	for grub-devel@gnu.org; Thu, 13 Aug 2009 16:08:49 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MbgbO-0000NB-6O
	for grub-devel@gnu.org; Thu, 13 Aug 2009 22:08:47 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MbgbK-0005t5-N5
	for grub-devel@gnu.org; Thu, 13 Aug 2009 22:08:42 +0200
Date: Thu, 13 Aug 2009 22:08:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090813200842.GD22130@thorin>
References: <20090810103811.GO11691@riva.ucam.org>
	<20090810114450.GH9344@thorin>
	<20090810115505.GT11691@riva.ucam.org>
	<20090810151031.GA11134@thorin>
	<20090813094548.GH11691@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090813094548.GH11691@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Integrate hiddenmenu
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
X-List-Received-Date: Thu, 13 Aug 2009 20:08:54 -0000

On Thu, Aug 13, 2009 at 10:45:48AM +0100, Colin Watson wrote:
> On Mon, Aug 10, 2009 at 05:10:31PM +0200, Robert Millan wrote:
> > On Mon, Aug 10, 2009 at 12:55:05PM +0100, Colin Watson wrote:
> > > > If we default to verbose, we could also have an option to turn it off from
> > > > /etc/default/grub, if that makes life easier for you.
> > > 
> > > Slightly, I suppose. I thought there were some feelings against
> > > excessive numbers of options which is why I didn't suggest that.
> > > GRUB_HIDDEN_TIMEOUT_QUIET=1?
> > 
> > For this one I don't mind.  But would you please make it "(true|false)" ?
> 
> OK. How's this?

Committed (with a small adjustment), thanks.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


