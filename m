Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkbJN-0004UO-Ho
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2009 06:19:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkbJL-0004Sg-Eg
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:18:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkbJF-0004Oh-Tl
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:18:58 -0400
Received: from [199.232.76.173] (port=53258 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkbJF-0004O8-HI
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:18:53 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:35211)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1MkbJE-0001UH-6J
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:18:52 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1MkbJC-0003a5-SB; Mon, 07 Sep 2009 10:18:50 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1MkbJC-000485-00; Mon, 07 Sep 2009 11:18:50 +0100
Date: Mon, 7 Sep 2009 11:18:50 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090907101850.GM13423@riva.ucam.org>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>,
	debian-boot@lists.debian.org
References: <20090907093030.GL13423@riva.ucam.org>
	<ca0f59980909070307h43bcdeaapedb8fbeef663120b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980909070307h43bcdeaapedb8fbeef663120b@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: debian-boot@lists.debian.org
Subject: Re: Mad idea: grub-fuse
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
X-List-Received-Date: Mon, 07 Sep 2009 10:18:59 -0000

On Mon, Sep 07, 2009 at 06:07:48PM +0800, Bean wrote:
> Actually I've considered this before. My goal is to add a mini FUSE fs
> interface so that it can have read/write support in grub2 !

I'm actively uninterested in write support; in this case it would do
much more harm than good.

> Of course, the startup fs modules are still read-only, but after
> entering normal mode, users can switch to the fuse driver for more
> functionality.

The level of functionality provided by the existing filesystem modules
would be quite sufficient.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


