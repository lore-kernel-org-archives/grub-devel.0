Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjLJk-0008IE-9O
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 19:02:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjLJi-0008Hx-Ca
	for grub-devel@gnu.org; Thu, 03 Sep 2009 19:02:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjLJe-0008HY-Vt
	for grub-devel@gnu.org; Thu, 03 Sep 2009 19:02:10 -0400
Received: from [199.232.76.173] (port=36951 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjLJe-0008HT-Ph
	for grub-devel@gnu.org; Thu, 03 Sep 2009 19:02:06 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:33021)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MjLJe-0000Kn-7L
	for grub-devel@gnu.org; Thu, 03 Sep 2009 19:02:06 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1MjLJb-0007AP-G5
	for grub-devel@gnu.org; Thu, 03 Sep 2009 23:02:03 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1MjLJa-0001IY-00; Fri, 04 Sep 2009 00:02:02 +0100
Date: Fri, 4 Sep 2009 00:02:02 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090903230202.GB4831@riva.ucam.org>
References: <20090903102204.GU13423@riva.ucam.org>
	<20090903144740.GJ6656@thorin>
	<20090903152757.GA13423@riva.ucam.org>
	<20090903153827.GB18824@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090903153827.GB18824@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Build with -fno-dwarf2-cfi-asm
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
X-List-Received-Date: Thu, 03 Sep 2009 23:02:10 -0000

On Thu, Sep 03, 2009 at 05:38:27PM +0200, Robert Millan wrote:
> Ok.  Unless someone knows better, I'm fine with your previous approach.

Committed, then; if somebody has a better idea they can always refine
from here.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


