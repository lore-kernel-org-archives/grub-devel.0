Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OU0o3-0002pZ-Q3
	for mharc-grub-devel@gnu.org; Wed, 30 Jun 2010 13:10:39 -0400
Received: from [140.186.70.92] (port=46623 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OU0o0-0002nM-Mu
	for grub-devel@gnu.org; Wed, 30 Jun 2010 13:10:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <stephen@hyarros.com>) id 1OU0nz-0007IQ-7b
	for grub-devel@gnu.org; Wed, 30 Jun 2010 13:10:36 -0400
Received: from caiajhbdcbbj.dreamhost.com ([208.97.132.119]:38333
	helo=homiemail-a16.g.dreamhost.com)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <stephen@hyarros.com>) id 1OU0ny-0007IC-V2
	for grub-devel@gnu.org; Wed, 30 Jun 2010 13:10:35 -0400
Received: from homiemail-a16.g.dreamhost.com (localhost [127.0.0.1])
	by homiemail-a16.g.dreamhost.com (Postfix) with ESMTP id 9A9C6EE0C7
	for <grub-devel@gnu.org>; Wed, 30 Jun 2010 10:10:29 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=hyarros.com; h=mime-version
	:content-type:content-transfer-encoding:date:from:to:subject
	:in-reply-to:references:message-id; q=dns; s=hyarros.com; b=oozk
	DXRtw5KTJcYdMBm3PeB7jJ6XKEI4Jez8Z0JAQ0WgG/IiJONFUe++IPNC3F5eVzIY
	X0pyoi3BOTcyy3WJrR8c6RioLu5wlvUScCI4eFBb3UDYJ7WTnbv5FhYiYwUeaFdk
	LHfdmlV3Fm11iIobSGM34Y6+jAQhvO4h3jZNa1k=
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=hyarros.com; h=
	mime-version:content-type:content-transfer-encoding:date:from:to
	:subject:in-reply-to:references:message-id; s=hyarros.com; bh=GU
	UqiW4dOY+ifGzmeRypcB4/iZQ=; b=bisxtdZXn8KjhkXdpKUMXb6ZAgV0PZNlBA
	qa8fxZ02cUz5TwwBlWJv0SgqJOUsVVq6ubOLhUgpvo62z6YuEtrOfHVwK1UqpHpQ
	A2jsyv2IW32FYWO0uS/d26RnaDV13KQbkd2P55ir0ijMXR1r6kPHf1R5xqs62BNw
	S+ljCCvXM=
Received: from hyarros.com (praia.dreamhost.com [69.163.187.77])
	(Authenticated sender: stephen@hyarros.com)
	by homiemail-a16.g.dreamhost.com (Postfix) with ESMTPA id D9222EE0C2
	for <grub-devel@gnu.org>; Wed, 30 Jun 2010 10:10:28 -0700 (PDT)
MIME-Version: 1.0
Content-Type: text/plain;
 charset=UTF-8
Content-Transfer-Encoding: 7bit
Date: Wed, 30 Jun 2010 10:10:28 -0700
From: <stephen@hyarros.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100630094029.GN21862@riva.ucam.org>
References: <3939aba7614d81ab0dbb3b1cd5d35caa@mail.hyarros.com>
	<20100630094029.GN21862@riva.ucam.org>
Message-ID: <ffe9d336f3776bde4f4cd8213afe4a74@mail.hyarros.com>
X-Sender: stephen@hyarros.com
User-Agent: RoundCube Webmail/0.3-beta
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
X-List-Received-Date: Wed, 30 Jun 2010 17:10:38 -0000

Hi,

Thanks for the response.

After trying terminal_output, the computer screen would simply go black
and the machine would hang (the numlock key would not respond) after the
terminal_output gfx command was executed; this would happen regardless
of whether or not set gfxmode was called before.  

I also have just tried the efi_video_info patch; the system reports:

GOP info:
List of video modes:
0: 1024 x 768, bitonly, scan line 1024
Current mode: 0

Do i need to pass this information on to the kernel somehow?

Thanks.

On Wed, 30 Jun 2010 10:40:31 +0100, Colin Watson <cjwatson@ubuntu.com>
wrote:
> On Wed, Jun 30, 2010 at 01:54:36AM -0700, stephen@hyarros.com wrote:
>> After having no luck using the grub-efi-amd64 package in ubuntu, or the
>> grub trunk, I've started trying to compile my own grub and getting it to
>> boot on a new Intel motherboard which supports EFI.  I've not been able
>> to get any output yet from the acutal linux kernel; usually the system
>> will simply hang after the boot menu option is selected, or the 'boot'
>> command is issued from the grub command line.
>>
>> Currently the farthest I've gotten is using the grub command line and
>> typing in the following commands:
>>
>> insmod efi_gop # no impact on result
>> insmod ext2
>> insmod part_gpt
>>
>> set root=(hd0,gpt3)
>> fakeroot # optional, no impact on result
> 
> I guess that should be 'fakebios'.
> 
>> error: no suitable mode found
> 
> After 'insmod efi_gop', could you try 'insmod gfxterm' and then
> 'terminal_output gfxterm', and see what happens?  Before the
> terminal_output command, you can also use 'set gfxmode=MODE' (e.g. 'set
> gfxmode=1024x768') to change its mode selection.  gfxterm can help
> matters here, as that way you have a working video mode that the kernel
> can be told to inherit, rather than having to probe its own.
> 
> Unfortunately right now it's hard to get debugging information on EFI
> video modes.  Since you're building your own GRUB anyway, though, you
> could try this patch against trunk:
> 
>   http://people.canonical.com/~cjwatson/tmp/grub-efivideoinfo.patch
> 
> That will give you an 'efi_video_info' command, which should dump out
> the available GOP modes, and might be useful to get a slightly better
> idea of what's going on.
> 
>> booting however
>> _
>>
>> And then nothing else happens.
> 
> It's possible that the kernel may have booted successfully, but that you
> simply don't have a working console.  It would be useful to try pinging
> the machine to test that.
> 
>> I've also tried newreloc, but I don't think this has anything to do with
>> relocations.
> 
> Agreed.


