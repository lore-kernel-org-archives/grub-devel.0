Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MvXfX-0005YH-Ks
	for mharc-grub-devel@gnu.org; Wed, 07 Oct 2009 10:39:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MvXfV-0005XO-8C
	for grub-devel@gnu.org; Wed, 07 Oct 2009 10:39:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MvXfQ-0005Ud-Q2
	for grub-devel@gnu.org; Wed, 07 Oct 2009 10:39:04 -0400
Received: from [199.232.76.173] (port=52661 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MvXfQ-0005UV-FB
	for grub-devel@gnu.org; Wed, 07 Oct 2009 10:39:00 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:53162)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MvXfP-0008Ip-V5
	for grub-devel@gnu.org; Wed, 07 Oct 2009 10:39:00 -0400
Received: from [85.180.29.86] (e180029086.adsl.alicedsl.de [85.180.29.86])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0M6ydl-1M8H6S2mH7-00x7iN; Wed, 07 Oct 2009 16:38:57 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <b2ac5deb0910070652y4ebecc46o7d7cdc1012f9dbcb@mail.gmail.com>
References: <b2ac5deb0910070652y4ebecc46o7d7cdc1012f9dbcb@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Wed, 07 Oct 2009 16:38:56 +0200
Message-Id: <1254926336.2818.5.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/Scr9roWYaHKHp5eAP+o8h32HrVotZSZpQfcS
	msiTJ0MvlAGH0vuRBCoQwoamnNRxfCsi1NEuoG3SIH4zZ+lgAw
	umtVJFiVvDiIoP5t5cHmA==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Handling multiple cores by GRUB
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
X-List-Received-Date: Wed, 07 Oct 2009 14:39:05 -0000

Am Mittwoch, den 07.10.2009, 19:22 +0530 schrieb Swapnil Pimpale:
> Hi All,
> 
> I am trying to understand the grub code (GRUB-0.97). 

GRUB Legacy is dead for us.
But your questions also apply to GRUB 2 so I answer them.

> I have a specific query regarding SMP systems. How are multiple cores
> handled by grub? Are multiple cores active in the grub initially or
> only one core is active when GRUB takes charge from the BIOS?

Only 1, just as in DOS or similar systems, which mainly rely on BIOS.

> Also, can anyone suggest any tools to live debug the GRUB code?

http://grub.enbug.org/DebuggingWithGDB
But the pages there are outdated and even with them updated I myself
couldn't figure out how to debug code in the modules.
Only the code in the kernel worked.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



