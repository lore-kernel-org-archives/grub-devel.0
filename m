Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0TNw-0000ke-9k
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 00:33:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0TNt-0000kZ-TP
	for grub-devel@gnu.org; Sun, 03 May 2009 00:33:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0TNo-0000kJ-71
	for grub-devel@gnu.org; Sun, 03 May 2009 00:33:00 -0400
Received: from [199.232.76.173] (port=35909 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0TNn-0000kG-My
	for grub-devel@gnu.org; Sun, 03 May 2009 00:32:55 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:14200)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M0TNn-0007y2-25
	for grub-devel@gnu.org; Sun, 03 May 2009 00:32:55 -0400
Received: by ti-out-0910.google.com with SMTP id b6so337508tic.10
	for <grub-devel@gnu.org>; Sat, 02 May 2009 21:32:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=33bHVF3bL10HafQVcsWCD+AUHOS3pYfkgK9xMS9sOjo=;
	b=oMNWBrVJ2+JXNWvHLe5vi4zRBxuYvCj7lndPWZnfeLtX+Xr7gV92dnGVQpL65l7KEK
	3z8Ykq+CD80ZMe43ZFgwydT+5funkq8Ikm0/BES3eyYbtiAOyUNvsc68YPru8ECVA/+S
	Tgdv4cq0hAZMNe8gR1UBd6cD19HWT04fPBfOA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=pW0Gh+jpKnvq5iwWH5b9HjYPsn2z+sNB0OKYmLPtB7UfrEA3rzmGHp/UXeHcBm5ltW
	6TBff0oTidF/gnWi+mfNTgAJPO1KEHtys7PtGIMhFywPjrorNBKBQqRzJcVbYyipPS6H
	2g9+D2Y5e6iIjnszp12aZS2VkzOlvRnf0zzq4=
MIME-Version: 1.0
Received: by 10.110.16.15 with SMTP id 15mr329378tip.53.1241325172820; Sat, 02 
	May 2009 21:32:52 -0700 (PDT)
In-Reply-To: <d7ead6de0905021620y5122fc2cr98f984988afe3999@mail.gmail.com>
References: <49E51246.8070606@gmail.com>
	<d7ead6de0904271242w7376eb2brb3f74e0b3fe5298c@mail.gmail.com>
	<d7ead6de0905021620y5122fc2cr98f984988afe3999@mail.gmail.com>
Date: Sun, 3 May 2009 12:32:52 +0800
Message-ID: <ca0f59980905022132ya42d809m53fbc2dd0c84b2e9@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] xnu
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
X-List-Received-Date: Sun, 03 May 2009 04:33:02 -0000

Hi,

xnu usage is quite complicated, perhaps you could write a wiki page on it.

On Sun, May 3, 2009 at 7:20 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> commited
>
> On Mon, Apr 27, 2009 at 9:42 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>>
>> Update. No need to initialize efiemu manually anymore
>>
>> On Wed, Apr 15, 2009 at 12:46 AM, phcoder <phcoder@gmail.com> wrote:
>>>
>>> Hello. Here is my xnu patch. Tested on i386-pc, i386-efi and x86_64-efi=
.
>>> On non-efi it needs efiemu otherwise you need only include/grub/autoefi=
.h
>>> file from efiemu patch. To resume xnu from hibernation do:
>>> xnu_resume <hibernation file>
>>> Note: you don't need efiemu in this case
>>> How to boot xnu:
>>> <efiemu if not on efi platform>
>>> [on pc only:] vbe_mode=3D0xYYY # desired vga mode
>>> fsb=3D133.3 # your fsb frequency
>>> xnu_kernel <kernel> <command line>
>>> <insert modules>
>>> boot
>>> Modules can be inserted one of the following ways:
>>> 1) xnu_mkext <mkext file>
>>> 2) xnu_kext extension.kext
>>> 3) xnu_kext extension.kext/Info.plist extension.kext/extension
>>> 4) xnu_kextdir <directory containing extensions>
>>> It's also possible to execute these commands multiple times
>>> The most typical case is
>>> xnu_kernel /mach_kernel rd=3Ddisk0sX
>>> xnu_mkext /System/Library/Extensions.mkext
>>>
>>>
>>> If you need to add values to device tree the command
>>> xnu_devtree <devtree file>
>>> This file uses the following format:
>>> =A0 valuename:valuedata;
>>> =A0 keyname{
>>> =A0 =A0 contents
>>> =A0 }
>>> =A0 keyname, valuename and valuedata are in hex.
>>>
>>> If you need to adda ramdisk execute
>>> xnu_ramdisk <ramdisk file>
>>> ramdisk will be exposed as /dev/md0 which may be used as boot device wi=
th
>>> rd=3Dmd0.
>>>
>>> The areas which need more work (every help is welcome):
>>> 1) testing on different platforms
>>> 2) Detect "device-properties" value in device tree. There are several
>>> trivial values in device tree present in boot.efi but not in grub2. The=
se
>>> ones are easy to add and AFAIK don't change anything. But the value
>>> "device-properties" is difficult. I already know it's format but not wh=
ere
>>> the values come from. It contains info about gfx and sound card which m=
ay
>>> not work if this value is missing. The current workaround is xnu_devtre=
e
>>> command with a dump of device-properties
>>> 3) autodetect fsb frequency
>>> 4) Support video splash
>>> 5) Define and use an unified interface to retrieve video information
>>> uniformly across platforms
>>> 6) Boot by UUID. I know how to do it but need md5 for it which is a par=
t
>>> of pending luks patch
>>> 7) Scripts for automatic creating of grub.cfg entries
>>> 8) Support for prelinked kernel. It's compressed and I have yet looked
>>> how to decompress it (seems it's compressed with something called lzss)
>>> 9) Use claimmap once available (see my multiboot on efi patch)
>>> 10) Better collaboration with memory management once advanced mm's
>>> available
>>> 11) Resume from encrypted hibernation
>>>
>>> --
>>>
>>> Regards
>>> Vladimir 'phcoder' Serbinenko
>>
>>
>>
>> --
>> Regards
>> Vladimir 'phcoder' Serbinenko
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Bean


