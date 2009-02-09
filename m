Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWdhN-0002HP-1L
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2009 16:29:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWdhL-0002Gv-H3
	for grub-devel@gnu.org; Mon, 09 Feb 2009 16:29:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWdhJ-0002Fs-1D
	for grub-devel@gnu.org; Mon, 09 Feb 2009 16:29:46 -0500
Received: from [199.232.76.173] (port=38213 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWdhI-0002Fj-QT
	for grub-devel@gnu.org; Mon, 09 Feb 2009 16:29:44 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:53713
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1LWdhH-0006JD-OS
	for grub-devel@gnu.org; Mon, 09 Feb 2009 16:29:44 -0500
Received: from pinux (240.60.221.87.dynamic.jazztel.es [87.221.60.240])
	by mail.pina.cat (Postfix) with ESMTP id 061F0288F300D
	for <grub-devel@gnu.org>; Mon,  9 Feb 2009 22:29:41 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 40812C641A; Mon,  9 Feb 2009 22:29:37 +0100 (CET)
Date: Mon, 9 Feb 2009 22:29:37 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090209212937.GK17647@pina.cat>
References: <20090113230338.GA15990@pina.cat> <20090207210832.GM988@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090207210832.GM988@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: fseeko in Grub2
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
X-List-Received-Date: Mon, 09 Feb 2009 21:29:47 -0000


Hello,

On Feb/07/2009, Robert Millan wrote:
> On Wed, Jan 14, 2009 at 12:03:38AM +0100, Carles Pina i Estany wrote:

> > I would like to use io/bufio.c to read the .mo file, so I would use
> > grub_bufio_open to open, and grub_bufio_read to read.

[...]

> > Someone used to program io/bufio.c or something else wants to take a
> > look?
> 
> Sorry, I'm not familiar with that part of the code, and it looks like
> nobody else picked it up.  If you still need fseeko (btw please don't
> name it fseek), would you be willing to implement it?

by the moment, I'm not using grub_bufio_read but grub_read (not using
buffered I/O).

If after some time we need it (to speed up), I will reconsider moving to
buffer I/O and implement grub_bufio_fseeko

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


