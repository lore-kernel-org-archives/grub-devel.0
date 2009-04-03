Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LpbMH-0004So-SN
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 00:50:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LpbME-0004Rz-Kn
	for grub-devel@gnu.org; Fri, 03 Apr 2009 00:50:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LpbM9-0004Q1-JB
	for grub-devel@gnu.org; Fri, 03 Apr 2009 00:50:21 -0400
Received: from [199.232.76.173] (port=49010 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LpbM9-0004Pq-9b
	for grub-devel@gnu.org; Fri, 03 Apr 2009 00:50:17 -0400
Received: from elasmtp-kukur.atl.sa.earthlink.net ([209.86.89.65]:37462)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <magicpage91@earthlink.net>) id 1LpbM9-0002zp-05
	for grub-devel@gnu.org; Fri, 03 Apr 2009 00:50:17 -0400
Received: from [24.148.247.152] (helo=[192.168.0.199])
	by elasmtp-kukur.atl.sa.earthlink.net with esmtpa (Exim 4.67)
	(envelope-from <magicpage91@earthlink.net>) id 1LpbM8-000465-Hb
	for grub-devel@gnu.org; Fri, 03 Apr 2009 00:50:16 -0400
Message-ID: <49D59588.30205@earthlink.net>
Date: Fri, 03 Apr 2009 00:50:16 -0400
From: BandiPat <magicpage91@earthlink.net>
Organization: Magic Page Products
User-Agent: Thunderbird 2.0.0.21 (X11/20090302)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49D52767.4050603@earthlink.net> <1238710774.10732.16.camel@mj>
In-Reply-To: <1238710774.10732.16.camel@mj>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ELNK-Trace: c85a64c14a050764b95206241ab561599ef193a6bfc3dd48ce0aaa728839d997cd882c4ace95624460db60e8d83655cd350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 24.148.247.152
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Subject: Re: Grub2 svn2059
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
X-List-Received-Date: Fri, 03 Apr 2009 04:50:23 -0000

Pavel Roskin wrote:

>> What happened?
> 
> GRUB cannot find some module, probably "minicmd".  Please post the
> output of "ls" and "set".  Perhaps "prefix" points to an undetected
> device.
=======
Just recompiled Grub2-svn2059 with some changes, I thought might have 
been causing my particular problem, but it still will not work.  Here 
are the results of the above question.

ls
(hd0) (hd0,1) (hd0,2) (hd0,3) (hd0,4) (fd0)

set
root=hd0,2

lsmod
pc   1
ext2  1        fshelp
fshelp 2
biosdisk  1

Hope that helps.  Need any further info, hardware, etc. please let me know.

Pat


