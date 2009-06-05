Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MCcpW-0000jU-IL
	for mharc-grub-devel@gnu.org; Fri, 05 Jun 2009 13:03:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MCcpU-0000if-3l
	for grub-devel@gnu.org; Fri, 05 Jun 2009 13:03:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MCcpP-0000ff-C3
	for grub-devel@gnu.org; Fri, 05 Jun 2009 13:03:43 -0400
Received: from [199.232.76.173] (port=50328 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MCcpP-0000fQ-4v
	for grub-devel@gnu.org; Fri, 05 Jun 2009 13:03:39 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:56613)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MCcpO-0002El-Le
	for grub-devel@gnu.org; Fri, 05 Jun 2009 13:03:38 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1MCcpN-0000Zd-Iw; Fri, 05 Jun 2009 17:03:37 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1MCcpM-0003lS-00; Fri, 05 Jun 2009 18:03:36 +0100
Date: Fri, 5 Jun 2009 18:03:35 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090605170335.GV7367@riva.ucam.org>
References: <200906032352.51827.dron@osrc.info>
	<d7ead6de0906031618w56856794pdabc24012964de00@mail.gmail.com>
	<200906050007.20241.dron@osrc.info>
	<d7ead6de0906041824i3dfc7e50p180cf73a9747b2fe@mail.gmail.com>
	<20090605164554.GE5177@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090605164554.GE5177@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: multiboot take partial mmap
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
X-List-Received-Date: Fri, 05 Jun 2009 17:03:44 -0000

On Fri, Jun 05, 2009 at 06:45:54PM +0200, Robert Millan wrote:
> Why exactly does gcc generate a warning because of nested functions?  Is
> there no way to fix this?

It's a Gentoo-specific patch:

  http://sources.gentoo.org/viewcvs.py/gentoo/src/patchsets/gcc/4.4.0/gentoo/00_all_gcc-trampolinewarn.patch?rev=1.1&view=markup

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


