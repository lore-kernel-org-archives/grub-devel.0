Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KW9UF-00070J-Pu
	for mharc-grub-devel@gnu.org; Thu, 21 Aug 2008 08:41:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KW9UE-00070A-LM
	for grub-devel@gnu.org; Thu, 21 Aug 2008 08:41:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KW9UB-0006ze-A7
	for grub-devel@gnu.org; Thu, 21 Aug 2008 08:41:58 -0400
Received: from [199.232.76.173] (port=34548 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KW9UB-0006zb-4J
	for grub-devel@gnu.org; Thu, 21 Aug 2008 08:41:55 -0400
Received: from arnold.marlboro.edu ([206.192.68.78]:51175)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1KW9UA-0003ys-NE
	for grub-devel@gnu.org; Thu, 21 Aug 2008 08:41:54 -0400
Received: from [192.168.0.102] (71-10-234-12.dhcp.oxfr.ma.charter.com
	[71.10.234.12])
	by arnold.marlboro.edu (Postfix) with ESMTP id 0EC6A179536
	for <grub-devel@gnu.org>; Thu, 21 Aug 2008 08:41:44 -0400 (EDT)
Message-ID: <48AD6287.4090208@isaac.cedarswampstudios.org>
Date: Thu, 21 Aug 2008 08:41:43 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.16 (X11/20080724)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48AC105D.20604@isaac.cedarswampstudios.org>
	<ca0f59980808200619v237d3e53m800a1534c301f0a5@mail.gmail.com>
In-Reply-To: <ca0f59980808200619v237d3e53m800a1534c301f0a5@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-MailScanner-Watermark: 1219927304.32161@BUMOYNe1sMjutBHg/X8L1A
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-MailScanner-ID: 0EC6A179536.BE604
X-Marlboro-MailScanner: clean
X-Marlboro-SpamCheck: not spam, SpamAssassin (not cached, score=-0.717,
	required 6, autolearn=disabled, BAYES_00 -2.60, RCVD_IN_PBL 0.91,
	RCVD_IN_SORBS_DUL 0.88, RDNS_DYNAMIC 0.10)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: EFI report w/ linux 2.6.26.2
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
X-List-Received-Date: Thu, 21 Aug 2008 12:41:59 -0000

Bean wrote:
> Hi,
> 
> Please take a look at the wiki page and see if you can make graphic
> work by following the instructions:
> 
> http://grub.enbug.org/TestingOnMacbook

sorry I feel a little busy right now, and I'd have to figure 
out how to kick those agp modules out of the initrd too.

By the way, why doesn't AGP work in EFI mode? (Does Linux 
currently not know how to initialize it without getting BIOS 
help? Or something else?)

-Isaac


