Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ib7Vw-000424-3c
	for mharc-grub-devel@gnu.org; Sat, 30 Nov 2019 13:30:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44023)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <chris@colorremedies.com>) id 1ib7Va-0003P5-Ar
 for grub-devel@gnu.org; Sat, 30 Nov 2019 13:30:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <chris@colorremedies.com>) id 1ib6BI-0003VC-20
 for grub-devel@gnu.org; Sat, 30 Nov 2019 12:05:21 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a]:56319)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <chris@colorremedies.com>)
 id 1ib6BF-0001Yo-CD
 for grub-devel@gnu.org; Sat, 30 Nov 2019 12:05:14 -0500
Received: by mail-wm1-x32a.google.com with SMTP id a131so12730449wme.5
 for <grub-devel@gnu.org>; Sat, 30 Nov 2019 09:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
 h=mime-version:from:date:message-id:subject:to;
 bh=P9FR8Eoys1swG41zVjyayvS7LWZ/gfz98RKQuYqdEgg=;
 b=GDCpoLFggiawOko0ogfZJ0poGqlYsP5qxgVL/uk7FHYS0ZzNlrngxksjD4+cs8yB3i
 y85Q4dnj59NFe8mallSB4EI0Uv+esPDB01UAFYZfA3hsplh/ET+IYCiRQTVvlMQUom96
 XKewAEGEvSC+R56vRf9hi0mj+ObdT2j8/ARRaAlgRqoHO5WZaiRB+IOdXSWufnXPXt2T
 YH4Q1fRCQbVrfX96uwV+q7gSrBt+hML7z81yDuNigElxmaPYL2hC5KFpe1g7iPLxf8K2
 VBC9Rhb2IhPDYITQdwOQJHmT6OwiBMrZLTh3KLXRKLdKdQKPuNXuMr3aL4GcoyneGjUL
 /VCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=P9FR8Eoys1swG41zVjyayvS7LWZ/gfz98RKQuYqdEgg=;
 b=D9T3p8H0zj/FZ3WXzgNWLR/mf5AjPtS6M9M/T5FD/DkHhu7PRIpdg1ZCXLivsBh1BP
 2mU3wQFn1RrEt4cwXIb7Xg8ug02oiPybKP8Ftki8s7NjZVvIfnemmxx+czO4ao6S0cSS
 U3icsoNE1VKBfDstf1DKeQKXyZ73mDP4wE7nyv6t/g6glM9siQZX5TCxKQuuV1Kq4kSa
 0Ymj5S25Dmd11+rM1xaxUhvbZ3f1suF6p5RaLt1j2GS7c334RiWhp2ZGio12vk09oFFA
 3Bs99pfsWdTzJMP4NfdCWr68SjvaH/XOSSvcCrRgvCOx2gGkIbHWQe0MWnn3wgTpkEtU
 Rneg==
X-Gm-Message-State: APjAAAU41L0NZ3uN81cHj7SXykbrWCD8k5+2LwW1vIOidMINa1rWwh6N
 uokLMzyeDFlQkG+SnEpj3WjJZYr1QAthWbXqg20HFP18pdNdvA==
X-Google-Smtp-Source: APXvYqy/tqUaPM3kZMCw+BO/SdV8U7vdFiAtRJYkREOJUFReiciBLkp8WZD7M8BN5vrHiAIZEGftne5v2+LUW47l9F8=
X-Received: by 2002:a7b:cb4a:: with SMTP id v10mr19579645wmj.106.1575133390532; 
 Sat, 30 Nov 2019 09:03:10 -0800 (PST)
MIME-Version: 1.0
From: Chris Murphy <lists@colorremedies.com>
Date: Sat, 30 Nov 2019 10:02:54 -0700
Message-ID: <CAJCQCtQEgmhSmxgfZMjo0DrKVMPbqEyMisxM1gHuNHVPLfSNDA@mail.gmail.com>
Subject: phantom drives in GRUB on Apple Macbook Pro
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::32a
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 30 Nov 2019 18:30:21 -0000

Hi,

First reported on Btrfs list, because I'm pretty sure it's a related factor
https://lore.kernel.org/linux-btrfs/CAJCQCtQxR4Xnikz7vVxOX-gzU6aWzu5eHeG95HOKsx40ziTGLg@mail.gmail.com/T/#t

Hardware:
Macboo Pro 8,2 (2001)
(1) Samsung SSD drive
(1) internal DVD-ROM drive
(2) USB 2, nothing external connected but built-in keyboard shows up
as USB device
(1) wired ethernet
firmware,

GRUB 2.04-3.fc32.x86_64 (Fedora Rawhide GRUB)

SSD partition layout:
1 FAT32 EFI system partition (unused)
2 APFS (macOS)
3 HFS+ (used as ESP by Fedora)
4 Btrfs, sysroot
5 swap
6 Btrfs, sysroot

That is, partitions 4 and 6 are member devices for the Btrfs used as
system root, using single profile for both metadata and data. The
typical case is partition 4 alone is used for sysroot, but it started
to get full so instead of deleting a bunch of stuff I just added
partition 6 to the Btrfs volume. Following a kernel update is when the
GRUB errors show up. I have no proof yet but I think there's more than
one thing going on, interacting with each other.

Shaky cam video of the boot is here:
https://photos.app.goo.gl/wvJbB6kBEFzNwogo6

a. Pretty sure the h0, hd1, hd2, hd3, hd4 phantom drives have been
present for some time, not new in 2.04
b. The "failure reading sector" error by efidisk.c is something that
only showed up soon after adding sda6 to Btrfs sysroot, and
immediately after installing a new kernel while it was in this two
device volume state.
c. This system has been in this state before (months ago) and
immediately after removing the 2nd btrfs device, the failure errors
went away - although I'm still fairly sure the phantom GRUB hdX
devices were present. Nevertheless I have no proof the two device
Btrfs is related, and isn't just a coincidence.

Photos of "lsefi" output
https://photos.app.goo.gl/pBxLJNdbzz6J9Vo56


-- 
Chris Murphy

