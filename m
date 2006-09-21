Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQWtz-0006ZJ-TK
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2006 18:20:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQWty-0006W8-Ed
	for grub-devel@gnu.org; Thu, 21 Sep 2006 18:20:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQWtx-0006VO-TG
	for grub-devel@gnu.org; Thu, 21 Sep 2006 18:20:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQWtx-0006VH-Ps
	for grub-devel@gnu.org; Thu, 21 Sep 2006 18:20:13 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GQWxZ-0005sQ-0t
	for grub-devel@gnu.org; Thu, 21 Sep 2006 18:23:57 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1GQWth-0006Bo-Nz; Fri, 22 Sep 2006 00:19:58 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1GQWtx-0003jN-Kh; Fri, 22 Sep 2006 00:20:13 +0200
Date: Fri, 22 Sep 2006 00:20:08 +0200
From: Robert Millan <rmh@aybabtu.com>
To: Johan Rydberg <jrydberg@night.trouble.net>
Message-ID: <20060921222008.GB13452@khazad.dyndns.org>
References: <20060921185626.GA17233@khazad.dyndns.org>
	<87odt83lkl.fsf@night.trouble.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87odt83lkl.fsf@night.trouble.net>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
User-Agent: Mutt/1.5.13 (2006-08-11)
Cc: grub-devel@gnu.org
Subject: Re: CVS fails to build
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
X-List-Received-Date: Thu, 21 Sep 2006 22:20:14 -0000

On Fri, Sep 22, 2006 at 12:24:10AM +0200, Johan Rydberg wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > As Marco said on IRC, the culprit is:
> >
> > 2006-08-15  Johan Rydberg  <jrydberg@gnu.org>
> > [...]
> >
> > I don't understand the commit to produce a proper fix.  Perhaps it
> > should be reverted?
> 
> This patch should fix the problem.  It introduces a new per-target
> variable; target_DEPENDENCIES that will be added to the dependency
> list of the target.
> 
> I'll commit it in a few days, or when you (or someone else) confirms
> that it works.

Confirmed.

Thanks!

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


