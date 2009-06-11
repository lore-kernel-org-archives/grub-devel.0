Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEqlS-0004Gt-0b
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 16:20:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEqlP-0004Bk-Tb
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:20:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEqlL-0003zy-7m
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:20:43 -0400
Received: from [199.232.76.173] (port=58016 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEqlL-0003ze-4P
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:20:39 -0400
Received: from c60.cesmail.net ([216.154.195.49]:39434)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MEqlK-00056E-Mx
	for grub-devel@gnu.org; Thu, 11 Jun 2009 16:20:39 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 11 Jun 2009 16:20:37 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 2D69534C6A
	for <grub-devel@gnu.org>; Thu, 11 Jun 2009 16:25:09 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0906111305o60d443e5ha81496e9091e5847@mail.gmail.com>
References: <E1MESar-000663-Ax@cvs.savannah.gnu.org>
	<4A315D61.8060705@t-online.de>
	<d7ead6de0906111245l94e612gb7d5182f99db10a7@mail.gmail.com>
	<4A3161C6.3040405@t-online.de>
	<d7ead6de0906111305o60d443e5ha81496e9091e5847@mail.gmail.com>
Content-Type: text/plain
Date: Thu, 11 Jun 2009 16:20:36 -0400
Message-Id: <1244751636.9926.6.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [2290] 2009-06-10 Pavel Roskin <proski@gnu.org>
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
X-List-Received-Date: Thu, 11 Jun 2009 20:20:44 -0000

On Thu, 2009-06-11 at 22:05 +0200, Vladimir 'phcoder' Serbinenko wrote:

> > I would suggest to undo commit 2290 for now.
> I think we should commit Pavel's patch on using same ld everywhere.

You mean the ld script?  I'll try to resurrect it, but now I'll need to
have a special case for the Apple build system.  That should take care
of the BSS clearing.  As for grub_PROG_LD_BUILD_ID_NONE, perhaps we need
to look for another approach.

-- 
Regards,
Pavel Roskin


