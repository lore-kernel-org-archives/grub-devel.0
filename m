Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJEEX-0000sj-DX
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 15:36:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJEEW-0000sa-I3
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:36:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJEEV-0000sA-3W
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:36:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJEEU-0000s7-V7
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:36:02 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JJEEU-0005FB-RC
	for grub-devel@gnu.org; Sun, 27 Jan 2008 15:36:02 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 27 Jan 2008 15:36:01 -0500
Received: from [192.168.1.28] (pool-96-227-20-21.phlapa.east.verizon.net
	[96.227.20.21])
	by relay.cesmail.net (Postfix) with ESMTP id 4A0AF618FE1;
	Sun, 27 Jan 2008 15:36:01 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: Robert Millan <rmh@aybabtu.com>
In-Reply-To: <20080127101341.GA15445@thorin>
References: <20080126232811.19279.49191.stgit@dv.roinet.com>
	<20080126232823.19279.25498.stgit@dv.roinet.com>
	<20080127090233.GC11381@thorin>
	<20080127042731.4y2181hfk04so848@webmail.spamcop.net>
	<20080127101341.GA15445@thorin>
Content-Type: text/plain
Date: Sun, 27 Jan 2008 15:36:00 -0500
Message-Id: <1201466160.3548.0.camel@rd>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-1.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH 3/3] Work around "CLAIM failed" on PowerMac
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
X-List-Received-Date: Sun, 27 Jan 2008 20:36:04 -0000


On Sun, 2008-01-27 at 11:13 +0100, Robert Millan wrote:
> On Sun, Jan 27, 2008 at 04:27:31AM -0500, Pavel Roskin wrote:
> > Quoting Robert Millan <rmh@aybabtu.com>:
> > 
> > >On Sat, Jan 26, 2008 at 06:28:23PM -0500, Pavel Roskin wrote:
> > >>-  return ALIGN_UP(_end, GRUB_MOD_ALIGN);
> > >>+  return ALIGN_UP(_end + GRUB_MOD_GAP, GRUB_MOD_ALIGN);
> > >
> > >Did you check if the requirement is just a bigger alignment rather than
> > >a gap?
> > 
> > Yes, I checked that.  I wish it would be bigger alignment, but it's not.
> 
> Ah, ok.

Applied.

-- 
Regards,
Pavel Roskin


