Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DWYOE-0008Pz-5b
	for mharc-grub-devel@gnu.org; Fri, 13 May 2005 07:31:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DWYO8-0008NQ-Sa
	for grub-devel@gnu.org; Fri, 13 May 2005 07:31:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DWYO4-0008LN-CF
	for grub-devel@gnu.org; Fri, 13 May 2005 07:31:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DWYO1-00084j-44
	for grub-devel@gnu.org; Fri, 13 May 2005 07:31:21 -0400
Received: from [66.163.171.108] (helo=web14224.mail.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DWYO2-0001bZ-EE
	for grub-devel@gnu.org; Fri, 13 May 2005 07:31:22 -0400
Received: (qmail 98483 invoked by uid 60001); 13 May 2005 11:24:15 -0000
Comment: DomainKeys? See http://antispam.yahoo.com/domainkeys
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	b=SpcpfAdcU3FPUZc9iVfxSLTez9CrW7tp293FGOXEXsbSYrv4JaP/3R4TJ+2TYKlzOco65MKV9sOSVP8vtZcuSrMup3gdn+H7VZxA6PJDp4caMELVVNCRTOVOQcq3jr/FD7HNCv94/CWWoKoPjbIEYlqjSJNHesRY/k9I+XszlNg=
	; 
Message-ID: <20050513112415.98481.qmail@web14224.mail.yahoo.com>
Received: from [221.218.145.123] by web14224.mail.yahoo.com via HTTP;
	Fri, 13 May 2005 04:24:15 PDT
Date: Fri, 13 May 2005 04:24:15 -0700 (PDT)
From: Hong Li <cefs99@yahoo.com>
To: grub-devel@gnu.org
In-Reply-To: 6667
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Subject: install 2 grub-bootable disk for linux servre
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
X-List-Received-Date: Fri, 13 May 2005 11:31:31 -0000

Hi,

I'd encountered a weird problem. I have installed RH
EL3 on one server which has one IDE disk (Disk
A)connected to the IDE0 interface. then I want to plug
another IDE disk (DISK B)to IDE1 interface, and this
disk is a bootable disk from another Linux server runs
RH EL3 tool. Both two disk use GRUB as boot loader.

Weird is, when I connect these 2 disks to IDE cable
and boot server, the server is using the GRUB on Disk
B instead of Disk A, and display lots "can't find ...
error" since it seems seek boot files from Disk A.

What suprise me mostly is, when I deleted the boot
partition on Disk B, to prevent use GRUB on DISK B, it
doesn't works.

How can I tell GRUB to boot from specified DISK?

Tks,

Hong


		
Discover Yahoo! 
Get on-the-go sports scores, stock quotes, news and more. Check it out! 
http://discover.yahoo.com/mobile.html


