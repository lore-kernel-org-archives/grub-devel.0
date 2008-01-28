Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJUIF-0000F7-0v
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 08:44:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJUID-0000Ey-5D
	for grub-devel@gnu.org; Mon, 28 Jan 2008 08:44:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJUIC-0000Em-0f
	for grub-devel@gnu.org; Mon, 28 Jan 2008 08:44:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJUIB-0000Ej-Tn
	for grub-devel@gnu.org; Mon, 28 Jan 2008 08:44:55 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JJUIB-0003JY-T5
	for grub-devel@gnu.org; Mon, 28 Jan 2008 08:44:56 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 28 Jan 2008 08:44:55 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id D5C3D618FE1
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 08:44:53 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080128093028.GA29689@thorin>
References: <1201490732.20392.15.camel@rd> <20080128090910.GC13368@thorin>
	<20080128093028.GA29689@thorin>
Content-Type: text/plain
Date: Mon, 28 Jan 2008 08:44:51 -0500
Message-Id: <1201527891.15848.6.camel@dv>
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
X-List-Received-Date: Mon, 28 Jan 2008 13:44:57 -0000

On Mon, 2008-01-28 at 10:30 +0100, Robert Millan wrote:
> On Mon, Jan 28, 2008 at 10:09:10AM +0100, Robert Millan wrote:
> > > Also, I don't see how GRUB_MOD_GAP would not be defined to 0x8000 for
> > > i386-ieee1275 platform considering that
> > > include/grub/i386/ieee1275/kernel.h simply includes
> > > include/grub/powerpc/ieee1275/kernel.h
> > 
> > Sounds strange.. I'm wondering that myself.  Will check..
> 
> Ah, right.  The problem is not on i386-ieee1275 but on i386-linuxbios,
> which uses util/elf/grub-mkimage.c.

Sorry, I didn't realize that i386-linuxbios was affected by my patch.

> So, we define GRUB_MOD_GAP for every port that wants to use ELF ?  Or we
> put the fallback only in grub-mkimage.c ?  I don't like either of the
> solutions very much :-(
> 
> What do you suggest?

I would prefer to have GRUB_MOD_GAP is all headers.  Once it's not
needed, it could be removed across the board.

-- 
Regards,
Pavel Roskin


