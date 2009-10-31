Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4CoG-0006IQ-8z
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 08:11:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4CoD-0006Gd-Ly
	for grub-devel@gnu.org; Sat, 31 Oct 2009 08:11:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4Co7-0006Eg-LU
	for grub-devel@gnu.org; Sat, 31 Oct 2009 08:11:52 -0400
Received: from [199.232.76.173] (port=33486 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4Co7-0006Ed-Cu
	for grub-devel@gnu.org; Sat, 31 Oct 2009 08:11:47 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:52059 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N4Co7-0006ZE-24
	for grub-devel@gnu.org; Sat, 31 Oct 2009 08:11:47 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4Co3-0005Il-3T
	for grub-devel@gnu.org; Sat, 31 Oct 2009 13:11:43 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4Co3-0005fz-Of
	for grub-devel@gnu.org; Sat, 31 Oct 2009 13:11:43 +0100
Date: Sat, 31 Oct 2009 13:11:43 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091031121143.GB13410@thorin>
References: <d7ead6de0908190454p48dc43fche73e968f8523e835@mail.gmail.com>
	<20090819153453.GG7859@thorin>
	<d7ead6de0908190838n635efb79hbfb4b3b45c410885@mail.gmail.com>
	<20090820162856.GE10903@thorin>
	<d7ead6de0908201356w28b393d2pd4982b09fa26289e@mail.gmail.com>
	<20090823103905.GE4130@thorin>
	<d7ead6de0908240435y14077305p93248c85264abdea@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908240435y14077305p93248c85264abdea@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] import multiboot1 specification in grub trunk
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
X-List-Received-Date: Sat, 31 Oct 2009 12:11:54 -0000

On Mon, Aug 24, 2009 at 01:35:23PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> 1) deleting files fails because of .svn directories
> 2) One of the hunks for configure.ac was rejected.
> 3) Is there any reason for keeping following line:
>  HELP2MAN = help2man
> 4) version is still wrong.
> 5) It looks like --with-binutils can be kept but not necessary to do
> so since it's effect is the same as calling configure with
> CFLAGS="-B<dir>"
> 6) INSTALL, NEWS and README are out of sync
> 7) AUTHORS seem empty. At least following author must be added:
> * docs/multiboot.texi: New file. From Kunihiro Ishiguro.
> 8) COPYING contains GPLv2. fdl.texi isn't imported.
> 9) ChangeLog contains whole history of grub1, not just multiboot.
> Attached python file cleans it up (output still contains some junk but
> it's feasible to remove it by hand)
> 10) autogen.sh doesn't generate configure.

I imported GRUB Legacy into Bazaar and made a Multiboot branch, in
/trunk/multiboot, addressing most of the problems.

Pending: 3, 5, 6, first part of 8, and (feel free to) 9.

When the cleanup is finished, we can release 0.6.96 with unmodified text
(except for Felix' spelling fixes).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


