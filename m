Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NplZM-0001yO-Kk
	for mharc-grub-devel@gnu.org; Thu, 11 Mar 2010 11:49:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NplZI-0001vD-U7
	for grub-devel@gnu.org; Thu, 11 Mar 2010 11:49:05 -0500
Received: from [140.186.70.92] (port=41387 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NplZH-0001Vk-VS
	for grub-devel@gnu.org; Thu, 11 Mar 2010 11:49:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NplLC-0007cQ-2H
	for grub-devel@gnu.org; Thu, 11 Mar 2010 11:34:30 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:36902)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1NplLB-0007cM-Tv
	for grub-devel@gnu.org; Thu, 11 Mar 2010 11:34:30 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NplLA-0001CM-Fw
	for grub-devel@gnu.org; Thu, 11 Mar 2010 16:34:28 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NplL9-0003ln-00; Thu, 11 Mar 2010 16:34:27 +0000
Date: Thu, 11 Mar 2010 16:34:27 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100311163427.GA14356@riva.ucam.org>
References: <3c6a49541003110750l149cee72uc06103fa03c67254@mail.gmail.com>
	<20100311161738.GE23806@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100311161738.GE23806@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: GIT mirror of BZR repo
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Mar 2010 16:49:05 -0000

On Thu, Mar 11, 2010 at 04:17:38PM +0000, Colin Watson wrote:
> On Thu, Mar 11, 2010 at 09:20:42PM +0530, KESHAV P.R. wrote:
> > I changed .bzr/branch/branch.conf
> > 
> > parent_location = http://bzr.savannah.gnu.org/r/grub/trunk/grub/
> > 
> > to
> > 
> > parent_location = https://code.launchpad.net/~vcs-imports/grub/grub2-bzr
> 
> bzr+ssh://bazaar.launchpad.net/~vcs-imports/grub/grub2-bzr

Actually, forget that, since that requires authentication.  Run this
command instead of editing .bzr/branch/branch.conf by hand:

  bzr pull --remember lp:grub/grub2

If you have further queries about file transfer sizes, please ask a
mailing list or IRC channel specific to Bazaar; it is free software, and
like all software no doubt it can and should be improved.  This is not
the right place to ask about the fine details.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


