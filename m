Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSLa4-00060d-QC
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 21:52:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSLa3-0005yb-Le
	for grub-devel@gnu.org; Sat, 18 Jul 2009 21:52:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSLZz-0005vW-Kv
	for grub-devel@gnu.org; Sat, 18 Jul 2009 21:52:47 -0400
Received: from [199.232.76.173] (port=48903 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSLZz-0005vT-IF
	for grub-devel@gnu.org; Sat, 18 Jul 2009 21:52:43 -0400
Received: from arnold.marlboro.edu ([206.192.68.78]:37983)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1MSLZz-0002n6-6V
	for grub-devel@gnu.org; Sat, 18 Jul 2009 21:52:43 -0400
Received: from [192.168.0.103] (71-10-231-36.dhcp.oxfr.ma.charter.com
	[71.10.231.36])
	by arnold.marlboro.edu (Postfix) with ESMTP id 0E807178073;
	Sat, 18 Jul 2009 21:45:44 -0400 (EDT)
Message-ID: <4A627C5A.5070700@isaac.cedarswampstudios.org>
Date: Sat, 18 Jul 2009 21:52:26 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.22 (X11/20090608)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
In-Reply-To: <ca0f59980907140849p6948b904keace81e306b7f68d@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 0E807178073.A9D56
X-Marlboro-MailScanner: clean
X-Marlboro-SpamCheck: not spam, SpamAssassin (not cached, score=-1.622,
	required 6, autolearn=disabled, BAYES_00 -2.60,
	RCVD_IN_SORBS_DUL 0.88, RDNS_DYNAMIC 0.10)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1248572745.41916@uMLB9pnlgo5GvkjQOSe2CQ
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] New object format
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
X-List-Received-Date: Sun, 19 Jul 2009 01:52:48 -0000

Bean wrote:
> Hi,
> 
> This patch implement a new object format, the advantages are:
> 
> Reduce size dramatically, some result:
> 
> Size of all modules:
> 
> original: 645575
> new: 519093

[I thought I sent this message a few days ago, guess not?]

What are the compressed-size comparisons?

-Isaac


