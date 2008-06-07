Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4rzM-0007GE-4V
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2008 02:33:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4rzK-0007G9-0m
	for grub-devel@gnu.org; Sat, 07 Jun 2008 02:33:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4rzI-0007Fx-T8
	for grub-devel@gnu.org; Sat, 07 Jun 2008 02:33:17 -0400
Received: from [199.232.76.173] (port=33788 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4rzI-0007Fu-Ps
	for grub-devel@gnu.org; Sat, 07 Jun 2008 02:33:16 -0400
Received: from mx20.gnu.org ([199.232.41.8]:15526)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1K4rzI-0003As-EN
	for grub-devel@gnu.org; Sat, 07 Jun 2008 02:33:16 -0400
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1K4rzH-0000oT-KT
	for grub-devel@gnu.org; Sat, 07 Jun 2008 02:33:15 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 07 Jun 2008 02:33:14 -0400
Received: from c-76-98-11-151.hsd1.pa.comcast.net
	(c-76-98-11-151.hsd1.pa.comcast.net [76.98.11.151]) by
	webmail.spamcop.net
	(Horde MIME library) with HTTP; Sat, 07 Jun 2008 02:33:14 -0400
Message-ID: <20080607023314.kftgc01au2o4c8sw-cebfxv@webmail.spamcop.net>
Date: Sat, 07 Jun 2008 02:33:14 -0400
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20080604233536.GA21711@thorin> <20080606155649.GA13255@thorin>
	<1212792832.1893.17.camel@dv> <20080606233843.GB7956@thorin>
In-Reply-To: <20080606233843.GB7956@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Cc: 
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Sat, 07 Jun 2008 06:33:18 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> If not, then we'd have
> to figure out why sector 0 of the partition can be accessed directly via
> hexdump.

As I understand, "(hd0,1)" doesn't refer to an extent of data, i.e. it  
not a file or a block list that can be opened like a file.   
"(hd0,1)+1" is the first sector of the partition.  But "(hd0,1)" is  
not all sectors of the partition.  It the partition name.  It can be  
used in the "ls" command, whereas "(hd0,1)+1" cannot.

>> By the way, the current GRUB just failed to install on my test system.
>> After I rebooted it, GRUB hung on startup after showing "GRUB".
>
> Please run a regression test, if you can.

The installation was broken by that patch, so I reverted it.  It's  
easy to check the installation by doing it on a mounted flash drive,  
so that the real boot device is not at risk.

-- 
Regards,
Pavel Roskin


