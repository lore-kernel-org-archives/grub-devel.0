Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LagGX-0000yR-9g
	for mharc-grub-devel@gnu.org; Fri, 20 Feb 2009 20:02:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LagGV-0000yM-SE
	for grub-devel@gnu.org; Fri, 20 Feb 2009 20:02:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LagGV-0000yA-Ag
	for grub-devel@gnu.org; Fri, 20 Feb 2009 20:02:47 -0500
Received: from [199.232.76.173] (port=46819 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LagGV-0000y6-8m
	for grub-devel@gnu.org; Fri, 20 Feb 2009 20:02:47 -0500
Received: from arnold.marlboro.edu ([206.192.68.78]:34217)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1LagGU-0006Th-NL
	for grub-devel@gnu.org; Fri, 20 Feb 2009 20:02:46 -0500
Received: from akbar.marlboro.edu (akbar.marlboro.edu [10.1.2.5])
	by arnold.marlboro.edu (Postfix) with ESMTP id 45699178060
	for <grub-devel@gnu.org>; Fri, 20 Feb 2009 20:02:21 -0500 (EST)
Received: from xyz.marlboro.edu (xyz.marlboro.edu [10.1.2.29])
	by akbar.marlboro.edu (Postfix) with ESMTP id 4011C11E558
	for <grub-devel@gnu.org>; Fri, 20 Feb 2009 20:02:21 -0500 (EST)
Received: from east.localnet (mdhcp5-156.marlboro.edu [10.1.5.156])
	by xyz.marlboro.edu (Postfix) with ESMTP id 081283AC01C
	for <grub-devel@gnu.org>; Fri, 20 Feb 2009 20:02:15 -0500 (EST)
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
To: grub-devel@gnu.org
Date: Fri, 20 Feb 2009 20:02:12 -0500
User-Agent: KMail/1.10.3 (Linux/2.6.27-11-generic; KDE/4.1.3; x86_64; ; )
References: <499F25B0.8000202@gmail.com> <499F3FB9.9070304@gmail.com>
	<499F4B86.2000904@student.ethz.ch>
In-Reply-To: <499F4B86.2000904@student.ethz.ch>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200902202002.12963.ml@isaac.cedarswampstudios.org>
X-Marlboro-MailScanner-Information: Please contact techsupport@marlboro.edu
	for more information
X-Marlboro-MailScanner: Found to be clean, clean
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 45699178060.1F0CB
X-Marlboro-SpamCheck: not spam (whitelisted), SpamAssassin (not cached,
	score=-2.91, required 6, autolearn=disabled, ALL_TRUSTED -1.80,
	BAYES_05 -1.11)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1235782941.74435@g3t64io7CjnF9A1DtPYvmg
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: SHA-1 MBR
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
X-List-Received-Date: Sat, 21 Feb 2009 01:02:48 -0000

Jan Alsenz wrote:
> Yes, that was my point. You need a trusted first step.
> But the only thing besides a TPM, that can be used for this is the BIOS,
> which can be flashed.
> And even, if we assume, that we can construct a BIOS that only boots if the
> MBR hash matches and can not be flashed prior to this point, there are
> still two points missing:
> - After the system has started, the BIOS could be flashed. This is a very
> possible scenario in a multi user environment.
> - They could take out the disk and put it in another machine, tamper with
> the boot code and switch it on. And all your protection is gone.
>   Ok, you could try to put a needed key in the BIOS too, but then we're
> back to problem one - and the BIOS can not check if a request for the key
> is valid. I'm not even sure, if something in the BIOS can be read
> protected.

BIOS could be in ROM, un-flashable, including hash/keys and all!  Refuse to 
boot if the hash doesn't match!  Admittedly this poses some limitations on 
whether the system can be upgraded, depending how sophisticated you want to 
be.



