Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZu2C-0007VX-Hr
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 18:05:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZu2A-0007Te-Kw
	for grub-devel@gnu.org; Sat, 08 Aug 2009 18:05:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZu24-0007T0-Je
	for grub-devel@gnu.org; Sat, 08 Aug 2009 18:05:01 -0400
Received: from [199.232.76.173] (port=35746 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZu24-0007Sx-GL
	for grub-devel@gnu.org; Sat, 08 Aug 2009 18:04:56 -0400
Received: from mailout10.t-online.de ([194.25.134.21]:49162)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1MZu23-0007zq-Sx
	for grub-devel@gnu.org; Sat, 08 Aug 2009 18:04:56 -0400
Received: from fwd01.aul.t-online.de by mailout10.t-online.de with smtp 
	id 1MZu22-0003Or-00; Sun, 09 Aug 2009 00:04:54 +0200
Received: from [10.3.2.2]
	(GoZlAQZZghwXj3IFMa6DGa1Lek+ALgKydkRYsZXKva-mrLTBKAp62-YhnJJRv7wQr8@[217.235.223.203])
	by fwd01.aul.t-online.de
	with esmtp id 1MZu1m-0JkDjc0; Sun, 9 Aug 2009 00:04:38 +0200
Message-ID: <4A7DF680.6050006@t-online.de>
Date: Sun, 09 Aug 2009 00:04:48 +0200
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.21) Gecko/20090403 SeaMonkey/1.1.16
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090807134614.GA8719@thorin>	<d7ead6de0908070701lf0c082w92245d27f49fc256@mail.gmail.com>	<d7ead6de0908070706k5b594aech51d263164a6e7bc8@mail.gmail.com>	<4A7C5431.5080201@t-online.de>
	<ca0f59980908071027s7764455udea7d603c5c32583@mail.gmail.com>
In-Reply-To: <ca0f59980908071027s7764455udea7d603c5c32583@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-ID: GoZlAQZZghwXj3IFMa6DGa1Lek+ALgKydkRYsZXKva-mrLTBKAp62-YhnJJRv7wQr8
X-TOI-MSGID: 732aca44-e2f4-423a-91d4-1ec87b95257c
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
X-List-Received-Date: Sat, 08 Aug 2009 22:05:03 -0000

Bean wrote:
> You could also check out my new object format at
> http://github.com/bean123/grub, lib branch. It supports conversion of
> pe/elf/mach-o object file to a grub specific format, so that you can
> use native build tool in Linux/OSX/Windows, no need for linker and
> converter. It also reduce compile time by half and generate module
> file much smaller that the current format.
>
>   

Tested successfully on Cygwin - Nice work!

-- 
Regards,
Christian Franke



