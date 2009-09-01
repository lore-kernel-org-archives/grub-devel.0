Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiYOU-0000Ii-Vb
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 14:47:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiYOU-0000Id-0m
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:47:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiYOO-0000I4-4U
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:47:48 -0400
Received: from [199.232.76.173] (port=55280 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiYON-0000I1-T3
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:47:43 -0400
Received: from arnold.marlboro.edu ([206.192.68.78]:38980)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1MiYON-0007WL-JE
	for grub-devel@gnu.org; Tue, 01 Sep 2009 14:47:43 -0400
Received: from akbar.marlboro.edu (akbar.marlboro.edu [10.1.2.5])
	by arnold.marlboro.edu (Postfix) with ESMTP id 22C83178061;
	Tue,  1 Sep 2009 14:47:34 -0400 (EDT)
Received: from xyz.marlboro.edu (xyz.marlboro.edu [10.1.2.29])
	by akbar.marlboro.edu (Postfix) with ESMTP id 10B3B11E5E9;
	Tue,  1 Sep 2009 14:47:34 -0400 (EDT)
Received: from [10.1.5.160] (mdhcp5-160.marlboro.edu [10.1.5.160])
	by xyz.marlboro.edu (Postfix) with ESMTP id B5D613AC0C1;
	Tue,  1 Sep 2009 14:47:32 -0400 (EDT)
Message-ID: <4A9D6C47.3020806@isaac.cedarswampstudios.org>
Date: Tue, 01 Sep 2009 14:47:35 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.23 (X11/20090817)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <d7ead6de0909010845s71e94333t97d486c8ab882ccd@mail.gmail.com>
	<d7ead6de0909011050g7a57ccedh1ad457b7d9da41ab@mail.gmail.com>
In-Reply-To: <d7ead6de0909011050g7a57ccedh1ad457b7d9da41ab@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-MailScanner-Information: Please contact techsupport@marlboro.edu
	for more information
X-Marlboro-MailScanner: Found to be clean, clean
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 22C83178061.AA5D5
X-Marlboro-SpamCheck: not spam (whitelisted), SpamAssassin (not cached,
	score=-1.799, required 6, autolearn=disabled, ALL_TRUSTED -1.80,
	BAYES_50 0.00)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1252435654.96713@pzKm4jp+CyHWrS6+BKPR+Q
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [RFC] multiboot ammendment firmware info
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
X-List-Received-Date: Tue, 01 Sep 2009 18:47:50 -0000

Vladimir 'phcoder' Serbinenko wrote:
>> If flags[13] is set 2 fields are defined on addresses 104-107 resp 108-116
>> First field is firmware type
> 2 - BIOS. 16-bit mode BIOS interrupts are available. Second field is invalid
> 5 - 32-bit EFI. Second field contains pointer to EFI system table.

What about on Apple's EFI with its "compatibility" BIOS also activated? 
  Don't both firmware interfaces work then, and one could theoretically 
want to pass both EFI and BIOS as parameter here?

-Isaac


