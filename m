Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJWw1-0000br-Id
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 11:34:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJWvz-0000bg-Hg
	for grub-devel@gnu.org; Mon, 28 Jan 2008 11:34:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJWvy-0000bM-BK
	for grub-devel@gnu.org; Mon, 28 Jan 2008 11:34:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJWvy-0000bJ-7M
	for grub-devel@gnu.org; Mon, 28 Jan 2008 11:34:10 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JJWvy-00019C-37
	for grub-devel@gnu.org; Mon, 28 Jan 2008 11:34:10 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 28 Jan 2008 11:34:08 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 2D65F618FE1
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 11:34:08 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080128162900.GA9715@thorin>
References: <1201490732.20392.15.camel@rd> <20080128090910.GC13368@thorin>
	<20080128093028.GA29689@thorin> <1201527891.15848.6.camel@dv>
	<20080128162900.GA9715@thorin>
Content-Type: text/plain
Date: Mon, 28 Jan 2008 11:34:07 -0500
Message-Id: <1201538047.5810.0.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-1.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: GRUB_MOD_GAP for non-ieee1275 ELF platforms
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
X-List-Received-Date: Mon, 28 Jan 2008 16:34:11 -0000


On Mon, 2008-01-28 at 17:29 +0100, Robert Millan wrote:
> On Mon, Jan 28, 2008 at 08:44:51AM -0500, Pavel Roskin wrote:
> > > What do you suggest?
> > 
> > I would prefer to have GRUB_MOD_GAP is all headers.  Once it's not
> > needed, it could be removed across the board.
> 
> Ok, does this seem fine?

Looks good to me.  Thanks!

-- 
Regards,
Pavel Roskin


