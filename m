Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fB73Y-0005h2-Ky
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2018 19:09:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51339)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ajeddelo@redhat.com>) id 1fB73W-0005go-7P
	for grub-devel@gnu.org; Tue, 24 Apr 2018 19:09:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ajeddelo@redhat.com>) id 1fB73S-0001PL-VC
	for grub-devel@gnu.org; Tue, 24 Apr 2018 19:09:02 -0400
Received: from mail-qt0-f195.google.com ([209.85.216.195]:37510)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ajeddelo@redhat.com>) id 1fB73S-0001OX-Qw
	for grub-devel@gnu.org; Tue, 24 Apr 2018 19:08:58 -0400
Received: by mail-qt0-f195.google.com with SMTP id w12-v6so24500739qti.4
	for <grub-devel@gnu.org>; Tue, 24 Apr 2018 16:08:58 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=AlBDpm/ZiSzPYfgDqlu1KDyQn5YT+2Hh0XjjcvU7Q9w=;
	b=RldcC6xcKRTF0kkCEmkMehGqks081effzpu2ila4bhkF4kbUpyKb059hd/46ztffDS
	yNGZNvbqZ9ch/xKo/4OLUAG1iUQ2mPU/+kTvjgUcOWImfo1SEXIlE72mGJsfN8DjJAKg
	ANdhT78ZQP2WCRtrKacv5dqE6IF9FqL9IakrsPSLsD2Wx/hW9FYnDIVKnH8U4sIRbtBL
	eETeoxV5Rp8KYfoIaGeD37Sz3eJaKTDcT2z4CRIQv9DQrruh/y/VfdRkAxYonQBojAgP
	j0uogDULQXp4AuNkdFdGXWZvzoa0cQx13MTBm2CXKF9Bk2HlA/0U1FVUxyxyQanFvMKX
	zGzw==
X-Gm-Message-State: ALQs6tA69raft5sBff4kK9DijHxIGaFRsSpGhl4J7qqrl17dVAiuPiGH
	VS8BExmiW0bUeJ+VrL1216QXRqm+cNxdlCwqonDbAAb1
X-Google-Smtp-Source: AB8JxZppdBcMOyTCIPT/RhIbyAp8+bTfbewPs3SbxErXcggW/HKZXWdrXHojnFrUryHm3OSSHMokLQ5Gu9E/FUqgFcg=
X-Received: by 2002:ac8:6753:: with SMTP id
	n19-v6mr25269499qtp.68.1524611337666; 
	Tue, 24 Apr 2018 16:08:57 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.12.173.185 with HTTP; Tue, 24 Apr 2018 16:08:57 -0700 (PDT)
In-Reply-To: <20180424125654.GD13459@router-fw-old.local.net-space.pl>
References: <CAK=WzwcneSkrgmOGG2LayQU2+B1dW+k=Gk_mdzXfgJKNuhOPRw@mail.gmail.com>
	<20180424125654.GD13459@router-fw-old.local.net-space.pl>
From: Andrew Jeddeloh <andrew.jeddeloh@redhat.com>
Date: Tue, 24 Apr 2018 16:08:57 -0700
Message-ID: <CAK=WzwfhaLEFnwGK6KnmJ9V7GXRG_6UbidFnTpetTFmkks88VQ@mail.gmail.com>
Subject: Re: What is this grub_disk_read doing in the i386 linux loader?
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Tue, 24 Apr 2018 23:09:03 -0000

Thanks for the reply.

I'm not sure I follow. Looking over the 32 bit boot spec, it looks
like the process is:

1) zero out linux_params
 - grub does this
2) copy the linux boot params (from 0x1f1) into linux params
 - grub does this by reading from 0x0 until the end of lh, then
copying lh+0x1f1 til the end of lh into linux_headers [4][5]
3) Do the read/write/modify operations that would happen for a 16 bit boot
4) calculate the end of the the setup header
 - grub does not do this and I think assumes its just the end of the
linux_params struct
5) fill out the rest of the setup header things from the zero page doc [6]
 - AFAICT this isn't meant to be read from the kernel image, but
instead filled out by bootloader or left as zero
   - It looks like the current code is trying to do this but is just
assuming the end is at the end of linux_params.
 - Looking over the items in the zero page doc, there doesn't seem to
be anything that the kernel could supply a useful "default" value.

As I understand it, the read is not harmful (as it just gets
overwritten by the bootloader later) but also not needed. Is this your
understanding?

I'll definitely submit a patch upstream once I figure out what should
be going on.

Thanks
 - Andrew

[4] http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/loader/i386/linux.c#n702
[5] http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/loader/i386/linux.c#n802
[6] https://www.kernel.org/doc/Documentation/x86/zero-page.txt

On Tue, Apr 24, 2018 at 5:56 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Thu, Apr 19, 2018 at 03:22:55PM -0700, Andrew Jeddeloh wrote:
>> While solving a bug in the coreos fork of grub I came across this disk
>> read in the i386 linux loader [1]. It looks like its reading whatever
>> is after the boot param header in the kernel file (defined by the
>> linux x86 boot protocol [2]) into the rest of the `linux_params`
>> struct. In practice this means overwriting part of the padding and the
>> e820 map. As far as I can tell, this is not necessary or a useful
>> thing to do. Am I missing something?
>>
>> The bug we were hitting on our fork was miscalculating
>> (char*)&linux_params + sizeoh(lh) as &linux_params + sizeof(lh), which
>> (in addition to corrupting memory) means the contents wasn't being
>> written to (char*)&linux_params + sizeof(lh). However the machines
>> seem to boot just fine when the memory corruption didn't cause
>> problems. If I nop out the call to read that chunk into
>> (char*)linux_params + sizeof(lh) it also seems to boot fine.
>>
>> Is this intended? If so what is it doing? It dates back to the
>> original i386 linux loader support [3], but I can't figure out why
>> this would be intended.
>
> This is intended. Look at [2], 32-bit BOOT PROTOCOL paragraph. However,
> at least since commit 2001169 math is wrong. I think that len should be
> calculated according to Linux boot protocol spec. The destination for
> read should be &linux_params.setup_sects.
>
> May I ask you to provide relevant patch for upstream?
>
> Daniel
>
> [1] http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/loader/i386/linux.c#n809
> [2] https://www.kernel.org/doc/Documentation/x86/boot.txt
> [3] http://git.savannah.gnu.org/cgit/grub.git/commit/grub-core/loader/i386/linux.c?id=8c411768822a75c8c15108872191a05e84befa6e

