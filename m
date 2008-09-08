Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kcm09-0004Q5-5w
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 15:02:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kcm07-0004Py-Du
	for grub-devel@gnu.org; Mon, 08 Sep 2008 15:02:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kcm05-0004P9-2u
	for grub-devel@gnu.org; Mon, 08 Sep 2008 15:02:14 -0400
Received: from [199.232.76.173] (port=55195 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kcm04-0004P2-SY
	for grub-devel@gnu.org; Mon, 08 Sep 2008 15:02:12 -0400
Received: from c60.cesmail.net ([216.154.195.49]:37683)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Kcm04-0005eY-9n
	for grub-devel@gnu.org; Mon, 08 Sep 2008 15:02:12 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 08 Sep 2008 15:06:02 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 115024F1869
	for <grub-devel@gnu.org>; Mon,  8 Sep 2008 15:02:11 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080908182938.GB31031@thorin>
References: <20080908141106.GA22963@thorin> <1220893137.17498.14.camel@dv>
	<20080908182938.GB31031@thorin>
Content-Type: text/plain
Date: Mon, 08 Sep 2008 15:02:09 -0400
Message-Id: <1220900529.19678.3.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] halt --no-apm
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
X-List-Received-Date: Mon, 08 Sep 2008 19:02:15 -0000

On Mon, 2008-09-08 at 20:29 +0200, Robert Millan wrote:

> Though, for grub-emu the problem you describe is not significant, since the
> BIOS isn't there to missbehave.  Perhaps we could make i386-pc's grub-emu
> use "grub_halt (void)" instead?

Fine with me.  If somebody really needs "--no-apm" (which I doubt), it
could be reimplemented using a global variable.

-- 
Regards,
Pavel Roskin


