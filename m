Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MEwFO-0001Tv-PA
	for mharc-grub-devel@gnu.org; Thu, 11 Jun 2009 22:12:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MEwFN-0001T1-LF
	for grub-devel@gnu.org; Thu, 11 Jun 2009 22:12:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MEwFJ-0001Mb-1Z
	for grub-devel@gnu.org; Thu, 11 Jun 2009 22:12:01 -0400
Received: from [199.232.76.173] (port=43835 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MEwFI-0001MY-SI
	for grub-devel@gnu.org; Thu, 11 Jun 2009 22:11:56 -0400
Received: from c60.cesmail.net ([216.154.195.49]:23528)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MEwFI-0008AD-Cg
	for grub-devel@gnu.org; Thu, 11 Jun 2009 22:11:56 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 11 Jun 2009 22:11:55 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 11 Jun 2009
	22:11:54 -0400
Message-ID: <20090611221154.zrsxws83k00g0o4w-cebfxv@webmail.spamcop.net>
Date: Thu, 11 Jun 2009 22:11:54 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <1244466953.3833.11.camel@fz.local>
In-Reply-To: <1244466953.3833.11.camel@fz.local>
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
Subject: Re: $lib_DATA gets installed to both $libdir/grub and $pkglibdir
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
X-List-Received-Date: Fri, 12 Jun 2009 02:12:01 -0000

Quoting Felix Zielcke <fzielcke@z-51.de>:

> Is there any reason why we install the $lib_DATA files
> (grub-mkconfig_lib and update-grub_lib) to both $libdir/grub and
> $pkglibdir, e.g. /usr/lib/grub and /usr/lib/grub/i386-pc?
>
> In Makefile.in PKGLIB includes $(lib_DATA)

Fixed.

-- 
Regards,
Pavel Roskin


