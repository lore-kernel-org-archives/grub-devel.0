Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJy5q-0002tJ-97
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 16:34:10 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJy5o-0002t3-Gj
	for grub-devel@gnu.org; Tue, 29 Jan 2008 16:34:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJy5n-0002sr-95
	for grub-devel@gnu.org; Tue, 29 Jan 2008 16:34:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJy5n-0002so-5e
	for grub-devel@gnu.org; Tue, 29 Jan 2008 16:34:07 -0500
Received: from heisenberg.zen.co.uk ([212.23.3.141])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <peter.hicks@poggs.co.uk>) id 1JJy5n-00020v-4P
	for grub-devel@gnu.org; Tue, 29 Jan 2008 16:34:07 -0500
Received: from [82.70.132.73] (helo=angel.st-albans.poggs.net)
	by heisenberg.zen.co.uk with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <peter.hicks@poggs.co.uk>)
	id 1JJy5k-0004IL-HJ; Tue, 29 Jan 2008 21:34:04 +0000
Received: from [127.0.1.1] (angel.st-albans.poggs.net [127.0.1.1])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by angel.st-albans.poggs.net (Postfix) with ESMTP id EFD6D228016C;
	Tue, 29 Jan 2008 21:34:03 +0000 (GMT)
Message-ID: <479F9BCB.2070208@poggs.co.uk>
Date: Tue, 29 Jan 2008 21:34:03 +0000
From: Peter Hicks <peter.hicks@poggs.co.uk>
Organization: Poggs Computer Services
User-Agent: Mozilla-Thunderbird 2.0.0.9 (X11/20080110)
MIME-Version: 1.0
To: grub-devel@gnu.org
References: <20080129115843.3620.68940.reportbug@neasden.st-albans.poggs.net>
	<20080129122733.GA24823@thorin>
	<20080129124316.GC18831@tufnell.london.poggs.net>
	<20080129132922.GC26291@thorin>
	<20080129144733.GF18831@tufnell.london.poggs.net>
	<20080129151529.GB3869@thorin>
	<20080129155021.GG18831@tufnell.london.poggs.net>
	<20080129183005.GC12993@thorin> <479F8A02.9050901@poggs.co.uk>
	<20080129212257.GA4487@thorin>
In-Reply-To: <20080129212257.GA4487@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Originating-Heisenberg-IP: [82.70.132.73]
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: 463081@bugs.debian.org, Robert Millan <rmh@aybabtu.com>
Subject: grub2 resets machine when reading from an xfs filesystem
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
X-List-Received-Date: Tue, 29 Jan 2008 21:34:08 -0000

Hello

Please see http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=463081 - it
outlines a bug I discovered in the CVS from 20080128, packaged in to Debian
unstable.

It appears that grub is no longer able to read from an xfs filesystem, and an
example 32Mb image is contained in a .bz2 file linked to from the bug page above.

I can reproduce the problem on qemu, so I don't believe it's limited to my
hardware platform.  To get around the issue, I've copied some files over to
/boot, which is ext3 on my system.

Please let me know if you need any further information on how to reproduce the
problem, I'm happy to help.

Best wishes,


Peter

-- 
Peter Hicks | e: my.name@poggs.co.uk | g: 0xE7C839F4 | w: www.poggs.com

   A: Because it destroys the flow of the conversation
   Q: Why is top-posting bad?




