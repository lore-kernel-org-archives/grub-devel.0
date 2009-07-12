Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPz85-0000zi-CX
	for mharc-grub-devel@gnu.org; Sun, 12 Jul 2009 09:30:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPz83-0000yv-B5
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:30:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPz7z-0000xH-Rs
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:30:07 -0400
Received: from [199.232.76.173] (port=45860 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPz7z-0000xC-Nw
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:30:03 -0400
Received: from c60.cesmail.net ([216.154.195.49]:39164)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MPz7z-0006yJ-AZ
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:30:03 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 12 Jul 2009 09:30:01 -0400
Received: from 209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com
	(209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com [209.6.146.114])
	by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 12 Jul 2009
	09:30:01 -0400
Message-ID: <20090712093001.dtfy4tubwo08408s-cebfxv@webmail.spamcop.net>
Date: Sun, 12 Jul 2009 09:30:01 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <15498-60872@sneakemail.com> <1247005027.3393.82.camel@mj>
	<d7ead6de0907081609i24019d01p9aa6fa0a8f6b9004@mail.gmail.com>
	<20090710171542.GC17114@thorin>
In-Reply-To: <20090710171542.GC17114@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: boot.img Fix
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
X-List-Received-Date: Sun, 12 Jul 2009 13:30:07 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> I agree GRUB should be very careful not to destroy potentially valuable
> data.  However, that's not to say FAT install is important.  Typically
> our install doesn't collide or interfere with any filesystem, it's only
> a few corner cases that do, and IMO we should try to discourage those.
>
> But of course, destroying someone's filesystem is not the right way to
> discourage something :-)

I think installing to the first (or any) sector of a filesystem not  
known specifically to allow that should at least require --force.

I'm fine with supporting fat32, I just want to use the opportunity to  
fix some related issues.

-- 
Regards,
Pavel Roskin


