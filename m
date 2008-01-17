Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JFb2M-0007Hw-V3
	for mharc-grub-devel@gnu.org; Thu, 17 Jan 2008 15:08:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JFb2L-0007Hi-Je
	for grub-devel@gnu.org; Thu, 17 Jan 2008 15:08:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JFb2J-0007HW-9O
	for grub-devel@gnu.org; Thu, 17 Jan 2008 15:08:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JFb2J-0007HT-3h
	for grub-devel@gnu.org; Thu, 17 Jan 2008 15:08:27 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JFb2I-0004cd-R7
	for grub-devel@gnu.org; Thu, 17 Jan 2008 15:08:26 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 17 Jan 2008 15:08:25 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 19D25618FE3
	for <grub-devel@gnu.org>; Thu, 17 Jan 2008 15:08:25 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080117191156.GA15371@thorin>
References: <20080113191251.GA9050@thorin> <20080115200824.GA2881@thorin>
	<20080117025433.ez1grtxjdcc4ckgk@webmail.spamcop.net>
	<20080117121758.GA2399@thorin> <1200591019.6845.28.camel@dv>
	<20080117191156.GA15371@thorin>
Content-Type: text/plain
Date: Thu, 17 Jan 2008 15:08:24 -0500
Message-Id: <1200600504.27353.1.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.2 (2.12.2-3.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: help with powerpc asm (moving grub_ieee1275_entry_fn
	initialization to crt0.S)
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
X-List-Received-Date: Thu, 17 Jan 2008 20:08:29 -0000

On Thu, 2008-01-17 at 20:11 +0100, Robert Millan wrote:

> > Please feel free to integrate the PowerPC part of my patch into your
> > patch, as it indeed needs to be committed at once.
> 
> Ok.  I'm attaching the complete patch.

Fine with me.

-- 
Regards,
Pavel Roskin


