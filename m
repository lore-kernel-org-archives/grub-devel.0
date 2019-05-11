Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hPRno-0003Kx-JU
	for mharc-grub-devel@gnu.org; Sat, 11 May 2019 09:12:36 -0400
Received: from eggs.gnu.org ([209.51.188.92]:36959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <powerpc@ogness.net>) id 1hPMGA-0002uv-Rg
	for grub-devel@gnu.org; Sat, 11 May 2019 03:17:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <powerpc@ogness.net>) id 1hPMG9-0001YE-Rv
	for grub-devel@gnu.org; Sat, 11 May 2019 03:17:30 -0400
Received: from langrock.org ([178.77.97.68]:37848)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <powerpc@ogness.net>) id 1hPMG9-0001Tw-ME
	for grub-devel@gnu.org; Sat, 11 May 2019 03:17:29 -0400
Received: from p54a4d294.dip0.t-ipconnect.de ([84.164.210.148]
	helo=lonestar.fn.ogness.net)
	by langrock.org with esmtpsa (TLS1.2:DHE_RSA_AES_256_CBC_SHA256:256)
	(Exim 4.80) (envelope-from <powerpc@ogness.net>)
	id 1hPMEt-0006lZ-JA; Sat, 11 May 2019 09:16:11 +0200
Received: from lonestar.fn.ogness.net (lonestar.fn.ogness.net [192.168.0.1])
	by lonestar.fn.ogness.net (8.14.4/8.14.4/Debian-8+deb8u2) with ESMTP id
	x4B7G4pk030451; Sat, 11 May 2019 09:16:05 +0200
From: John Ogness <powerpc@ogness.net>
To: debian-powerpc@lists.debian.org
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Debian Installer GRUB test image available
References: <304142f4-7393-7051-98b8-46da6f6dcade@physik.fu-berlin.de>
	<41AF1373-3EE4-4DC9-831A-079186F994CE@gmail.com>
	<e1bbc145-ee9b-e916-6151-20d9755b00a2@physik.fu-berlin.de>
	<8D07108B-9A27-4989-AA9F-5CC588F88B4A@gmail.com>
	<8aafed57-0e23-ad87-0540-ee297d228b25@physik.fu-berlin.de>
	<87ftptapiv.fsf@lonestar.fn.ogness.net>
	<5a638697-bb76-4ab0-5638-6a19be321679@physik.fu-berlin.de>
	<87pnoxyi7a.fsf@lonestar.fn.ogness.net>
	<2546f533-3454-b116-b3be-c34851d034ca@physik.fu-berlin.de>
	<871s15ki8z.fsf@lonestar.fn.ogness.net>
	<ea160111-971c-25ef-ddf7-55fc9bc6b8b9@physik.fu-berlin.de>
	<593e66d4-e468-fa87-8c06-4ef756c5061b@physik.fu-berlin.de>
Date: Sat, 11 May 2019 09:16:00 +0200
In-Reply-To: <593e66d4-e468-fa87-8c06-4ef756c5061b@physik.fu-berlin.de> (John
	Paul Adrian Glaubitz's message of "Sat,
	11 May 2019 08:22:54 +0200")
Message-ID: <87sgtlpikv.fsf@lonestar.fn.ogness.net>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/23.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 178.77.97.68
X-Mailman-Approved-At: Sat, 11 May 2019 09:12:35 -0400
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
X-List-Received-Date: Sat, 11 May 2019 07:17:31 -0000

On 2019-05-11, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:
>>> If you find some time, I think it would be interesting if we had a
>>> grub-boot test image where BootX is using:
>>>
>>> <BOOT-SCRIPT>
>>> boot &device;:,\System\Library\CoreServices\grub.elf
>>> </BOOT-SCRIPT>
>>>
>>> I suspect Apple users would then be able to "properly" boot from USB
>>> with:
>>>
>>> boot usb0/disk:,\\:tbxi
>> 
>> Well, I can do a test build if you like with the file manually edited.
>> 
>> If that fixes the USB issue, we can just send a patch to GRUB upstream
>> to fix the issue just before the release.
>
> I have done this now. Please try the following test image:
>
>> https://cdimage.debian.org/cdimage/ports/grub-test/debian-10.0-powerpc-grub-new-NETINST-1.iso

Thank you for creating that image. Unfortunately it does not do as I
expected on my iBook G4. Despite the BootX boot script containing:

<BOOT-SCRIPT>
boot &device;:,\System\Library\CoreServices\grub.elf
</BOOT-SCRIPT>

When trying to boot the ISO from USB stick using the OF command:

boot usb0/disk:,\\:tbxi
   or
boot usb0/disk:,\\BootX

it still yields an error and shows that it tried:

boot usb0/disk::,\System\Library\CoreServices\grub.elf

(notice the double ":").

Manually booting grub with the OF command:

boot usb0/disk:,\System\Library\CoreServices\grub.elf
    or
boot usb0/disk:,\\grub.elf

works. I had assumed that the extra ":" was coming from "&partition;"
but that does not seem to be the case.

I still believe specifying "&partition;" for an MSDOS partition table is
incorrect because specifying a partition number invokes mac-parts, which
is then unable to read the MSDOS partition table. (Using &partition; for
the _installed_ grub works correctly because in that case we have an
Apple partition table.)

I will continue to investigate why the double colon is showing up and do
some experimentation with different values to better understand how the
iBook G4 firmware is handling the MSDOS partition table.

John Ogness

