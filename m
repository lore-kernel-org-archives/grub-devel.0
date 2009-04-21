Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LwLzF-00059L-84
	for mharc-grub-devel@gnu.org; Tue, 21 Apr 2009 15:50:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LwLzE-00058y-3q
	for grub-devel@gnu.org; Tue, 21 Apr 2009 15:50:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LwLz8-00056l-D7
	for grub-devel@gnu.org; Tue, 21 Apr 2009 15:50:30 -0400
Received: from [199.232.76.173] (port=55628 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LwLz8-00056i-8H
	for grub-devel@gnu.org; Tue, 21 Apr 2009 15:50:26 -0400
Received: from arnold.marlboro.edu ([206.192.68.78]:38143)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1LwLz7-0000y8-PP
	for grub-devel@gnu.org; Tue, 21 Apr 2009 15:50:26 -0400
Received: from akbar.marlboro.edu (akbar.marlboro.edu [10.1.2.5])
	by arnold.marlboro.edu (Postfix) with ESMTP id 9E0811780AB
	for <grub-devel@gnu.org>; Tue, 21 Apr 2009 15:49:52 -0400 (EDT)
Received: from xyz.marlboro.edu (xyz.marlboro.edu [10.1.2.29])
	by akbar.marlboro.edu (Postfix) with ESMTP id 8894211E55D
	for <grub-devel@gnu.org>; Tue, 21 Apr 2009 15:49:52 -0400 (EDT)
Received: from east.localnet (mdhcp105.marlboro.edu [10.1.4.105])
	by xyz.marlboro.edu (Postfix) with ESMTP id 80AEE3AC57D
	for <grub-devel@gnu.org>; Tue, 21 Apr 2009 15:49:51 -0400 (EDT)
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
To: grub-devel@gnu.org
Date: Tue, 21 Apr 2009 15:49:48 -0400
User-Agent: KMail/1.10.4 (Linux/2.6.27-11-generic; KDE/4.1.4; x86_64; ; )
References: <d7ead6de0904191617w28002ccex6397fccec305f182@mail.gmail.com>
	<48f46e890904210429mdad5590we5cc81c1417ad96d@mail.gmail.com>
	<d7ead6de0904210810l768cd44bu5d40ed40e5cb5109@mail.gmail.com>
In-Reply-To: <d7ead6de0904210810l768cd44bu5d40ed40e5cb5109@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200904211549.50833.ml@isaac.cedarswampstudios.org>
X-Marlboro-MailScanner-Information: Please contact techsupport@marlboro.edu
	for more information
X-Marlboro-MailScanner: Found to be clean, clean
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 9E0811780AB.82808
X-Marlboro-SpamCheck: not spam (whitelisted), SpamAssassin (not cached,
	score=-4.399, required 6, autolearn=disabled, ALL_TRUSTED -1.80,
	BAYES_00 -2.60)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1240948194.01125@sFmoIN5oXutREbTbJfy1JA
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] gptsync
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
X-List-Received-Date: Tue, 21 Apr 2009 19:50:32 -0000

Peter Cros wrote:
> I don't think it is compatible with current MBR/GPT hybrid ?partitioning on
> intel macs for grub-pc booting.

well, it doesn't necessarily order the partitions in the same way as e.g. 
rEFIt gptsync does, but that's because this GRUB implementation gives you more 
control!  You can even pick different MBR-partition-configurations, before 
booting different OSes.

Vladimir Serbinenko wrote:
> Here there are 2 differences. First partition type for hfs+ isn't
> autodetected, I will fix this, just I thought it ws unnecessary AFAIK every
> OS which understands HFS+ understands GPT.

At least Mac OS X 10.3 and earlier don't understand GPT, and it actually makes 
a difference with Apple's "target disk mode"!  And there may be a few other 
combinations.

-Isaac



