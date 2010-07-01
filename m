Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUD6F-0005MW-Sy
	for mharc-grub-devel@gnu.org; Thu, 01 Jul 2010 02:18:15 -0400
Received: from [140.186.70.92] (port=55903 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OUD6B-0005Ky-W4
	for grub-devel@gnu.org; Thu, 01 Jul 2010 02:18:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <reynald.lercier@m4x.org>) id 1OUD6A-0006Op-Iw
	for grub-devel@gnu.org; Thu, 01 Jul 2010 02:18:11 -0400
Received: from mx1.polytechnique.org ([129.104.30.34]:56717)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <reynald.lercier@m4x.org>) id 1OUD6A-0006DJ-Ba
	for grub-devel@gnu.org; Thu, 01 Jul 2010 02:18:10 -0400
Received: from birdy.lacaltais.org (244.24.206-77.rev.gaoland.net
	[77.206.24.244])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by ssl.polytechnique.org (Postfix) with ESMTP id 027AF14119FB1
	for <grub-devel@gnu.org>; Thu,  1 Jul 2010 08:16:38 +0200 (CEST)
Received: by birdy.lacaltais.org (Postfix, from userid 1000)
	id 0870A1400A1; Thu,  1 Jul 2010 08:16:34 +0200 (CEST)
Received: from localhost (localhost [127.0.0.1])
	by birdy.lacaltais.org (Postfix) with ESMTP id E03471400A0
	for <grub-devel@gnu.org>; Thu,  1 Jul 2010 08:16:34 +0200 (CEST)
Date: Thu, 1 Jul 2010 08:16:34 +0200 (CEST)
From: Reynald Lercier <reynald.lercier@m4x.org>
X-X-Sender: reynald@birdy
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <ffe9d336f3776bde4f4cd8213afe4a74@mail.hyarros.com>
Message-ID: <alpine.DEB.2.00.1007010805550.3242@birdy>
References: <3939aba7614d81ab0dbb3b1cd5d35caa@mail.hyarros.com>
	<20100630094029.GN21862@riva.ucam.org>
	<ffe9d336f3776bde4f4cd8213afe4a74@mail.hyarros.com>
User-Agent: Alpine 2.00 (DEB 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-AV-Checked: ClamAV using ClamSMTP at svoboda.polytechnique.org (Thu Jul 1
	08:16:38 2010 +0200 (CEST))
X-Org-Mail: reynald.lercier.1989@polytechnique.org
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: UEFI Boot with Grub-Experimental
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 01 Jul 2010 06:18:13 -0000

Hi,

I encounter very similar problemes on a my macbook pro 15', a MBP 6,2.

(I need full EFI booting on this machine in order to use under linux the 
INTEL graphic card, instead of the NVIDIA GT330M one, and finally increase 
a lot the battery run time)


In my case efi_video_info returns

GOP info:
List of video modes:
0: 1680 x 1050, BGRA8, scan line 1680
Current mode: 0

Same question, what to do now with this ?

Thanks.

On Wed, 30 Jun 2010, stephen@hyarros.com wrote:

> Hi,
>
> Thanks for the response.
>
> After trying terminal_output, the computer screen would simply go black
> and the machine would hang (the numlock key would not respond) after the
> terminal_output gfx command was executed; this would happen regardless
> of whether or not set gfxmode was called before.
>
> I also have just tried the efi_video_info patch; the system reports:
>
> GOP info:
> List of video modes:
> 0: 1024 x 768, bitonly, scan line 1024
> Current mode: 0
>
> Do i need to pass this information on to the kernel somehow?
>
> Thanks.
>
> On Wed, 30 Jun 2010 10:40:31 +0100, Colin Watson <cjwatson@ubuntu.com>
> wrote:
>> On Wed, Jun 30, 2010 at 01:54:36AM -0700, stephen@hyarros.com wrote:
>>> After having no luck using the grub-efi-amd64 package in ubuntu, or the
>>> grub trunk, I've started trying to compile my own grub and getting it to
>>> boot on a new Intel motherboard which supports EFI.  I've not been able
>>> to get any output yet from the acutal linux kernel; usually the system
>>> will simply hang after the boot menu option is selected, or the 'boot'
>>> command is issued from the grub command line.
>>>
>>> Currently the farthest I've gotten is using the grub command line and
>>> typing in the following commands:
>>>
>>> insmod efi_gop # no impact on result
>>> insmod ext2
>>> insmod part_gpt
>>>
>>> set root=(hd0,gpt3)
>>> fakeroot # optional, no impact on result
>>
>> I guess that should be 'fakebios'.
>>
>>> error: no suitable mode found
>>
>> After 'insmod efi_gop', could you try 'insmod gfxterm' and then
>> 'terminal_output gfxterm', and see what happens?  Before the
>> terminal_output command, you can also use 'set gfxmode=MODE' (e.g. 'set
>> gfxmode=1024x768') to change its mode selection.  gfxterm can help
>> matters here, as that way you have a working video mode that the kernel
>> can be told to inherit, rather than having to probe its own.
>>
>> Unfortunately right now it's hard to get debugging information on EFI
>> video modes.  Since you're building your own GRUB anyway, though, you
>> could try this patch against trunk:
>>
>>   http://people.canonical.com/~cjwatson/tmp/grub-efivideoinfo.patch
>>
>> That will give you an 'efi_video_info' command, which should dump out
>> the available GOP modes, and might be useful to get a slightly better
>> idea of what's going on.
>>
>>> booting however
>>> _
>>>
>>> And then nothing else happens.
>>
>> It's possible that the kernel may have booted successfully, but that you
>> simply don't have a working console.  It would be useful to try pinging
>> the machine to test that.
>>
>>> I've also tried newreloc, but I don't think this has anything to do with
>>> relocations.
>>
>> Agreed.
>
>
>


