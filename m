Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LxPeS-0006f3-Hg
	for mharc-grub-devel@gnu.org; Fri, 24 Apr 2009 13:57:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LxPeQ-0006cU-ND
	for grub-devel@gnu.org; Fri, 24 Apr 2009 13:57:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LxPeM-0006Xl-QM
	for grub-devel@gnu.org; Fri, 24 Apr 2009 13:57:26 -0400
Received: from [199.232.76.173] (port=48183 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LxPeM-0006XU-JI
	for grub-devel@gnu.org; Fri, 24 Apr 2009 13:57:22 -0400
Received: from elasmtp-curtail.atl.sa.earthlink.net ([209.86.89.64]:44811)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LxPeM-0002Dl-91
	for grub-devel@gnu.org; Fri, 24 Apr 2009 13:57:22 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-curtail.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LxPeF-0005Py-Gg
	for grub-devel@gnu.org; Fri, 24 Apr 2009 13:57:15 -0400
Message-ID: <49F1FDC7.90104@earthlink.net>
Date: Fri, 24 Apr 2009 13:58:31 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49F1B95C.2070706@earthlink.net>
In-Reply-To: <49F1B95C.2070706@earthlink.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd4803ee0b0e807910b121dfad8b0013cd1929ca3e42375bd564350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Warnings when building svn2137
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
X-List-Received-Date: Fri, 24 Apr 2009 17:57:27 -0000

BandiPat wrote:
> Getting these errors when building the package for Zenwalk Linux!
> 
> WARNING:  zero length file usr/include/grub/lib/datetime.h
> WARNING:  usr/man/man1/grub-mkimage.1.gz is an empty gzipped file
> WARNING:  usr/man/man1/grub-mkelfimage.1.gz is an empty gzipped file
> WARNING:  usr/man/man1/grub-mkfont.1.gz is an empty gzipped file
> WARNING:  usr/man/man1/grub-editenv.1.gz is an empty gzipped file
> WARNING:  usr/man/man1/grub-mkrescue.1.gz is an empty gzipped file
> WARNING:  usr/man/man8/grub-setup.8.gz is an empty gzipped file
> WARNING:  usr/man/man8/grub-mkdevicemap.8.gz is an empty gzipped file
> WARNING:  usr/man/man8/grub-probe.8.gz is an empty gzipped file
> WARNING:  usr/man/man8/grub-install.8.gz is an empty gzipped file
> WARNING:  usr/man/man8/grub-mkconfig.8.gz is an empty gzipped file
> WARNING:  usr/man/man8/grub-dumpbios.8.gz is an empty gzipped file
> 
> Checking the files does indeed show them empty.  Thanks for you help. 
> The datetime.h warning has been happening for a while now, yet it is not 
> an empty file, it's just reported that way at the end of the build and 
> packaging.
==========

Answering my own email.  Seems these files have been empty for quite 
some time, so this is nothing new.  Don't understand why suddenly one of 
my computers started alerting me to them, while another still does not 
mention them.  Seems though, someone still needs to fill these manuals 
up so they'll have some info for the users later.  :-)

The only real warning at this point is the datetime.h, as it shouldn't 
be showing up at all.

Thanks,
Pat

-- 
        ---Zenwalk v6.0--Linux 2.6.28---
         Registered Linux User #225206
"Ever tried Zen computing?"  http://www.zenwalk.org




