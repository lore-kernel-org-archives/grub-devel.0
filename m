Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZSAq-0000NR-LZ
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 12:20:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZSAo-0000N8-D0
	for grub-devel@gnu.org; Fri, 07 Aug 2009 12:20:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZSAj-0000Mk-9f
	for grub-devel@gnu.org; Fri, 07 Aug 2009 12:20:05 -0400
Received: from [199.232.76.173] (port=45444 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZSAj-0000Mh-5O
	for grub-devel@gnu.org; Fri, 07 Aug 2009 12:20:01 -0400
Received: from mailout11.t-online.de ([194.25.134.85]:40678)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1MZSAi-0001Od-QE
	for grub-devel@gnu.org; Fri, 07 Aug 2009 12:20:01 -0400
Received: from fwd00.aul.t-online.de by mailout11.t-online.de with smtp 
	id 1MZSAg-0001B0-01; Fri, 07 Aug 2009 18:19:58 +0200
Received: from [10.3.2.2]
	(Sa1LVTZSrhVj+UZKZsr8BaOag2IqacMnvCauDBqyF5lu17HQsEYya0I3muxJ6EqgCq@[217.235.206.84])
	by fwd00.aul.t-online.de
	with esmtp id 1MZSAY-0mX8C00; Fri, 7 Aug 2009 18:19:50 +0200
Message-ID: <4A7C5431.5080201@t-online.de>
Date: Fri, 07 Aug 2009 18:20:01 +0200
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.21) Gecko/20090403 SeaMonkey/1.1.16
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090807134614.GA8719@thorin>	<d7ead6de0908070701lf0c082w92245d27f49fc256@mail.gmail.com>
	<d7ead6de0908070706k5b594aech51d263164a6e7bc8@mail.gmail.com>
In-Reply-To: <d7ead6de0908070706k5b594aech51d263164a6e7bc8@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-ID: Sa1LVTZSrhVj+UZKZsr8BaOag2IqacMnvCauDBqyF5lu17HQsEYya0I3muxJ6EqgCq
X-TOI-MSGID: 12503dba-9d9a-4d6e-909c-12076e4dbf4b
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Solving the grub-pe2elf problem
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
X-List-Received-Date: Fri, 07 Aug 2009 16:20:06 -0000

Vladimir 'phcoder' Serbinenko wrote:
> If you see pe2elf as being too much of a burden we may switch to
> objconv: http://www.agner.org/optimize/. It's already used in
> conjunction with Apple Mach-O toolchain. It's not a GNU project but is
> licensed under GPL.
>   

Thanks for the hint, I will try objconv it soon.

-- 
Regards,
Christian Franke



