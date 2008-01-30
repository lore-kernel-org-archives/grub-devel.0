Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKKaW-0000N0-4Y
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 16:35:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKKaU-0000Kr-EZ
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:35:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKKaS-0000IH-Sv
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:35:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKKaS-0000Hz-Ba
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:35:16 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JKKaS-0002bG-0G
	for grub-devel@gnu.org; Wed, 30 Jan 2008 16:35:16 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 30 Jan 2008 16:35:15 -0500
Received: from [192.168.1.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 0CA52619058
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 16:35:15 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87ir1can5m.fsf@xs4all.nl>
References: <1201490732.20392.15.camel@rd> <20080128090910.GC13368@thorin>
	<87bq75c9k6.fsf@xs4all.nl> <20080129090525.GD30048@thorin>
	<877ihtasw8.fsf@xs4all.nl> <20080129092754.GA31098@thorin>
	<87ir1can5m.fsf@xs4all.nl>
Content-Type: text/plain
Date: Wed, 30 Jan 2008 16:35:14 -0500
Message-Id: <1201728914.8103.29.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-1.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: CVS (Re: Redefining GRUB_MOD_GAP in init.c)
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
X-List-Received-Date: Wed, 30 Jan 2008 21:35:18 -0000


On Tue, 2008-01-29 at 12:25 +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> [...]
> 
> > I personaly think we should just ditch CVS, because CVS has these annoying
> > limitations, but not try to do something fancy.  SVN is the logical
> > evolution of CVS, so why not just do that.
> 
> GNU Arch is supported already:
> https://savannah.gnu.org/maintenance/GNUArch
> 
> It seems subversion is not officially supported yet:
> https://savannah.gnu.org/maintenance/WhenSvN

Sorry for being late to the discussion.  Subversion is clearly superior
to CVS, but the difference between CVS and Subversion in terms of
project organization is insignificant, at least for a project like GRUB.

Considering that Subversion is not supported by Savannah, I think it's
not worth it to move the repository to another site just to use
Subversion.  

A commit that moves a file from one place to another will be understood
by the converters as a move.

As for git, I made a mirror at git://repo.or.cz/grub2.git that is
updated by a cron job every 2 hours.   I make all my patches in my local
git repository.

git can import from Subversion too.

-- 
Regards,
Pavel Roskin


