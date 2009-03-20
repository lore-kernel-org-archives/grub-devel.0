Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LkTzi-0000zZ-Vg
	for mharc-grub-devel@gnu.org; Thu, 19 Mar 2009 21:57:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LkTzg-0000z8-W2
	for grub-devel@gnu.org; Thu, 19 Mar 2009 21:57:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LkTzc-0000yj-IA
	for grub-devel@gnu.org; Thu, 19 Mar 2009 21:57:56 -0400
Received: from [199.232.76.173] (port=43489 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LkTzc-0000yg-Co
	for grub-devel@gnu.org; Thu, 19 Mar 2009 21:57:52 -0400
Received: from arnold.marlboro.edu ([206.192.68.78]:34149)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1LkTzc-0005NJ-1r
	for grub-devel@gnu.org; Thu, 19 Mar 2009 21:57:52 -0400
Received: from east.localnet (66-189-40-122.dhcp.oxfr.ma.charter.com
	[66.189.40.122])
	by arnold.marlboro.edu (Postfix) with ESMTP id 983CA178062;
	Thu, 19 Mar 2009 21:57:10 -0400 (EDT)
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
To: grub-devel@gnu.org
Date: Thu, 19 Mar 2009 21:57:09 -0400
User-Agent: KMail/1.10.4 (Linux/2.6.27-11-generic; KDE/4.1.4; x86_64; ; )
References: <49C2F42A.8090804@gmail.com>
In-Reply-To: <49C2F42A.8090804@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200903192157.09760.ml@isaac.cedarswampstudios.org>
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 983CA178062.D5191
X-Marlboro-MailScanner: clean
X-Marlboro-SpamCheck: not spam, SpamAssassin (not cached, score=-0.717,
	required 6, autolearn=disabled, BAYES_00 -2.60, RCVD_IN_PBL 0.91,
	RCVD_IN_SORBS_DUL 0.88, RDNS_DYNAMIC 0.10)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1238119034.83109@l3XO9EwOYGvXggUSPMb7cw
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Cc: "Rev. Mr. Gary Meerschaert" <gary.meerschaert@gmail.com>
Subject: Re: how to open files with grub_file_open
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
X-List-Received-Date: Fri, 20 Mar 2009 01:57:57 -0000

Rev. Mr. Gary Meerschaert wrote:
> need to modify grub for a project in my security class. I am adding a a
> check of a key stored on a usb drive. I also have the key stored in the
> /boot/grub2, /boot/grub, and /boot. I can not open any of them. My
> system dual-boots, and the fedora install is in hd0,1.

> I have tried the file name as (hd0)/boot/key, (hd0)/boot/grub/key with
> the same results.

did you try (hd0,1)/boot/grub/key, or whatever other partition-number you've 
put grub on (if it's different from the fedora partition)?

-Isaac



