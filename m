Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUlfv-0002mK-90
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 13:04:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUlfu-0002mE-2h
	for grub-devel@gnu.org; Sun, 17 Aug 2008 13:04:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUlft-0002ly-Mk
	for grub-devel@gnu.org; Sun, 17 Aug 2008 13:04:17 -0400
Received: from [199.232.76.173] (port=47539 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUlft-0002lt-GR
	for grub-devel@gnu.org; Sun, 17 Aug 2008 13:04:17 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:56625)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KUlfs-0008U4-QU
	for grub-devel@gnu.org; Sun, 17 Aug 2008 13:04:17 -0400
Received: by ti-out-0910.google.com with SMTP id u5so711892tia.10
	for <grub-devel@gnu.org>; Sun, 17 Aug 2008 10:04:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=adETM1Y6l43MEwkYh5S35wWyd4AAf+vNNj1CKqR8t3k=;
	b=OrEskrY8PhERjA0vEIrGJ6g5eGqxBIbREjKMzt9wqVkRboH0Zb11vt5ewwnRJ9v/Nb
	aVYWTuf1FnErbbzBo3PQXh9wEYkIutOXjowodwU0uFrOC3XO0ph4TUVrfJCVEhqNeXJA
	As8HC7nguQdTROyrlcQubtagBiL97hitUwuDw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=haY8UtTkHBckHyvJ8ocjZdSK2QHyYERYdIGJdCjSiZQgiQ8RzdFOJd9TIQwmEqj6ee
	WySMf2B6Oe2XaRVzxQhyOsALIsQ7petvGjdNyzyW63XTPN7HwCaCZ1SbaCJKppT8lHVR
	RulFOB0kXKMO3vaKaB6Xjpn0jHZjGSL/DSBsM=
Received: by 10.110.20.17 with SMTP id 17mr4672026tit.12.1218992654940;
	Sun, 17 Aug 2008 10:04:14 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 17 Aug 2008 10:04:14 -0700 (PDT)
Message-ID: <ca0f59980808171004j4fc9e8afq452cda4ddb270239@mail.gmail.com>
Date: Mon, 18 Aug 2008 01:04:14 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1218992324.4080.43.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1218654844.10474.13.camel@fz.local> <87r68syqeo.fsf@xs4all.nl>
	<20080814175415.GA5614@thorin> <1218899178.4036.3.camel@fz.local>
	<20080817150708.GC9153@thorin> <1218986647.4080.19.camel@fz.local>
	<20080817153419.GB9696@thorin> <1218988023.4080.31.camel@fz.local>
	<20080817163733.GB10862@thorin> <1218992324.4080.43.camel@fz.local>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] change grub_print_error to use stderr for the utils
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
X-List-Received-Date: Sun, 17 Aug 2008 17:04:18 -0000

On Mon, Aug 18, 2008 at 12:58 AM, Felix Zielcke <fzielcke@z-51.de> wrote:
> Am Sonntag, den 17.08.2008, 18:37 +0200 schrieb Robert Millan:
>>
>> If I understood correctly, nvidia's is a _software_ RAID solution which is
>> implemented in Linux, in BIOS and in Windows (via non-native drivers), and
>> is marketed as if it were hardware RAID.
>
> Bah normally I even say myself to this `fake hardware RAID'.
> But yes, this is neither a real hardware RAID controller nor like real
> software RAID like mdraid on Linux.
>
>> Anyway, this doesn't answer the question on where is this "out of disk"
>> error issued, and why.
>
> This is just from grub-probe -vv / where / is even on my IDE disk.
>
> /home/fz/grub/grub2-1.96+20080816/kern/disk.c:368: Reading `hd1,2'...
> /home/fz/grub/grub2-1.96+20080816/kern/disk.c:375: Read out of range:
> sector 0x100f9b45 (out of disk).
> /home/fz/grub/grub2-1.96+20080816/kern/disk.c:312: Closing `hd1,2'.
> /home/fz/grub/grub2-1.96+20080816/partmap/pc.c:143: partition 2: flag
> 0x0, type 0x0, start 0x0, len 0x0
> /home/fz/grub/grub2-1.96+20080816/partmap/pc.c:143: partition 3: flag
> 0x0, type 0x0, start 0x0, len 0x0
> /home/fz/grub/grub2-1.96+20080816/kern/disk.c:312: Closing `hd1'.
> error: out of disk
>
>> > Oh I should have said in my case.
>> > The BIOS presents GRUB only one (hd0) for the combined 2 disks.
>>
>> Ah, I see.  Sounds like a very nasty situation.  We'll probably need special
>> logic at install time to sort this out?  At least, just to skip raid.mod
>> inclussion and use UUIDs for the rest.
>
> Yes not very easy.
>
>> Anyway, how is this related to the "out of disk" error?
>
> The partiton table is for both disks.
> It says there are 160 GB, but grub-probe sees only 2 80 GB one.
>
>> > error: out of disk
>> > Installation finished. No error reported.
>>
>> This "No error reported" seems to assume non-critical errors aren't
>> possible.  How about we remove that part of the message?
>
> Yes, would be at least better and I don't have yet a different idea.

Hi,

Actually, "out of disk" error is normal. raid needs to scan all
devices, some of them is virtual, like (host), it will cause problem
when trying to read from them.

In my raid patch, I just ignore error code GRUB_ERR_OUT_OF_RANGE.

-- 
Bean


