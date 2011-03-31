Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5DQ0-0006cF-V2
	for mharc-grub-devel@gnu.org; Thu, 31 Mar 2011 04:39:53 -0400
Received: from [140.186.70.92] (port=56274 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5DPy-0006Wx-I0
	for grub-devel@gnu.org; Thu, 31 Mar 2011 04:39:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1Q5DPw-0001rH-0G
	for grub-devel@gnu.org; Thu, 31 Mar 2011 04:39:48 -0400
Received: from babylon.hostgo.com ([65.19.169.34]:43077)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1Q5DPv-0001qB-PG; Thu, 31 Mar 2011 04:39:47 -0400
Received: from c-66-30-116-195.hsd1.ma.comcast.net ([66.30.116.195]
	helo=[10.0.1.11])
	by babylon.hostgo.com with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1Q5DPm-0004ma-Ix; Thu, 31 Mar 2011 04:39:38 -0400
Message-ID: <4D943DC9.4010506@isaac.cedarswampstudios.org>
Date: Thu, 31 Mar 2011 04:39:37 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.15) Gecko/20110304 Lanikai/3.1.9
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <F1.A0.29678.EB5D39D4@cdptpa-omtalb.mail.rr.com>
In-Reply-To: <F1.A0.29678.EB5D39D4@cdptpa-omtalb.mail.rr.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - babylon.hostgo.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - isaac.cedarswampstudios.org
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4-2.6
X-Received-From: 65.19.169.34
Cc: Leslie Rhorer <lrhorer@satx.rr.com>, help-grub@gnu.org,
	'Colin Watson' <cjwatson@ubuntu.com>
Subject: Re: Full documentation for GRUB2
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
X-List-Received-Date: Thu, 31 Mar 2011 08:39:52 -0000

On 03/30/11 21:15, Leslie Rhorer wrote:
>...
> 	If you ask me, that seems pretty dismissive of the idea the admin
> should manually edit grub.cfg.  The fact the file is blindly and willfully
> overwritten by configuration and upgrade utilities would seem to re-enforce
> the notion it is not a terribly good idea.

FWIW, I keep my GRUB installation including grub.cfg on a separate 
partition that is not listed in /etc/fstab for this very reason; I know 
no distro I run will try to overwrite that!  It's annoyingly harder to 
protect the MBR similarly; luckily distro installers tend to provide an 
opt-out from installing their own bootloader, that I haven't *yet* 
forgotten to select during the ten or so Linux installations I've done 
on my laptop...

> 	[...]Maybe
> this is utterly obtuse, but what, exactly constitutes the "full name"?  For
> example, in the line:
>
> menuentry 'Debian GNU/Linux, with Linux 2.6.32-5-amd64 (recovery mode)'
> --class debian --class gnu-linux --class gnu --class os {
>
> 	is the "full name" everything between the quote marks?  Inclusive or
> exclusive of the quote marks?  Heck, although I would not expect it to be
> the case, I suppose it might even be the entire line up to the brace.

I'd guess* it's like shell, where the "full name" is everything between 
the quote marks (exclusive of the quote marks), but you'll most likely 
use the quote marks anywhere else you write it too, as they make it a 
single shell-word (and disable some meta-characters) much more 
conveniently than a ton of backslashes would.  But:

*the manual seems to back me up, at least by skimming it and seeing that 
the special-character/quoting syntax is trying to resemble shell; 
http://www.gnu.org/software/grub/manual/grub.html#Shell_002dlike-scripting

> Given
> the consequences of screwing up the boot loader (all the systems I have
> running GRUB2 are headless), I'm not very inclined to experiment much.

That's fair!!

Maybe there's some way to test your experiments?
If QEMU/KVM had a way to make a disk read-only within the simulation*, 
then I'd try KVM with the whole disk but readonly.  Run, play with 
bootloader, abort KVM once it's booting a kernel (which will probably 
get confused soon anyway once it realizes it's unable to write to its 
root filesystem).  Can test config-syntax that way; cannot test hardware 
compatibility (BIOS, ATA etc.) because QEMU has its own emulation for 
BIOS and hardware interfaces.

(*which I have a feeling it doesn't - after Googling, this bug came up - 
the bug itself isn't directly relevant and might related to RedHat 
enhancements to something, but it refers to upstream QEMU's lack of 
readonly-ify-ing a disk https://bugzilla.redhat.com/show_bug.cgi?id=510612 )

-Isaac

