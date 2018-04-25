Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fBQLx-00084l-Et
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2018 15:45:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42290)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ajeddelo@redhat.com>) id 1fBQLv-00084e-DM
	for grub-devel@gnu.org; Wed, 25 Apr 2018 15:45:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ajeddelo@redhat.com>) id 1fBQLs-0001Oy-Az
	for grub-devel@gnu.org; Wed, 25 Apr 2018 15:45:19 -0400
Received: from mail-qt0-f195.google.com ([209.85.216.195]:42999)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ajeddelo@redhat.com>) id 1fBQLs-0001Od-5o
	for grub-devel@gnu.org; Wed, 25 Apr 2018 15:45:16 -0400
Received: by mail-qt0-f195.google.com with SMTP id c2-v6so10740562qtn.9
	for <grub-devel@gnu.org>; Wed, 25 Apr 2018 12:45:16 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=7E8EsUl78/7bddAQqiLumiBXY+O5yAVOIyDb2Uf3+sM=;
	b=FWvhNh9HRMjEnj6aoUmqUz0BvGuGTh7KMM3AqneuI7sPfBVFkBPdb9L08W2cYSi7bZ
	K8QVxJFoA82JPyfEGFo71zza1dYMfOH3oKUYk7wwiq3L1XyGXdU00LYzVCXfw6TkZwWk
	nFnb7tYZrWu/IY1QwWo+frCPjlrfeyszSY/LS+V3OxaulcWcjpG78YQTJCPtKuCqNgpl
	Jaj/1RUsneD23bJl9HmfuI3QbLF9pO4m/1wO4sYXt9wb0tiblZLvrgqxxTjs8RpOu0EW
	xd5NvLEerAD6TR9+t3bTjhIetMg88qGf+GmMq/Eo7BvZyVUpPYA01GmeBjPp+r+8iOoN
	Fzig==
X-Gm-Message-State: ALQs6tA4nP8+4WyrjG2JHobz5yOtkwUypWNqJNoZKeEl733GyB/hPBBd
	XSNLSyZgl563v+xcu0mSy/5VW0DhHeo2ls1tvVFsqA==
X-Google-Smtp-Source: AB8JxZooxs36Sb2Fy0je0TL0mjvjdxyxsLeWX4yhjePy9wXZcRIam4/Jd72omHvWnGnWlhL3dQxpKkR20dYMpQpdqcY=
X-Received: by 2002:ac8:6753:: with SMTP id
	n19-v6mr28737639qtp.68.1524685515445; 
	Wed, 25 Apr 2018 12:45:15 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.12.173.185 with HTTP; Wed, 25 Apr 2018 12:45:15 -0700 (PDT)
In-Reply-To: <20180425085950.GA23202@router-fw-old.local.net-space.pl>
References: <CAK=WzwcneSkrgmOGG2LayQU2+B1dW+k=Gk_mdzXfgJKNuhOPRw@mail.gmail.com>
	<20180424125654.GD13459@router-fw-old.local.net-space.pl>
	<CAK=WzwfhaLEFnwGK6KnmJ9V7GXRG_6UbidFnTpetTFmkks88VQ@mail.gmail.com>
	<20180425085950.GA23202@router-fw-old.local.net-space.pl>
From: Andrew Jeddeloh <andrew.jeddeloh@redhat.com>
Date: Wed, 25 Apr 2018 12:45:15 -0700
Message-ID: <CAK=Wzwf5+tSKC9O92E4jndNb4PM5csuGEaRdyMy2N17RW-pYBA@mail.gmail.com>
Subject: Re: What is this grub_disk_read doing in the i386 linux loader?
To: Daniel Kiper <dkiper@net-space.pl>
Cc: mchang@suse.com, grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.195
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Apr 2018 19:45:20 -0000

> As Michael said, "0x0202 + byte value at offset 0x0201" is your friend.

I think Michael's message got lost; I think he replied to just you? I
didn't receive it and I don't see it in the archives.

> AIUI it is. Please look above.

I don't know what you're refering to here by "above".

> This is wrong due to grub_e820_mmap.

My understanding is wrong or grub's behavior is wrong? Can you elaborate please?

> This read is needed

I don't understand why. Again, looking at the zero page documentation,
there's nothing after the 16 bit boot params that the linux image
could know ahead of time. Is your concern that future fields could be
added that do need to be read?

Regardless, we can't calculate then length then blindly use it reading
into a struct. If the length grows larger than the size of the struct
we'll start corrupting memory when doing the read. Assuming the read
is needed, we'll need to malloc the amount that still needs to be read
then probably copy that into a struct to modify (and ignore the bits
we don't understand in the case of a new Linux release adding fields
grub doesn't have yet).

Sorry for all the questions, I want to ensure that I understand what's
supposed to be happening first.

Thanks,
 - Andrew

On Wed, Apr 25, 2018 at 1:59 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Tue, Apr 24, 2018 at 04:08:57PM -0700, Andrew Jeddeloh wrote:
>> Thanks for the reply.
>>
>> I'm not sure I follow. Looking over the 32 bit boot spec, it looks
>> like the process is:
>>
>> 1) zero out linux_params
>>  - grub does this
>> 2) copy the linux boot params (from 0x1f1) into linux params
>>  - grub does this by reading from 0x0 until the end of lh, then
>> copying lh+0x1f1 til the end of lh into linux_headers [4][5]
>> 3) Do the read/write/modify operations that would happen for a 16 bit boot
>> 4) calculate the end of the the setup header
>>  - grub does not do this and I think assumes its just the end of the
>> linux_params struct
>
> As Michael said, "0x0202 + byte value at offset 0x0201" is your friend.
>
>> 5) fill out the rest of the setup header things from the zero page doc [6]
>>  - AFAICT this isn't meant to be read from the kernel image, but
>> instead filled out by bootloader or left as zero
>
> AIUI it is. Please look above.
>
>>    - It looks like the current code is trying to do this but is just
>> assuming the end is at the end of linux_params.
>
> This is wrong due to grub_e820_mmap.
>
>>  - Looking over the items in the zero page doc, there doesn't seem to
>> be anything that the kernel could supply a useful "default" value.
>
> GRUB have to load the rest of Linux header into linux_params.
> Current math is wrong and have to be fixed. Please look above
> and think about newer versions of Linux headers which GRUB is
> not aware of.
>
>> As I understand it, the read is not harmful (as it just gets
>> overwritten by the bootloader later) but also not needed. Is this your
>> understanding?
>
> This read is needed, however, math has to be fixed. Additionally,
> I think that you can take a look at SYSLINUX and do something
> similar in GRUB.
>
>> I'll definitely submit a patch upstream once I figure out what should
>> be going on.
>
> Great! Thanks!
>
> Daniel

