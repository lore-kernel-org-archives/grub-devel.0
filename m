Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBBpY-0000mM-IZ
	for mharc-grub-devel@gnu.org; Tue, 24 Jun 2008 12:57:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBBpX-0000mF-4f
	for grub-devel@gnu.org; Tue, 24 Jun 2008 12:57:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBBpV-0000km-Pb
	for grub-devel@gnu.org; Tue, 24 Jun 2008 12:57:18 -0400
Received: from [199.232.76.173] (port=60087 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBBpV-0000kb-Mg
	for grub-devel@gnu.org; Tue, 24 Jun 2008 12:57:17 -0400
Received: from mta21.charter.net ([216.33.127.81]:58033)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KBBpV-0001Cy-8v
	for grub-devel@gnu.org; Tue, 24 Jun 2008 12:57:17 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080624165706.YMCR23078.mta21.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 12:57:06 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080624165706.IYHU3194.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 12:57:06 -0400
Message-ID: <48612762.1090808@isaac.cedarswampstudios.org>
Date: Tue, 24 Jun 2008 12:57:06 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>	<ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>	<4860EE1F.7000207@isaac.cedarswampstudios.org>
	<ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>
In-Reply-To: <ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Tue, 24 Jun 2008 16:57:19 -0000

Bean wrote:
>> - linux then initrd doesn't run out of memory (that fix is still there).  On
>> the other hand, 'linux' with wrong parameters so I repeated the command, did
>> give me such an error.  In any case, trying again perfectly and booting,
>> gave me the same (as my last test with your EFI patches) hanging on the GRUB
>> terminal, not booting successfully.
>>
> 
> What's the kernel version ? Perhaps you need the latest 2.6.25 series.

oh, maybe. It's an Ubuntu kernel.
 > uname -a
Linux east 2.6.24-19-generic #1 SMP Wed Jun 18 14:43:41 UTC 2008 i686 
GNU/Linux

> Also, you can try adding video=efifb to the command line, does it show
> kernel message ?

I'll try that soon, does it need any special customization of the kernel?

>> - appleloader always tells me "Model : Core Duo/Solo" and nothing else (no
>> matter whether I give it a parameter or not).  If I say "boot" nothing
>> happens, it just stays in GRUB prompt and I can enter more commands.
>>  (admittedly, I think I didn't *have* anything to boot in my CD drive, USB
>> or MBR)
> 
> The model is quite old, it's possible that it uses xom. Is there a
> /System/Library/CoreServices/xom.efi in the OSX partition ?

only one year old :)))

No, there isn't.. the only .efi file in that directory is 
/System/Library/CoreServices/boot.efi

-Isaac


