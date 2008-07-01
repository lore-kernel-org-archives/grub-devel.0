Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDiIw-0001Pv-Rp
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2008 12:02:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDiIt-0001PD-Bz
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:02:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDiIq-0001N0-Kk
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:02:02 -0400
Received: from [199.232.76.173] (port=60542 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDiIq-0001Mo-CS
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:02:00 -0400
Received: from c60.cesmail.net ([216.154.195.49]:37117)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KDiIp-0006TD-Ur
	for grub-devel@gnu.org; Tue, 01 Jul 2008 12:02:00 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 01 Jul 2008 12:01:58 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id E1A19618F22
	for <grub-devel@gnu.org>; Tue,  1 Jul 2008 12:01:57 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080701155906.GC6985@thorin>
References: <20080619133147.GA5018@thorin>
	<485AA89A.5030404@isaac.cedarswampstudios.org>
	<20080621141907.GC24465@thorin> <1214058907.10018.39.camel@localhost>
	<20080626140836.GB7511@thorin> <1214493651.24653.10.camel@localhost>
	<20080629112241.GA2347@thorin> <1214846014.17554.6.camel@dv>
	<20080701155906.GC6985@thorin>
Content-Type: text/plain
Date: Tue, 01 Jul 2008 12:01:57 -0400
Message-Id: <1214928117.13432.3.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 (2.22.2-2.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] add a counter in grub_dprintf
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
X-List-Received-Date: Tue, 01 Jul 2008 16:02:04 -0000

On Tue, 2008-07-01 at 17:59 +0200, Robert Millan wrote:

> > Adding a complicated mechanism for having debug and non-debug images
> > looks like an overkill to me.  It could create more problems than it
> > would fix.
> 
> But then, what do you suggest?  That we remove debug support altogether?

Keep what we have unless we are under pressure to remove it.  Add new
stuff only if it's likely to help debugging more than one bug.

-- 
Regards,
Pavel Roskin


