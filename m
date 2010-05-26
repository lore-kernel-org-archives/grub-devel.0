Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OHCAT-0000eI-CU
	for mharc-grub-devel@gnu.org; Wed, 26 May 2010 04:40:49 -0400
Received: from [140.186.70.92] (port=54097 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OHCAP-0000cN-OJ
	for grub-devel@gnu.org; Wed, 26 May 2010 04:40:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OHCAK-0003mq-Ml
	for grub-devel@gnu.org; Wed, 26 May 2010 04:40:45 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:35948)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OHCAK-0003mG-Hk
	for grub-devel@gnu.org; Wed, 26 May 2010 04:40:40 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OHCAI-0002t1-Np
	for grub-devel@gnu.org; Wed, 26 May 2010 08:40:38 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OHCAI-000658-00; Wed, 26 May 2010 09:40:38 +0100
Date: Wed, 26 May 2010 09:40:38 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100526084037.GJ21862@riva.ucam.org>
References: <BDD7E8A4-023D-4C7D-85BD-3331B67C41F6@me.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <BDD7E8A4-023D-4C7D-85BD-3331B67C41F6@me.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Grub 1.98 will not compile on any system.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 May 2010 08:40:47 -0000

On Wed, May 26, 2010 at 12:11:35AM -0600, Matthew Ratzke wrote:
> I have attempted to compile grub2 version 1.98 on fedora 13, ubuntu
> 10.04 and Mac OS X.

This isn't a help list; in future, please use help-grub.

> ./autogen.sh :
> 
> AC_ARG_PROGRAM was called before AC_CANONICAL_TARGET
> 
> C file isnt a module: dsa.c, rsa.c primegen.c, ecc.c, elgamal.c

You should be able to ignore these.

> ./configure :
> 
> checking for makeinfo... no <--- I cant seem to find a way to install this.

On Ubuntu, install the texinfo package.  On other systems I assume it's
similar.  Read your system's documentation for how to find the package
containing a given command.

> minix/config.h is missing

Ignore this.  Not all missing headers are errors; in this case, it's
checking whether you're on Minix, which you aren't.

> CFPreferencesCopyAppValue.... no
> CFLocaleCopyCurrent... no

These are only expected to be present on Mac OS X.

> sys/mkdev.h is missing

On GNU/Linux this is expected; you would expect to find
<sys/sysmacros.h> instead, which will be checked immediately afterwards.

Again, not all missing headers are errors.

> and a whole bunch of other header files are missing

Again, not all missing headers are errors.  When reporting problems, it
is important either to distinguish between normal output and errors, or
to simply provide the full output rather than paraphrasing.

> can anyone help me or send me a generic 1.98 pre-compiled?

On Ubuntu 10.04, you could simply use the existing grub-pc package.

Regards,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

