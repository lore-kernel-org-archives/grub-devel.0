Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CIG29-00010A-D2
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2004 20:33:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CIG27-0000zn-BA
	for grub-devel@gnu.org; Thu, 14 Oct 2004 20:33:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CIG26-0000zN-7X
	for grub-devel@gnu.org; Thu, 14 Oct 2004 20:33:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CIG26-0000zC-3d
	for grub-devel@gnu.org; Thu, 14 Oct 2004 20:33:22 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CIFuX-0005LF-MG
	for grub-devel@gnu.org; Thu, 14 Oct 2004 20:25:33 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id D7EA257D0; Fri, 15 Oct 2004 02:20:42 +0200 (CEST)
Date: Fri, 15 Oct 2004 02:20:42 +0200
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20041015002042.GB1434@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87pt3kj56d.fsf@marco.marco-g.com>
	<87k6ts98yl.fsf@night.trouble.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87k6ts98yl.fsf@night.trouble.net>
User-Agent: Mutt/1.5.6i
Subject: NESTED_FUNC_ATTR (was: Re: iso9660 support)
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
X-List-Received-Date: Fri, 15 Oct 2004 00:33:23 -0000

> I do not know what NESTED_FUNC_ATTR do or is good for, but I guess it
> is needed for all nested functions.  I could of course be wrong.  If
> I'm right, I think I saw another function (that currently is somewhere
> in my kill-ring) without the attribute (lua_read or something.)

The NESTED_FUNC_ATTR is need for buggy versions of gcc, because we
compile i386 grub (bootime) with mregparm=3. And there are versions of
gcc that don't save content of one of registers when calling such
function or something similar.

My opinion on mregparm=3 is not good, because this is only obstacle (and
it is BIG obstacle) to use same modules at boottime and in posix-userland.

-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.78714088747



