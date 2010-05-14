Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OCuip-0000bk-0y
	for mharc-grub-devel@gnu.org; Fri, 14 May 2010 09:14:35 -0400
Received: from [140.186.70.92] (port=44102 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OCuIS-0007TR-Pc
	for grub-devel@gnu.org; Fri, 14 May 2010 08:47:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <imp@bsdimp.com>) id 1OCuIR-0005dV-CE
	for grub-devel@gnu.org; Fri, 14 May 2010 08:47:20 -0400
Received: from bsdimp.com ([199.45.160.85]:60931 helo=harmony.bsdimp.com)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <imp@bsdimp.com>) id 1OCuIR-0005ch-1u
	for grub-devel@gnu.org; Fri, 14 May 2010 08:47:19 -0400
Received: from localhost (localhost [127.0.0.1])
	by harmony.bsdimp.com (8.14.3/8.14.1) with ESMTP id o4ECjajv057815;
	Fri, 14 May 2010 06:45:37 -0600 (MDT) (envelope-from imp@bsdimp.com)
Date: Fri, 14 May 2010 06:45:58 -0600 (MDT)
Message-Id: <20100514.064558.956847443251806466.imp@bsdimp.com>
To: gljennjohn@googlemail.com
From: "M. Warner Losh" <imp@bsdimp.com>
In-Reply-To: <20100514132142.252b092d@ernst.jennejohn.org>
References: <20100514020055.GB89230@duncan.reilly.home>
	<4BECEE31.3060004@gmail.com>
	<20100514132142.252b092d@ernst.jennejohn.org>
X-Mailer: Mew version 6.3 on Emacs 22.3 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Mailman-Approved-At: Fri, 14 May 2010 09:14:33 -0400
Cc: phcoder@gmail.com, freebsd-arch@freebsd.org, grub-devel@gnu.org
Subject: Re: [RFC] Multiboot2 drafting
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 14 May 2010 12:47:22 -0000

In message: <20100514132142.252b092d@ernst.jennejohn.org>
            Gary Jennejohn <gljennjohn@googlemail.com> writes:
: As an example of what I think Andrew was addressing, U-Boot can pass a
: Flattened Device Tree to the Linux kernel.  This basically allows a
: Linux kernel to handle variants of a board without having to custom
: compile Linux for each board.  At the moment I think only powerpc-based
: boards can be handled in this way.

In the kernel.org kernel, this is correct.  There's a fairly mature
set of patches for ARM that brings many of the newer ARM boards into
the FDT picture.  There's some very immature MIPS patches flowing
around as well.

Warner

