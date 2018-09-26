Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g5IZF-0006Yc-3C
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2018 18:46:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36797)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1g5IZC-0006Y9-CG
	for grub-devel@gnu.org; Wed, 26 Sep 2018 18:45:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1g5IZ9-00080c-52
	for grub-devel@gnu.org; Wed, 26 Sep 2018 18:45:58 -0400
Received: from mail-lf1-x143.google.com ([2a00:1450:4864:20::143]:40505)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1g5IZ8-0007zM-NY
	for grub-devel@gnu.org; Wed, 26 Sep 2018 18:45:55 -0400
Received: by mail-lf1-x143.google.com with SMTP id t22-v6so509433lfb.7
	for <grub-devel@gnu.org>; Wed, 26 Sep 2018 15:45:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:in-reply-to:references:from:date:message-id
	:subject:to:cc;
	bh=hO7AA4Bf1ReQ7F6HutLM+NJkGWTqsBtyty7HtKgIFJc=;
	b=I/tJmQpXsvMLzPTQllCxzKIAdSUZCawFc6NwOoisYGMLAMpNE++gunq8nb0s9e8x/3
	3VEeEbbRwQHtm9o0Ai/P0N7drk1mu+0+zaD2/bqPvKfk0frilVtGlbSacnzvWUgPOJzv
	FuSAqcpv6IdTMhC3obIGpwttjFXoynE4VXmFs+YRdV+aOwEaGjyrf2wgWG+Z8kEJqwfo
	oyQIpdYaNDHO29GTH9cnZ45ICDK8tSvEHjKEWPlK2fHPUaXbH5hOLKXpQWokkiM+gwVr
	Mfsvdr2K+QDsarLLOOI9LEX0ZWL92rQni7bO7cjFk2RjcEmeM0+q1Od3QsQ9KDrfLSGW
	zRAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:in-reply-to:references:from
	:date:message-id:subject:to:cc;
	bh=hO7AA4Bf1ReQ7F6HutLM+NJkGWTqsBtyty7HtKgIFJc=;
	b=tmkPW6iRmZ7wWm7gerIDm69b6hV8Eu7yMid1KrxM4K8ne2hZrFkRJOQFMfrWjyflM0
	wrZZ9gQfTmUuSZppp9cNVNRrWKQAmUo7ySOWmOAV+BMclbGh2ViKMcEG8SFMPV88WE15
	XUNKnjjZJNSSKVLH1GyUgMdZ3auWN6QFguMQClOuyznl86/eAUuO/fS+RPdvV2cmcMJl
	1x9BwMBmrogvJHwzMZE27I4MZUF1hX1E0ilbZzc8qQRST9A3+KCeOyTEVaBAi8DT5WI1
	RaMxYOGRmnzyH194l8EaphaqY/QlAM6LHnigqXBg4+4nrb4dfgykc+h2ayS8TPcTrSv1
	8fnQ==
X-Gm-Message-State: ABuFfoj84T93oieR+mGxE1udbwxQmCJNUvNhLx2tOvTo6m2DTyhEFQhm
	qv62F06kdlEBphFd6hFDA0y0jmE6TMl8rMnM7IB+/U4Jz1Q=
X-Google-Smtp-Source: ACcGV61w+QHTUOiv64rDMEUIltIJabNnTlANXQaGSvCmK/pQRV6JK1Jbe7Oe4KwM4ua8yPCjdx1JBhS5lWkZbqdnzDA=
X-Received: by 2002:a19:1952:: with SMTP id 79-v6mr5672222lfz.85.1538001952556;
	Wed, 26 Sep 2018 15:45:52 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 2002:ab3:7343:0:0:0:0:0 with HTTP; Wed, 26 Sep 2018 15:45:51
	-0700 (PDT)
X-Originating-IP: [69.7.113.20]
In-Reply-To: <20180921183503.GE29978@router-fw-old.i.net-space.pl>
References: <CAJCQCtQwQUuL1McMoLG-SYfuB6ckD5Xxs7ZzcKVXGrV7RWU6jw@mail.gmail.com>
	<CAJCQCtQABdpB17_MG9j5B_e_T7v986aRvvfH0d0KK5JU2nNx4w@mail.gmail.com>
	<20180921183503.GE29978@router-fw-old.i.net-space.pl>
From: Chris Murphy <lists@colorremedies.com>
Date: Wed, 26 Sep 2018 16:45:51 -0600
X-Google-Sender-Auth: i9U5xoY5uf3rexMCP2gAnBnbdiE
Message-ID: <CAJCQCtT9QwFVDudg6N-qcJ9j4GBX62_R8FYm8bcRSBd=r71E3A@mail.gmail.com>
Subject: Re: grubenv on md, Btrfs, LUKS, etc
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Chris Murphy <lists@colorremedies.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::143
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
X-List-Received-Date: Wed, 26 Sep 2018 22:45:59 -0000

On Fri, Sep 21, 2018 at 12:35 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Tue, Sep 18, 2018 at 01:40:06PM -0600, Chris Murphy wrote:
>> On Mon, Sep 17, 2018 at 10:59 PM, Chris Murphy <lists@colorremedies.com> wrote:
>> > Hi,
>> >
>> > GRUB code can certainly read files that are on Btrfs, md devices,
>> > LUKS, LVM, and so on. But GRUB code can also write to the physical
>> > block for grubenv - but are there safe guards that prevent it from
>> > doing so if grubenv is on something like Btrfs, mdadm raid5, LUKS?
>> >
>> > And also what about XFS? This used to be safe, but now with reflink
>> > support, grubenv could be reflink copied, meaning any overwrite is
>> > disallowed and must be COW'd. How is that handled?
>> >
>> > I'm pretty sure on Btrfs GRUB knows is can't write to grubenv, I'm
>> > just curious about the other cases.
>>
>> OK so it allows me to create a grubenv on Btrfs without any complaint.
>> Will the bootloader actually try to write to this if grub.cfg contains
>> save_env?
>>
>> $ sudo grub2-editenv --verbose grubenv create
>> [sudo] password for chris:
>> [chris@f29h ~]$ ll
>> -rw-r--r--. 1 root  root     1024 Sep 18 13:37 grubenv
>> [chris@f29h ~]$ stat -f grubenv
>>   File: "grubenv"
>>     ID: ac9ba8ecdce5b017 Namelen: 255     Type: btrfs
>> Block size: 4096       Fundamental block size: 4096
>> Blocks: Total: 46661632   Free: 37479747   Available: 37422535
>> Inodes: Total: 0          Free: 0
>> [chris@f29h ~]$
>
> There two things here. grub2-editenv should create grubenv properly
> and double check that space on disk is reserved. If it is not then
> it should complain. GRUB2 during boot should check was grubenv file
> properly created. If it was not it should not update grubenv and
> complain.
>
> I am not sure is anything like that implemented in GRUB2. If does
> not I am happy to see and review the patches.

When I create a grubenv on Btrfs is does succeed and it's an inline
extent, so no mattter what it's checksummed. There is a message on the
next boot:

error: ../../grub-core/commands/loadenv.c:215:sparse file not allowed.

And the grubenv is not overwritten even though the grub.cfg is using
save_env and when this same grub.cfg is used on ext4 it does overwrite
grubenv. So... It appears loadenv.c must have some inhibitor for
writing to Btrfs, which is a good thing.

I'm uncertain whether GRUB avoids writing to any other case (LUKS, md
RAID, LVM). In particular, XFS, because XFS now supports reflinks, so
strictly speaking even if overwriting 2 sectors does not cause
corruption today (no inline extent support yet), it probably should
refuse to write to XFS as well.

Anyway, I've got a couple of different opinions from XFS devel@ and
ext4 devel@ about this. My understanding is each file system (ext4,
XFS, Btrfs at least) have reserve areas that can reliably be written
to by the bootloader (pre-boot), and it seems like those need to be
used instead of depending on grubenv.

https://www.spinics.net/lists/linux-ext4/msg62364.html

https://www.spinics.net/lists/linux-xfs/msg21902.html


Thanks,

-- 
Chris Murphy

