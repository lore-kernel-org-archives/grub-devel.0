Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KdWtl-0006PM-Fw
	for mharc-grub-devel@gnu.org; Wed, 10 Sep 2008 17:06:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KdWtk-0006O1-0V
	for grub-devel@gnu.org; Wed, 10 Sep 2008 17:06:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KdWth-0006MD-Ne
	for grub-devel@gnu.org; Wed, 10 Sep 2008 17:06:46 -0400
Received: from [199.232.76.173] (port=41213 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KdWth-0006M4-Jl
	for grub-devel@gnu.org; Wed, 10 Sep 2008 17:06:45 -0400
Received: from c60.cesmail.net ([216.154.195.49]:33227)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KdWth-0002RS-ES
	for grub-devel@gnu.org; Wed, 10 Sep 2008 17:06:45 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 10 Sep 2008 17:06:43 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 0634A4F1869
	for <grub-devel@gnu.org>; Wed, 10 Sep 2008 17:06:43 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1220947788.4222.3.camel@fz.local>
References: <20080822125823.GC20330@thorin> <1219410801.4450.56.camel@fz.local>
	<1220050444.11557.11.camel@fz.local>
	<1220051014.7979.6.camel@dv> <1220088538.10913.9.camel@fz.local>
	<1220148681.7450.14.camel@dv> <1220353928.4101.26.camel@fz.local>
	<1220355051.5555.9.camel@dv> <1220552460.18782.43.camel@fz.local>
	<1220911350.4142.4.camel@fz.local>  <20080908223211.GA19076@thorin>
	<1220947788.4222.3.camel@fz.local>
Content-Type: text/plain
Date: Wed, 10 Sep 2008 17:06:42 -0400
Message-Id: <1221080802.9695.9.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] DISTLIST and gendistlist.sh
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
X-List-Received-Date: Wed, 10 Sep 2008 21:06:48 -0000

On Tue, 2008-09-09 at 10:09 +0200, Felix Zielcke wrote:

> Ok Marco said now on IRC that depending on SVN is okay.
> So attached patch is my proposal.

I'm fine with this, but it would be great to hear from Okuji, since he
is making the releases.

Maybe it would be better to specify svn root in svn export rather than
use the current root?  This way, an svn checkout won't be needed.  It's
just an idea; I don't feel strongly about it.

Also, I'd rather not create a new script.  The makefile syntax is more
suitable for working with lists.  In particular, "filter-out" may be
useful to exclude some files from the distribution if we ever need it.

> Removing DISTLIST and gendistlist.sh completely and replace it with a
> genreleasetarball.sh script.
> make distdir doestn't seem that useful for me but shouldn't be difficult
> to change that in case someone wants to have it.
> Only difference is docs/mdate-sh now actually gets into the .tar.gz.
> Though I wonder why it's there, it's nowhere used and I don't think it's
> that usefull so I suggest to remove it completely.

Both ChangeLog and svn log suggest that it was added on purpose and
meant to be distributed, so it's correct that it gets distributed.  I
think automake-generated makefiles may use it.  Anyway, it can be
removed later, and no additional changes to any files will be needed.

-- 
Regards,
Pavel Roskin


