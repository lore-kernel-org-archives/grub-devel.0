Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KB81J-0006Z5-IW
	for mharc-grub-devel@gnu.org; Tue, 24 Jun 2008 08:53:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KB81H-0006Yo-KJ
	for grub-devel@gnu.org; Tue, 24 Jun 2008 08:53:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KB81G-0006YY-J2
	for grub-devel@gnu.org; Tue, 24 Jun 2008 08:53:10 -0400
Received: from [199.232.76.173] (port=59408 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KB81G-0006YV-Dx
	for grub-devel@gnu.org; Tue, 24 Jun 2008 08:53:10 -0400
Received: from mta31.charter.net ([216.33.127.82]:53173)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KB81F-0008A1-Oz
	for grub-devel@gnu.org; Tue, 24 Jun 2008 08:53:10 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080624125257.MZVE2641.mta31.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 08:52:57 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080624125257.VJBN3194.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 08:52:57 -0400
Message-ID: <4860EE1F.7000207@isaac.cedarswampstudios.org>
Date: Tue, 24 Jun 2008 08:52:47 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>
	<ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>
In-Reply-To: <ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>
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
X-List-Received-Date: Tue, 24 Jun 2008 12:53:12 -0000

Bean wrote:
> On Sat, Jun 21, 2008 at 1:04 AM, Bean <bean123ch@gmail.com> wrote:
>> Hi,
>>
>> This new patch add the following function to the original x86_64 EFI patch:
>>
>> 1, Fix menu drawing problem
>> It maps the unicode char to EFI char so that the rectangle box is
>> showed properly
>>
>> 2, Handle command line option for chainloader command
>>
>> 3, Add new command appleloader
>> The command is used to enable bios boot in apple's bootcamp, for example
>>
>> boot from legacy mbr:
>> appleloader HD
>> boot
>>
>> boot from legacy cd:
>> appleloader CD
>> boot
>>
>> boot from usb:
>> appleloader USB
>> boot
>>
>> The usb booting may not work in some machine.
> 
> Hi,
> 
> I also fix a few problem in the linux loader, now it can load both 686
> and x86_64 kernel from 64-bit EFI firmware.
> 
> Would someone test it in 32-bit EFI ?

with just that patch against CVS, for me

- linux then initrd doesn't run out of memory (that fix is still there). 
  On the other hand, 'linux' with wrong parameters so I repeated the 
command, did give me such an error.  In any case, trying again perfectly 
and booting, gave me the same (as my last test with your EFI patches) 
hanging on the GRUB terminal, not booting successfully.

- appleloader always tells me "Model : Core Duo/Solo" and nothing else 
(no matter whether I give it a parameter or not).  If I say "boot" 
nothing happens, it just stays in GRUB prompt and I can enter more 
commands.  (admittedly, I think I didn't *have* anything to boot in my 
CD drive, USB or MBR)

-Isaac


