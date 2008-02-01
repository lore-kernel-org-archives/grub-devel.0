Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JL0Nv-0006Fq-Ga
	for mharc-grub-devel@gnu.org; Fri, 01 Feb 2008 13:13:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JL0Nu-0006Eq-5O
	for grub-devel@gnu.org; Fri, 01 Feb 2008 13:13:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JL0Ns-0006E6-CE
	for grub-devel@gnu.org; Fri, 01 Feb 2008 13:13:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JL0Ns-0006Dl-2D
	for grub-devel@gnu.org; Fri, 01 Feb 2008 13:13:04 -0500
Received: from smtp-vbr17.xs4all.nl ([194.109.24.37])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JL0Nr-00024i-Nl
	for grub-devel@gnu.org; Fri, 01 Feb 2008 13:13:03 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr17.xs4all.nl (8.13.8/8.13.8) with ESMTP id m11ID2nP035332
	for <grub-devel@gnu.org>; Fri, 1 Feb 2008 19:13:02 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <C42E01D86D0A3E449FA3347AE3E44FEEBF79AE@ms1.clevo.com.tw>
	<47A04C6C.9AA3.0054.0@positivo.com.br>
	<C42E01D86D0A3E449FA3347AE3E44FEEBF79EE@ms1.clevo.com.tw>
	<59811.201.21.145.69.1201883094.squirrel@webmail.sistemafenix.com.br>
Mail-Copies-To: mgerards@xs4all.nl
Date: Fri, 01 Feb 2008 19:14:43 +0100
In-Reply-To: <59811.201.21.145.69.1201883094.squirrel@webmail.sistemafenix.com.br>
	(gilberto@sistemafenix.com.br's message of "Fri, 1 Feb 2008 14:24:54
	-0200 (BRST)")
Message-ID: <87myqkee7g.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: Gilberto GRUB2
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
X-List-Received-Date: Fri, 01 Feb 2008 18:13:06 -0000

gilberto@sistemafenix.com.br writes:

> HI I can compiled without problem the was my system is resolved now.
> My grub.cfg is ok the boot is ok. But the menu didn't change. Maybe could
> be two things: or your rotine is wrong or the bios don't have the correcr
> value in adress of the memory.
> What do you think?
>
> It's possible the rotine show the value of the adress??

You could print the value using grub_printf.

--
Marco



