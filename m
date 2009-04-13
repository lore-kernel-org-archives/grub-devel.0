Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtSqK-0002B5-Kv
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 16:33:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtSqH-0002Ay-QE
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:33:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtSqG-0002Am-Eu
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:33:20 -0400
Received: from [199.232.76.173] (port=47817 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtSqG-0002Aj-8w
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:33:20 -0400
Received: from [74.93.104.97] (port=57701 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LtSqF-0005IP-TO
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:33:20 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 0170135C4AC;
	Mon, 13 Apr 2009 13:33:10 -0700 (PDT)
Date: Mon, 13 Apr 2009 13:33:10 -0700 (PDT)
Message-Id: <20090413.133310.47230126.davem@davemloft.net>
To: grub-devel@gnu.org, rmh@aybabtu.com
From: David Miller <davem@davemloft.net>
In-Reply-To: <20090413142910.GG12170@thorin>
References: <20090411.010831.253612421.davem@davemloft.net>
	<20090413142910.GG12170@thorin>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH]: grub: Allow to control objcopy '-B' argument from
 foo.rmk files.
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
X-List-Received-Date: Mon, 13 Apr 2009 20:33:22 -0000

From: Robert Millan <rmh@aybabtu.com>
Date: Mon, 13 Apr 2009 16:29:10 +0200

> On Sat, Apr 11, 2009 at 01:08:31AM -0700, David Miller wrote:
>> index 7dfb854..b4f1353 100644
>> --- a/conf/i386-pc.rmk
>> +++ b/conf/i386-pc.rmk
>> @@ -17,26 +17,31 @@ pkglib_IMAGES = boot.img diskboot.img kernel.img pxeboot.img lnxboot.img \
>>  boot_img_SOURCES = boot/i386/pc/boot.S
>>  boot_img_ASFLAGS = $(COMMON_ASFLAGS)
>>  boot_img_LDFLAGS = $(COMMON_LDFLAGS) $(TARGET_IMG_LDFLAGS) -Wl,-Ttext,7C00
>> +boot_img_IMG_FMT = binary
> 
> Wait, isn't raw format implicit in the _img_ part of the variable name?
> 
> If it was ELF, we'd have boot_elf_..., right?

We have "images" which match the foo_img_* pattern, modules,
scripts, and "everything else" which we call programs and
the foo_elf_* rules match.

Feel free to double-check my attempted interpretation of the
code in genmk.rb

Really, I am pretty sure this is the best way to handle this.


