Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZtim-0000MO-8w
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 17:45:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZtik-0000MJ-Di
	for grub-devel@gnu.org; Sat, 08 Aug 2009 17:44:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZtig-0000M7-Vy
	for grub-devel@gnu.org; Sat, 08 Aug 2009 17:44:58 -0400
Received: from [199.232.76.173] (port=48339 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZtig-0000M4-QC
	for grub-devel@gnu.org; Sat, 08 Aug 2009 17:44:54 -0400
Received: from mailout05.t-online.de ([194.25.134.82]:34202)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1MZtig-0005gl-Di
	for grub-devel@gnu.org; Sat, 08 Aug 2009 17:44:54 -0400
Received: from fwd00.aul.t-online.de by mailout05.t-online.de with smtp 
	id 1MZtie-0006d9-00; Sat, 08 Aug 2009 23:44:52 +0200
Received: from [10.3.2.2]
	(E2wU64ZYZh4pjmeUYcWg02ARVJk8nDaGnwfzptJLeJ9bAbPjrWkXGsxQegVmgfIZXY@[217.235.223.203])
	by fwd00.aul.t-online.de
	with esmtp id 1MZtiU-1mmmem0; Sat, 8 Aug 2009 23:44:42 +0200
Message-ID: <4A7DF1D5.7020301@t-online.de>
Date: Sat, 08 Aug 2009 23:44:53 +0200
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.21) Gecko/20090403 SeaMonkey/1.1.16
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090802232422.GA23320@thorin>
	<20090804192715.GA14820@thorin>	<d7ead6de0908041309v888c2ael39c9e51906a1083@mail.gmail.com>	<4A791A24.8050602@t-online.de>
	<20090807105810.GB6695@thorin>	<a5d587fb0908070417q34d885f2sd47182ea5c782322@mail.gmail.com>	<20090807114344.GO6695@thorin>
	<a5d587fb0908071555l383b0db4ib0c9cf94de68d1a8@mail.gmail.com>
In-Reply-To: <a5d587fb0908071555l383b0db4ib0c9cf94de68d1a8@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ID: E2wU64ZYZh4pjmeUYcWg02ARVJk8nDaGnwfzptJLeJ9bAbPjrWkXGsxQegVmgfIZXY
X-TOI-MSGID: d2ffbaa9-f4e4-4ec8-8498-c08a7a0060eb
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] ntldr support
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
X-List-Received-Date: Sat, 08 Aug 2009 21:44:59 -0000

Michal Suchanek wrote:
>
> I tried putting the ntldr binary on an empty fat32 disk and loading
> with the grub ntldr command.
>
> The system just reboots.
>
>   

This also happens when ntldr is loaded by the regular boot code in 
PBR+boot area.
It is apparently the normal(?-) behavior when ntdetect.com is missing.

-- 
Regards,
Christian Franke



