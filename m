Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hbwLl-0002un-GC
	for mharc-grub-devel@gnu.org; Fri, 14 Jun 2019 20:15:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55428)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <chris@colorremedies.com>) id 1hbwLj-0002t3-Gh
 for grub-devel@gnu.org; Fri, 14 Jun 2019 20:15:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <chris@colorremedies.com>) id 1hbwLi-0007Cd-7k
 for grub-devel@gnu.org; Fri, 14 Jun 2019 20:15:15 -0400
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443]:39527)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <chris@colorremedies.com>)
 id 1hbwLh-0007AD-PJ
 for grub-devel@gnu.org; Fri, 14 Jun 2019 20:15:14 -0400
Received: by mail-wr1-x443.google.com with SMTP id x4so4182506wrt.6
 for <grub-devel@gnu.org>; Fri, 14 Jun 2019 17:15:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=qy2A/hWsaWIhsjhyfebKeKscUYFzDrqDYtxhx2HD3fg=;
 b=zDcAnN5DiITOG0pXERVL2Q//kHuV5nRiLnV64+IIMUvUlHpBn5VWgjkvEmN+9GvDe8
 lldAvXVjNBy027Cf9jUMc72pVqHLQq+4R1CleAiHNB4ob5E4bu4lsJIk5lWy2CoXsRIh
 8LbWoym1+CRa+sxwGvhxffsVPtZflTzxb1PEIbBuyZV9Uh6jrkLetRkKRxxYcItkbJI/
 yIv0QWxa6HVWf05oHIodrDgUdHMOui1OrKvB7WAXP0HidSE9CzuKiyTm564Cwitj3DcC
 k8UCHO/6hu36ZmyvL2KE3eJWBhETL+buQJNgJFq/A6sdKj4t+oV8co+GaxxJ/Q8wn0Gz
 YAJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=qy2A/hWsaWIhsjhyfebKeKscUYFzDrqDYtxhx2HD3fg=;
 b=bG0FcSpQhc1wrKHFcMGqZldj2HMluzjNZcpEXShanBQPMeeTEdHSk0+vMu+l1WQVM8
 g5samY8ICo6mkvo3YSdba1PvXR5PRKXFJecboTaxtZwA+JsapVrQ/620FofNv6Mo/L14
 qRNSqFI7juOOelrfb3cT+5S/+XZdSbomXDOyAI68LWpSzbTSNDooYC+OcohRUunetTvT
 4NooIRAgf+j8CjrrAQk59HiCjbwuNwHOHefke4gq6m0fqz+r+A0jpSt0IKPAusuAH92+
 1cbiQxurRzoZoZOWsZ9O6QEp0R/ENBEKJ4g6DoHCzlm6nA9G/Kj0kCFHxeOX9Em0Fidi
 s9tQ==
X-Gm-Message-State: APjAAAVUxU3JKSEdJqa2Lr7EyyvXdgptw+4D4uktMVs3eoswrI/FQY1b
 SwWJxnh4y6xzoMYMIT/El9LXtePujym3GmMKiw+nW9sXRs0=
X-Google-Smtp-Source: APXvYqwz2TskfonrswjCOPfV4+hEJK9aWTbbImN4a7TUQwF6kJWvs32MjmYKFFjWBwbKieQ07bO6EZllALuHAFGcQNc=
X-Received: by 2002:a5d:5283:: with SMTP id c3mr35922854wrv.268.1560557711254; 
 Fri, 14 Jun 2019 17:15:11 -0700 (PDT)
MIME-Version: 1.0
References: <20190520123555.qvmguvdqygefujbz@tomti.i.net-space.pl>
 <6703675778695817334@scdbackup.webframe.org>
In-Reply-To: <6703675778695817334@scdbackup.webframe.org>
From: Chris Murphy <lists@colorremedies.com>
Date: Fri, 14 Jun 2019 18:15:00 -0600
Message-ID: <CAJCQCtTp3WZBDU5Sb+xH3pi9YApgSVwQ3eRH5JzBK0j5_f043w@mail.gmail.com>
Subject: Re: grub-mkrescue: Problem with MBR partition table at start of EFI
 partition
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::443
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
X-List-Received-Date: Sat, 15 Jun 2019 00:15:16 -0000

Sorry, I lost track of this thread, but read through it and doesn't
appear I need to provide anymore info.

I would not be surprised if there are either bugs or intentional
oddity with the firmware in Apple hardware. Only recently is it based
on UEFI 2.x, for a long time it was based on Intel EFI 1.10 with a lot
of Apple only stuff added on top of that. It would not at all surprise
me if much of this is non-standard, not documented, and varies from
model to model. In fact it would not surprise me if it varied quite a
lot based on firmware revision for the same model.

For a long time, Apple's strategy for (back then) Mac OS X and Windows
dual boot was to use Intel/Apple EFI boot for OS X; and to use a CSM
mode to present BIOS to Windows. My vague recollection to trigger CSM
enabled:

1. boot disk must have "hybrid MBR" i.e. PMBR replaced with an MBR
with a partition that "protected" the LBA range for Mac OS X
partitions, and a second partition as a mirror of the GPT's Windows
partition. Super screwy and I have a million posts on Apple forums how
to fix that crazy shit when users would try to install a 3rd operating
system, which of course replaced the hybrid MBR with a PMBR and would
blow up the ability to boot Windows.
2. Bootloader code in the first 440 bytes of LBA 0.
Those two things must be true to even get the user visible option to
boot Windows
3. Choose the icon labeled Windows (either in the firmware's graphical
boot manager; or the Mac OS X startup panel which I guess wrote some
hint into NVRAM to boot Windows).

Also, I found that if I formatted the internal drive's EFI system
partition as FAT12, the firmware would faceplant. No error, no booting
of anything, just a black screen. Reformat as either FAT16 or FAT32
and it was OK.

Anyway, the point is, I'm not surprised goofy things happen with Apple
firmware. Perhaps circa 2015 or 2016 there's hardware that will EFI
boot Windows but I don't have such hardware.

So yeah, with Macs you very well might have to poke it with a stick to
find out how it works. And then whatever software change you need to
make in the pre-boot environment, even just a partition map, could be
so weird that you have to poke a lot of other hardware with that same
stick the same way with the same moon phase, to make sure you haven't
accidentally triggered some goofy firmware bug in otherwise working
hardware. I sorta sympathize with people who buy expensive hardware
and it does crazy shit they didn't think they were buying. But, life
is full of unfair, and this is pretty predictable what happens when
companies depart from specs and standards. And it's a big reason why I
haven't bought Apple hardware since 2011.

But in the meantime, I also have ISO images from Apple, the original
ones for this 2011 Macbook Pro, if anyone wants to look at that
madness.

I can tell you the Microsoft Windows ISO (udf) dd imaged to a USB
stick will not boot either my Macbook Pro or my hp spectre (2016). I
have to MBR or GPT partition a USB stick, format it FAT32, and cp -a
the files onto it, that the HP will boot, still the Mac will not (that
2011 Mac will not USB boot with the CSM; CSM booting is only possible
with optical and internal drives).

Anyway, esoteric stuff.

---
Chris Murphy

