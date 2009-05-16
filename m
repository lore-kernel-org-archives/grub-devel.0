Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M5Tbs-0005ww-Ty
	for mharc-grub-devel@gnu.org; Sat, 16 May 2009 19:48:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M5Tbr-0005wr-7H
	for grub-devel@gnu.org; Sat, 16 May 2009 19:48:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M5Tbm-0005wS-OT
	for grub-devel@gnu.org; Sat, 16 May 2009 19:48:06 -0400
Received: from [199.232.76.173] (port=37790 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M5Tbm-0005wP-IN
	for grub-devel@gnu.org; Sat, 16 May 2009 19:48:02 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:36034)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M5Tbm-0008Po-2R
	for grub-devel@gnu.org; Sat, 16 May 2009 19:48:02 -0400
Received: by ewy6 with SMTP id 6so3385400ewy.42
	for <grub-devel@gnu.org>; Sat, 16 May 2009 16:48:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1IVDjBn8wmQOL8WcSDWK/BvEUZRCJRmdaLNfYrydIe0=;
	b=D3D5Ga1n0cau5pGbmzyT1mHv1kHCuN/8Vm+4R3cMECirThN7Jjs+JxFqBGHcijoPCV
	rbxWzIzp/DZ/3A0aS+ydz6gKmY/55aSwThjz/XXfDidGs0Y07ejkTuSa3Ht5cC4p7xOw
	DJiZZy8Bj0GLhLMO1rYmGQoh7m4Xye7kjmReQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Bguc7OGVAtnJJD3havAuKsY9ZXJ016V+jcTWDJc7Y971hWm7Zdsgr7kMS68iQzEWPi
	C7OQzzcP5Zz68mZ8qbE5C9PTPr/UQtadCZwzQ34O2e2/cpsTUJvws0pfN2krwCg3BJtJ
	wH03B1mQcZZTKKaBmQT6m4SKy1JiRLIMBJYn0=
MIME-Version: 1.0
Received: by 10.210.43.11 with SMTP id q11mr5346104ebq.37.1242517681289; Sat, 
	16 May 2009 16:48:01 -0700 (PDT)
In-Reply-To: <acc911d90905121357i570f78d3kd5ecb7b5f1514bbf@mail.gmail.com>
References: <d7ead6de0905100946q561ce8bcgab880b6efcd22d0a@mail.gmail.com>
	<d7ead6de0905110930o26f8aa8cu489e5f4f0923e32c@mail.gmail.com>
	<d7ead6de0905110945rf897e8exa7869954ab28dec6@mail.gmail.com>
	<acc911d90905111104m3d976968h16d8e71d30e2e472@mail.gmail.com>
	<d7ead6de0905111854u1583f0daua7ced6083094261f@mail.gmail.com>
	<48f46e890905112023l7411a75s8d3a411d368d430e@mail.gmail.com>
	<48f46e890905112218yf926cbexa2b4b89ef9d44fc1@mail.gmail.com>
	<acc911d90905120448x1ff67deft94e0c0101c77c27a@mail.gmail.com>
	<ca0f59980905120727m3d03690ci635aa11cbb9a7c6@mail.gmail.com>
	<acc911d90905121357i570f78d3kd5ecb7b5f1514bbf@mail.gmail.com>
Date: Sun, 17 May 2009 01:48:01 +0200
Message-ID: <d7ead6de0905161648y50e0dc61uaaedfbc2902e9a7d@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Make grub2 compile with Apple's gcc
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
X-List-Received-Date: Sat, 16 May 2009 23:48:07 -0000

On Tue, May 12, 2009 at 10:57 PM, step21 <flo@terrorpop.de> wrote:
> I didn't include sh.mod speifically in my past builds, but even with
> it specifically added somehow I only get rescue mode. My other
> grub.efi is in the same directory and still works perfectly. command
> used if you want to check it: "./grub-mkimage -d . -o grapple.efi
> configfile kernel normal xnu linux ntfs hfs hfsplus ext2 terminfo
> minicmd sleep search reboot pc pci gpt gptsync ls lspci loadenv
> hexdump fixvideo fat apple crc echo sh"
>
I recommend:
acorn acpi affs afs amiga apple appleldr bitmap blocklist boot bufio
cat chain cmp configfile cpio crc date datehook datetime dm_nv echo
elf ext2 extcmd fat fixvideo font fs_uuid fshelp gfxterm gpt gptsync
gzio halt handler hello help hexdump hfs hfsplus iso9660 jfs jpeg
linux loadbios loadenv loopback ls lspci lvm mdraid memrw minicmd
minix mmap normal ntfs ntfscomp parttool pc pci pcpart png raid
raid5rec raid6rec read reboot reiserfs scsi search setjmp sfs sh sleep
sun tar terminfo test tga udf ufs video videotest xfs xnu
(all except lua and kernel)
>
> On Tue, May 12, 2009 at 4:27 PM, Bean <bean123ch@gmail.com> wrote:
>> Hi,
>>
>> Have you tried sh.mod and normal.mod ?
>>
>> On Tue, May 12, 2009 at 7:48 PM, step21 <flo@terrorpop.de> wrote:
>>> it gets started now, but then goes to rescue mode. Possibly I just
>>> forgot to pass some module to grub-mkimage, but don't know which,
>>> cause in addition to configfile I also tried with almost all modules,
>>> but still only rescue mode. any ideas?
>>>
>>> On Tue, May 12, 2009 at 7:18 AM, Peter Cros <pxwpxw8@gmail.com> wrote:
>>>> Also good for cross compile=A0 --target=3Di386, running grub32.efi on
>>>> MacBook2,1.
>>>>
>>>> On Tue, May 12, 2009 at 1:23 PM, Peter Cros <pxwpxw8@gmail.com> wrote:
>>>>>
>>>>> All good now, with the addition of grub-mkimage.c prefix workaround a=
nd
>>>>> apple2.diff. (grub2 rev2202)
>>>>> (x86_64 grub.efi booting ubuntu904 2.6.28-amd64 on MBP4,1).
>>>>>
>>>>>
>>>> --
>>>> Cros (pxw)
>>>>
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>>
>> --
>> Bean
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


