Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwqHT-0006LG-Gp
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 10:28:59 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34121)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1gwqHQ-0006Im-U7
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:28:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <glaubitz@physik.fu-berlin.de>) id 1gwqHO-0002RT-Tv
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:28:56 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:38001)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <glaubitz@physik.fu-berlin.de>)
	id 1gwqHM-0002FO-Oe
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:28:53 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
	by outpost.zedat.fu-berlin.de (Exim 4.85)
	with esmtps (TLSv1.2:ECDHE-RSA-AES256-GCM-SHA384:256)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1gwqHA-002vdH-Ui>; Thu, 21 Feb 2019 16:28:40 +0100
Received: from suse-laptop.physik.fu-berlin.de ([160.45.32.140])
	by inpost2.zedat.fu-berlin.de (Exim 4.85)
	with esmtpsa (TLSv1.2:AES128-SHA:128)
	(envelope-from <glaubitz@physik.fu-berlin.de>)
	id <1gwqHA-002krF-OK>; Thu, 21 Feb 2019 16:28:40 +0100
Subject: Re: [PATCH] ieee1275: Include a.out header in assembly of sparc64
	boot loader
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Eric Snowberg <eric.snowberg@oracle.com>
References: <20190209133904.2885-1-glaubitz@physik.fu-berlin.de>
	<20190220205917.rm7uwoh536dpe35w@tomti.i.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Openpgp: preference=signencrypt
Autocrypt: addr=glaubitz@physik.fu-berlin.de; keydata=
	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
	scOkTAZQGVpD/8AaLH4v1w==
Message-ID: <3e3fd3a7-dbee-34c0-5094-59ab2c6051e3@physik.fu-berlin.de>
Date: Thu, 21 Feb 2019 16:28:40 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.5.0
MIME-Version: 1.0
In-Reply-To: <20190220205917.rm7uwoh536dpe35w@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Originating-IP: 160.45.32.140
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 130.133.4.66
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
X-List-Received-Date: Thu, 21 Feb 2019 15:28:58 -0000

Hi Daniel!

Thanks for the review!

On 2/20/19 9:59 PM, Daniel Kiper wrote:
> On Sat, Feb 09, 2019 at 02:39:05PM +0100, John Paul Adrian Glaubitz wrote:
>> Recent versions of binutils dropped support for the a.out and COFF
>> formats on sparc64 targets. Since the boot loader on sparc64 is
>> supposed to be an a.out binary and the a.out header entries are
>> rather simple to calculate in our case, we just write the header
>> ourselves instead of relying on external tools to do that.
> 
> I am OK with the approach but:
>   - I would like to hear Eric's opinion about it;
>     or even see his RB on the final version of the patch,

Ok.

>> -  sparc64_ieee1275_objcopyflags = '-O a.out-sunos-big';
>> -  sparc64_ieee1275_ldflags = ' -Wl,-Ttext=0x4000';
>> +  sparc64_ieee1275_ldflags = ' -Wl,-Ttext=0x3fe0';
> 
> I would like to ask you to add the comment what this number means and
> why this number.

This is just the offset of the text segment adjusted with the a.out
header added to the beginning of the assembly code. As we're writing
out the header in the assembly source ourselves, we have to adjust
the offset.

The entry point is at 0x4000.

>>    objcopyflags = '-O binary';
>>    enable = i386_pc;
>> @@ -432,8 +431,7 @@ image = {
>>    i386_pc_ldflags = '$(TARGET_IMG_BASE_LDOPT),0x7C00';
>>
>>    sparc64_ieee1275 = boot/sparc64/ieee1275/boot.S;
>> -  sparc64_ieee1275_objcopyflags = '-O a.out-sunos-big';
>> -  sparc64_ieee1275_ldflags = ' -Wl,-Ttext=0x4000';
>> +  sparc64_ieee1275_ldflags = ' -Wl,-Ttext=0x3fe0';
> 
> Ditto.

Same here.

>>    sparc64_ieee1275_cppflags = '-DCDBOOT=1';
>>
>>    objcopyflags = '-O binary';
>> diff --git a/grub-core/boot/sparc64/ieee1275/boot.S b/grub-core/boot/sparc64/ieee1275/boot.S
>> index 9ea9b4e06..a534e1853 100644
>> --- a/grub-core/boot/sparc64/ieee1275/boot.S
>> +++ b/grub-core/boot/sparc64/ieee1275/boot.S
>> @@ -21,6 +21,18 @@
>>
>>  	.text
>>  	.align	4
>> +	/* We're writing the a.out header ourselves as newer
>> +	 * upstream versions of binutils no longer support
>> +	 * the a.out format on sparc64.
>> +	 */
>> +	.word	0x1030107                        /* magic number */
>> +	.word	512 - GRUB_BOOT_AOUT_HEADER_SIZE /* size of text segment */
> 
> Why 512 - GRUB_BOOT_AOUT_HEADER_SIZE? Please add the comment.

The complete sector size is 512 but we have to make space for the header.

>> +	.word	0                                /* size of initialized data */
>> +	.word	0                                /* size of uninitialized data */
>> +	.word	0                                /* size of symbol table || checksum */
>> +	.word	_start                           /* entry point */
>> +	.word	0                                /* size of text relocation */
>> +	.word	0                                /* size of data relocation */
> 
> I assume that 0 means that we do not care. Could you say it somewhere in the comments?

We just have a text section, nothing else. Hence everything else is zero.

>>  	.globl	_start
>>  _start:
>>  	/* OF CIF entry point arrives in %o4 */
>> @@ -41,9 +53,9 @@ pic_base:
>>  	 * After loading in that block we will execute it by jumping to the
>>  	 * load address plus the size of the prepended A.OUT header (32 bytes).
>>  	 */
>> -	.org GRUB_BOOT_MACHINE_BOOT_DEVPATH
>> +	.org GRUB_BOOT_MACHINE_BOOT_DEVPATH + GRUB_BOOT_AOUT_HEADER_SIZE
>>  boot_path:
>> -	.org GRUB_BOOT_MACHINE_KERNEL_BYTE
>> +	.org GRUB_BOOT_MACHINE_KERNEL_BYTE + GRUB_BOOT_AOUT_HEADER_SIZE
>>  boot_path_end:
>>  kernel_byte:		.xword (2 << 9)
>>  kernel_address:		.word  GRUB_BOOT_MACHINE_KERNEL_ADDR
>> @@ -52,7 +64,7 @@ kernel_address:		.word  GRUB_BOOT_MACHINE_KERNEL_ADDR
>>  #define boot_path_end (_start + 1024)
>>  #include <grub/offsets.h>
>>
>> -	.org 8
>> +	.org 8 + GRUB_BOOT_AOUT_HEADER_SIZE
> 
> If you touch code like that please add comment why 8 + GRUB_BOOT_AOUT_HEADER_SIZE.
> Or use a constant with meaningful name instead of 8.

The 8 is already there. The offset is again just being adjusted to accommodate
the a.out header size which we're now adding ourselves instead of letting
binutils do it for us.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

