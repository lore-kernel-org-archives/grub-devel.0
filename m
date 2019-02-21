Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwpjs-0001Zw-Ip
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 09:54:16 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52858)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1gwpjq-0001V7-ST
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:54:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1gwpjp-00066h-UV
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:54:14 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118]:40670)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <93sam@debian.org>) id 1gwpjp-00065N-OA
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:54:13 -0500
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.89)
	(envelope-from <93sam@debian.org>)
	id 1gwpjn-0003xk-2o; Thu, 21 Feb 2019 14:54:11 +0000
Received: from steve by tack.einval.org with local (Exim 4.89)
	(envelope-from <93sam@debian.org>)
	id 1gwpjQ-00024W-Je; Thu, 21 Feb 2019 14:53:48 +0000
Date: Thu, 21 Feb 2019 14:53:48 +0000
From: Steve McIntyre <93sam@debian.org>
To: dann frazier <dann.frazier@canonical.com>, leif.lindholm@linaro.org
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
Message-ID: <20190221145343.u5aeudro5llhsjt2@tack.einval.com>
References: <20190211024234.6975-1-93sam@debian.org>
	<20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
	<CALdTtnvcoCnkmdeK70_d4FHNWzDRshUuE+q8afUKBQwui-jfqQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CALdTtnvcoCnkmdeK70_d4FHNWzDRshUuE+q8afUKBQwui-jfqQ@mail.gmail.com>
X-attached: none
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 93.93.131.118
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 21 Feb 2019 14:54:15 -0000

On Thu, Feb 21, 2019 at 03:23:55PM +0100, dann frazier wrote:
>On Thu, Feb 21, 2019 at 12:42 PM Leif Lindholm <leif.lindholm@linaro.org> wrote:
>>
>> Hi Steve,
>>
>> On Mon, Feb 11, 2019 at 02:42:34AM +0000, Steve McIntyre wrote:
>> > Much like on x86, we can work out if the system is running on top of
>> > EFI firmware. If so, return "arm-efi". If not, fall back to
>> > "arm-uboot" as previously.
>>
>> Right, this clearly needs a fix.
>>
>> > Heavily inspired by the existing code for x86.
>>
>> Mmm. I would much prefer if we could break out the efi test in a
>> separate helper function. And clean it up while we're at it.
>
>fyi, I made an attempt at this a while back:
>http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00082.html
>http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00081.html
>http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00083.html

Arg, sorry - never saw those or I'd have commented already. :-/

Looking now:

 * I'm not sure I'd bother with the is_efi() change in the
   Windows-specific code but meh. :-)

 * You're only allowing arm-efi as a default when is_virt() is
   true. While I'm also *initially* caring about armhf VMs myself, I
   think that changes in recent U-Boot mean that arm-efi is a sensible
   option on bare metal too?

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
You lock the door
And throw away the key
There's someone in my head but it's not me 


