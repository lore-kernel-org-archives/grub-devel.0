Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g5fGz-0005Wg-7A
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2018 19:00:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44896)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1g5fGw-0005WT-Bt
	for grub-devel@gnu.org; Thu, 27 Sep 2018 19:00:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1g5fGs-0002xt-Vj
	for grub-devel@gnu.org; Thu, 27 Sep 2018 19:00:38 -0400
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134]:42425)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1g5fGs-0002wy-7r
	for grub-devel@gnu.org; Thu, 27 Sep 2018 19:00:34 -0400
Received: by mail-lf1-x134.google.com with SMTP id d7-v6so3491866lfj.9
	for <grub-devel@gnu.org>; Thu, 27 Sep 2018 16:00:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=pS576+Nz9zLkfmIRrUi+V0LDBGVQmiaJRf65GjSm6bU=;
	b=awS8ARq74XdH6C4qEqOZ3GX7VCzGDhFzQR+K1uapF5MSvrLyK4lYlHeWlOzkfE3nSI
	GdMlZHUfnhL75dRPiBfpu9JmYT4LMkHz70+jCYqf2Kyxup2wgg/siYg7DfA05aReH91n
	W8f9AoAJFYLOtZzAsS4ISf1t+TGGfG1h/XRoEcCG2SrKsCXqhedoqEt/D/AD8o1+9jof
	6U7tEt4CVnWP79Tqp/hJ/C8wimKe/Lg33NO0gdtmNTwqUwKCEbC4JHl+J7kpZGrQUTum
	NRxSR5ZHSt3oTCTtxRLLUcv/HPprJPhgQxByw2ErewGgiuNzIoMQ+4fmHFXglY6nHme/
	fz7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=pS576+Nz9zLkfmIRrUi+V0LDBGVQmiaJRf65GjSm6bU=;
	b=e8RoFO/e8jajNofF/rrP49vbQxFYxlAXsFeG1s1WphlC71l9VyG4OWd4MDbIxRh02e
	zHUQ0CDD7VLxkIrduNJ0p23ogJvjjatZ223MQmu2ooj9rxKwg5tU5uDE7ffObS0AEUar
	UpvHxdU0LcSV8lCsDJ+VGYXCWCxiKNOKYLBA8OJyaZgnIXYotVw4kk2d1865ef8xMLlg
	l6pp2C2iSWpl3+YvJzSYlCfz5kynrJ148gWW8JDNPB2Qvx4Drs7SpH9AXkTuoz+NS87g
	pVBOREiOc7izyPSUlIbEmy0w8FPRtXX4xPNv7JOhs8x+Zfjp0U+RaOjQnw+6+r2IAPmp
	Bpsg==
X-Gm-Message-State: ABuFfoi+eYuKdJaaTsaw6QUR6Luqvh/trrtFSRuSDVK1ucfTSGJZ11dA
	n12fPYXhxXH1Lf3jT6KpTEH/cYxBZivmDiwDkE7u4fEk
X-Google-Smtp-Source: ACcGV61fz3XvziZniaOe8lLE8XF/KpKQgJXfDtk0/JNvfjdFK6K20y7JnGh0Z8IPifxJvdlGkalZk1wLiU3jaXmoB6s=
X-Received: by 2002:a19:9b12:: with SMTP id
	d18-v6mr9222348lfe.132.1538089232322; 
	Thu, 27 Sep 2018 16:00:32 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 2002:ab3:190b:0:0:0:0:0 with HTTP; Thu, 27 Sep 2018 16:00:31
	-0700 (PDT)
X-Originating-IP: [69.7.113.20]
In-Reply-To: <20180927163821.GF22053@router-fw-old.i.net-space.pl>
References: <CAJCQCtQwQUuL1McMoLG-SYfuB6ckD5Xxs7ZzcKVXGrV7RWU6jw@mail.gmail.com>
	<CAJCQCtQABdpB17_MG9j5B_e_T7v986aRvvfH0d0KK5JU2nNx4w@mail.gmail.com>
	<20180921183503.GE29978@router-fw-old.i.net-space.pl>
	<CAJCQCtT9QwFVDudg6N-qcJ9j4GBX62_R8FYm8bcRSBd=r71E3A@mail.gmail.com>
	<20180927163821.GF22053@router-fw-old.i.net-space.pl>
From: Chris Murphy <lists@colorremedies.com>
Date: Thu, 27 Sep 2018 17:00:31 -0600
X-Google-Sender-Auth: bWNLVPHDezDzD6p1ruy1Ks3W9i8
Message-ID: <CAJCQCtQdYp7j1-=KuNr0CeKFbxzSM9iukgSChxNLpmYj5HJvTg@mail.gmail.com>
Subject: Re: grubenv on md, Btrfs, LUKS, etc
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Chris Murphy <lists@colorremedies.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::134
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
X-List-Received-Date: Thu, 27 Sep 2018 23:00:39 -0000

On Thu, Sep 27, 2018 at 10:38 AM, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Wed, Sep 26, 2018 at 04:45:51PM -0600, Chris Murphy wrote:
>> On Fri, Sep 21, 2018 at 12:35 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
>> > On Tue, Sep 18, 2018 at 01:40:06PM -0600, Chris Murphy wrote:
>> >> On Mon, Sep 17, 2018 at 10:59 PM, Chris Murphy <lists@colorremedies.com> wrote:
>> >> > Hi,
>> >> >
>> >> > GRUB code can certainly read files that are on Btrfs, md devices,
>> >> > LUKS, LVM, and so on. But GRUB code can also write to the physical
>> >> > block for grubenv - but are there safe guards that prevent it from
>> >> > doing so if grubenv is on something like Btrfs, mdadm raid5, LUKS?
>> >> >
>> >> > And also what about XFS? This used to be safe, but now with reflink
>> >> > support, grubenv could be reflink copied, meaning any overwrite is
>> >> > disallowed and must be COW'd. How is that handled?
>> >> >
>> >> > I'm pretty sure on Btrfs GRUB knows is can't write to grubenv, I'm
>> >> > just curious about the other cases.
>> >>
>> >> OK so it allows me to create a grubenv on Btrfs without any complaint.
>> >> Will the bootloader actually try to write to this if grub.cfg contains
>> >> save_env?
>> >>
>> >> $ sudo grub2-editenv --verbose grubenv create
>> >> [sudo] password for chris:
>> >> [chris@f29h ~]$ ll
>> >> -rw-r--r--. 1 root  root     1024 Sep 18 13:37 grubenv
>> >> [chris@f29h ~]$ stat -f grubenv
>> >>   File: "grubenv"
>> >>     ID: ac9ba8ecdce5b017 Namelen: 255     Type: btrfs
>> >> Block size: 4096       Fundamental block size: 4096
>> >> Blocks: Total: 46661632   Free: 37479747   Available: 37422535
>> >> Inodes: Total: 0          Free: 0
>> >> [chris@f29h ~]$
>> >
>> > There two things here. grub2-editenv should create grubenv properly
>> > and double check that space on disk is reserved. If it is not then
>> > it should complain. GRUB2 during boot should check was grubenv file
>> > properly created. If it was not it should not update grubenv and
>> > complain.
>> >
>> > I am not sure is anything like that implemented in GRUB2. If does
>> > not I am happy to see and review the patches.
>>
>> When I create a grubenv on Btrfs is does succeed and it's an inline
>> extent, so no mattter what it's checksummed. There is a message on the
>> next boot:
>>
>> error: ../../grub-core/commands/loadenv.c:215:sparse file not allowed.
>>
>> And the grubenv is not overwritten even though the grub.cfg is using
>> save_env and when this same grub.cfg is used on ext4 it does overwrite
>> grubenv. So... It appears loadenv.c must have some inhibitor for
>> writing to Btrfs, which is a good thing.
>
> Great! That is in line with what I said earlier.
>
>> I'm uncertain whether GRUB avoids writing to any other case (LUKS, md
>> RAID, LVM). In particular, XFS, because XFS now supports reflinks, so
>> strictly speaking even if overwriting 2 sectors does not cause
>> corruption today (no inline extent support yet), it probably should
>> refuse to write to XFS as well.
>
> Yep!
>
>> Anyway, I've got a couple of different opinions from XFS devel@ and
>> ext4 devel@ about this. My understanding is each file system (ext4,
>> XFS, Btrfs at least) have reserve areas that can reliably be written
>> to by the bootloader (pre-boot), and it seems like those need to be
>> used instead of depending on grubenv.
>>
>> https://www.spinics.net/lists/linux-ext4/msg62364.html
>>
>> https://www.spinics.net/lists/linux-xfs/msg21902.html
>
> If something like that exits I am happy to use it. However, I would not
> change user interface in any way. Everything should happen auto-magically
> from user POV.
>

The user space interface could remain unchange, i.e. grub-editenv
behavior. However, the grubenv file itself is also user facing, isn't
it? The grubenv file probably can't be entirely deprecated because
some file systems don't have reserve areas for bootloaders. Whereas on
a file system like Btrfs, there's at least two reserve areas, and
they're fairly large compared to other file systems (big enough to
embed a GRUB core.img) - so in that case would grubenv exist?

grub-editenv alone can properly negotiate this.


-- 
Chris Murphy

