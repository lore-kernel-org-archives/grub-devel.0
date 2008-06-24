Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KB8KQ-0000fE-Il
	for mharc-grub-devel@gnu.org; Tue, 24 Jun 2008 09:12:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KB8KP-0000eF-Gm
	for grub-devel@gnu.org; Tue, 24 Jun 2008 09:12:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KB8KO-0000cy-DU
	for grub-devel@gnu.org; Tue, 24 Jun 2008 09:12:56 -0400
Received: from [199.232.76.173] (port=45692 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KB8KO-0000cl-9U
	for grub-devel@gnu.org; Tue, 24 Jun 2008 09:12:56 -0400
Received: from ag-out-0708.google.com ([72.14.246.249]:54438)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KB8KM-00030P-QX
	for grub-devel@gnu.org; Tue, 24 Jun 2008 09:12:56 -0400
Received: by ag-out-0708.google.com with SMTP id 31so12691393agc.10
	for <grub-devel@gnu.org>; Tue, 24 Jun 2008 06:12:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=zH/K3oB544vUjbu/tdTOK8bYPuG2ngCfA5xMZ/rdfZg=;
	b=YD1t01zjC75fPFt9LFC7Cr0klO68ezdOHrwcTWWkgBaGrUwgSQukpnuFohXrSAnGVi
	+USjRXLrvTYsw0fi5w/K3TWDd/Z528T7dz5+o98q0May19IhPjC7e5Q7UPlKDAXg2VSU
	7035doMeKs9mRRJxLp031iMbViLYmZrYNQySc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=ozPrxVYwiP90s5JBrRu1JxlvyGI0He1vIxI9XtmksqGAzSJJlSVzLj4/QYlspnZCKY
	lqvJ4YEoX8l5iUu0X9XvLfmxzKFomPu2fdxXXaHXnFzFaQF+UdfRd3lXua1mAKqAUnTR
	8AGyxtMolhpl4i1R2EoyhsExwrDUZXTAnIOtY=
Received: by 10.110.68.10 with SMTP id q10mr7057308tia.37.1214313170718;
	Tue, 24 Jun 2008 06:12:50 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 24 Jun 2008 06:12:50 -0700 (PDT)
Message-ID: <ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>
Date: Tue, 24 Jun 2008 21:12:50 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <4860EE1F.7000207@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>
	<ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>
	<4860EE1F.7000207@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Tue, 24 Jun 2008 13:12:57 -0000

On Tue, Jun 24, 2008 at 8:52 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> On Sat, Jun 21, 2008 at 1:04 AM, Bean <bean123ch@gmail.com> wrote:
>>>
>>> Hi,
>>>
>>> This new patch add the following function to the original x86_64 EFI
>>> patch:
>>>
>>> 1, Fix menu drawing problem
>>> It maps the unicode char to EFI char so that the rectangle box is
>>> showed properly
>>>
>>> 2, Handle command line option for chainloader command
>>>
>>> 3, Add new command appleloader
>>> The command is used to enable bios boot in apple's bootcamp, for example
>>>
>>> boot from legacy mbr:
>>> appleloader HD
>>> boot
>>>
>>> boot from legacy cd:
>>> appleloader CD
>>> boot
>>>
>>> boot from usb:
>>> appleloader USB
>>> boot
>>>
>>> The usb booting may not work in some machine.
>>
>> Hi,
>>
>> I also fix a few problem in the linux loader, now it can load both 686
>> and x86_64 kernel from 64-bit EFI firmware.
>>
>> Would someone test it in 32-bit EFI ?
>
> with just that patch against CVS, for me
>
> - linux then initrd doesn't run out of memory (that fix is still there).  On
> the other hand, 'linux' with wrong parameters so I repeated the command, did
> give me such an error.  In any case, trying again perfectly and booting,
> gave me the same (as my last test with your EFI patches) hanging on the GRUB
> terminal, not booting successfully.
>

What's the kernel version ? Perhaps you need the latest 2.6.25 series.

Also, you can try adding video=efifb to the command line, does it show
kernel message ?

> - appleloader always tells me "Model : Core Duo/Solo" and nothing else (no
> matter whether I give it a parameter or not).  If I say "boot" nothing
> happens, it just stays in GRUB prompt and I can enter more commands.
>  (admittedly, I think I didn't *have* anything to boot in my CD drive, USB
> or MBR)

The model is quite old, it's possible that it uses xom. Is there a
/System/Library/CoreServices/xom.efi in the OSX partition ?

-- 
Bean


