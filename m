Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwpYY-0002IN-2b
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 09:42:34 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49882)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1gwpYV-0002G6-8o
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:42:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <93sam@debian.org>) id 1gwpYQ-0003hz-Sf
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:42:31 -0500
Received: from cheddar.halon.org.uk ([93.93.131.118]:39558)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <93sam@debian.org>) id 1gwpYF-0003UA-MQ
	for grub-devel@gnu.org; Thu, 21 Feb 2019 09:42:17 -0500
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.89)
	(envelope-from <93sam@debian.org>)
	id 1gwpYA-0002uf-TP; Thu, 21 Feb 2019 14:42:10 +0000
Received: from steve by tack.einval.org with local (Exim 4.89)
	(envelope-from <93sam@debian.org>)
	id 1gwpY6-00055Q-In; Thu, 21 Feb 2019 14:42:06 +0000
Date: Thu, 21 Feb 2019 14:42:06 +0000
From: Steve McIntyre <93sam@debian.org>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
Message-ID: <20190221144200.inha6n32o2pj2qa3@tack.einval.com>
References: <20190211024234.6975-1-93sam@debian.org>
	<20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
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
X-List-Received-Date: Thu, 21 Feb 2019 14:42:32 -0000

Hey Leif,

On Thu, Feb 21, 2019 at 11:41:10AM +0000, Leif Lindholm wrote:
>On Mon, Feb 11, 2019 at 02:42:34AM +0000, Steve McIntyre wrote:
>> Much like on x86, we can work out if the system is running on top of
>> EFI firmware. If so, return "arm-efi". If not, fall back to
>> "arm-uboot" as previously.
>
>Right, this clearly needs a fix.

Yup!

>> Heavily inspired by the existing code for x86.
>
>Mmm. I would much prefer if we could break out the efi test in a
>separate helper function. And clean it up while we're at it.

ACK. I was looking for a quick change, but I'll be less lazy. :-)

...

>>  const char *
>> +grub_install_get_default_arm_platform (void)
>> +{
>> +  /*
>> +     On Linux, we need the efivars kernel modules.
>> +     If no EFI is available this module just does nothing
>> +     besides a small hello and if we detect efi we'll load it
>> +     anyway later. So it should be safe to
>> +     try to load it here.
>> +   */
>> +  grub_util_exec_redirect_all ((const char * []){ "modprobe", "efivars", NULL },
>> +			       NULL, NULL, "/dev/null");
>
>So, I guess this is a "safe" operation. But efivars isn't the
>interface that should be used these days - efivarfs is.
>The efivars library will always use efivarfs
>(mounted on /sys/firmware/efi/efivars) in preference to efivars
>(available through /sys/firmware/efi/vars).
>
>Since it's safe, we may leave it in for someone running bleeding edge
>grub on an ancient system, or just using a misconfigured kernel.
>But the comment is misleading. I would suggest changing it to
>something like:
>
>  /*
>      Linux uses efivarfs (mounted on /sys/firmware/efi/efivars)
>      to access the EFI variable store.
>      Some legacy systems may still use the deprecated efivars
>      interface (accessed through /sys/firmware/efi/vars).
>      Where both are present, libefivar will use the former in
>      preference, so attempting to load efivars will not interfere
>      with later operations.
>  */

ACK. Using your text. :-)

Patch v2 on its way in a mo.

-- 
Steve McIntyre, Cambridge, UK.                                steve@einval.com
We don't need no education.
We don't need no thought control.


