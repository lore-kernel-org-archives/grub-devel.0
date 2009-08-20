Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeFy8-0002wr-BJ
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 18:18:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeFy6-0002vb-AG
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:18:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeFy1-0002qH-Ft
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:18:49 -0400
Received: from [199.232.76.173] (port=45510 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeFy1-0002qA-Am
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:18:45 -0400
Received: from c60.cesmail.net ([216.154.195.49]:60085)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MeFy0-0007Jr-QL
	for grub-devel@gnu.org; Thu, 20 Aug 2009 18:18:45 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 20 Aug 2009 18:18:44 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 4992434C6A
	for <grub-devel@gnu.org>; Thu, 20 Aug 2009 18:33:34 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090819151821.GC7859@thorin>
References: <1244022215.3429.17.camel@fz.local>
	<1244062540.20653.11.camel@mj> <1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local> <1250617493.3810.15.camel@mj>
	<d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
	<20090819151821.GC7859@thorin>
Content-Type: text/plain
Date: Thu, 20 Aug 2009 18:18:41 -0400
Message-Id: <1250806721.2668.62.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.3 (2.26.3-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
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
X-List-Received-Date: Thu, 20 Aug 2009 22:18:50 -0000

On Wed, 2009-08-19 at 17:18 +0200, Robert Millan wrote:

> The eye candy is nice but not so important.  For me, gfxterm should be
> default on platforms where it's available, because it implements UTF-8,
> which is necessary to support l10n.

Fine with me.   Just please don't rely on existence of modules.

-- 
Regards,
Pavel Roskin


