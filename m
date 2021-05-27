Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lm5st-000407-KH
	for mharc-grub-devel@gnu.org; Wed, 26 May 2021 22:36:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58858)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1lm5sr-0003zv-OT
 for grub-devel@gnu.org; Wed, 26 May 2021 22:36:29 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436]:38788)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1lm5sl-0006E5-EX
 for grub-devel@gnu.org; Wed, 26 May 2021 22:36:26 -0400
Received: by mail-wr1-x436.google.com with SMTP id j14so3080811wrq.5
 for <grub-devel@gnu.org>; Wed, 26 May 2021 19:36:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=OV5qtKoCICrTUG0NerqhDm/5J8xA4vObNn3XBnqQCyI=;
 b=wpX2VTr3L3jFkQ8KAXHEHXts9b8++1luaNY2FTLHKzm4VjFZ0ZdV0WCtB7iq+b5ebX
 Bdu0QtLOJ2KJg04tm722VicsexxMUyaZS27vT/8oj+afKu22IXsSUfML8uDyaSqTpm/W
 H1rP39ZZ0PhmRCrwNYR7n4gP+mAsk33Q6QWxxEaeALxF3Bw9pESwP2dBEXKsfEXOB/h4
 5teXR7ygiz+zWk6r1uCIqr/MfzDWrAdLWHhQ5kDFEpufrAfEjRMtTiMPoWVN/1JlbOuE
 UoPOzs+BDs8P3+pCFLENRZ/7KKi4Qk0oswOk99FPPRW97HaHDFF6WV15d8ZoGMb0Xqb4
 W6pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=OV5qtKoCICrTUG0NerqhDm/5J8xA4vObNn3XBnqQCyI=;
 b=CLQOQ0n0nyPODXMEv42rXhgcTT3hjBg1tlv0t61l77Cp4gtHlU85m8M8e30nCkkYNB
 2cmsHb6vvZYy1hHh6x3rkXSul4T/fptYQ23ManFVNdu+tCo+AI0rKvnDwP6+SHHoh4tu
 gcia+Syzr5O0tJn7ooFZgEYy9E5U5bh26Y3BOF1pkfFRFXscmzZolj9Ptr7GOWypIKla
 xHxtyeZ+1AnuJoL7ne4ay+pP7cee4CpXD4nX6+CgueL82uEu43112wkdnsf4va3boIOC
 IojyQuTRLg2VGtVI08nEIlyPBGJCMIbnsqNldXzATi/LzF7DlG632GSXwWzeVZbQ4Qz/
 enjQ==
X-Gm-Message-State: AOAM533jhDPSrm7VxToJgmakFUFvHSrw+bAz961HMZAJEAUk+5utnvSn
 ZNr3tV2OXwRcwsEcJEqiW8FRdUmgRT9sRFsK1eT2vwS1xYbL5w==
X-Google-Smtp-Source: ABdhPJz/Hiyj4xH4h7HKhAoZPCVNwpFsE4IQzzbLfeU5g9TX/7ADLbjVfGOYUU4sNKfPkXegIJqMUT/5abMO5An19jo=
X-Received: by 2002:adf:f8c4:: with SMTP id f4mr825013wrq.65.1622082981204;
 Wed, 26 May 2021 19:36:21 -0700 (PDT)
MIME-Version: 1.0
References: <CAJCQCtRkJ+LJB2CMg=meqn4jsV08wWPwf26DtBFAvOFcGYfH5A@mail.gmail.com>
 <20210526091621.GB3985@mercury>
In-Reply-To: <20210526091621.GB3985@mercury>
From: Chris Murphy <lists@colorremedies.com>
Date: Wed, 26 May 2021 20:36:05 -0600
Message-ID: <CAJCQCtS5yOvX3b232efi2OnmR7Ss4Sz5tjptnCnf=k-0d8pOTw@mail.gmail.com>
Subject: Re: RFC: A partition for grubenv, etc.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=chris@colorremedies.com; helo=mail-wr1-x436.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 27 May 2021 02:36:30 -0000

On Wed, May 26, 2021 at 3:17 AM Michael Chang via Grub-devel
<grub-devel@gnu.org> wrote:
>
> On Tue, May 25, 2021 at 04:58:23PM -0600, Chris Murphy wrote:
> > Hi,
> >
> > It's not possible for GRUB pre-boot environment to write to grubenv
> > when it's on Btrfs, ZFS, LVM, mdadm raid, or LUKS. Also, at least XFS
> > upstream is super skeptical of anything except kernel code making any
> > kind of modification inside the file system region, and I suspect it's
> > the same concern with ext4 developers too. While there are file system
> > specific locations for bootloader usage, they're all different and
> > quite small. XFS has none. ext4 has 512 bytes. Btrfs has maybe 1 or 2
> > MiB, ZFS (?), mdadm (?) and LVM (?).
> >
> > Proposal: A new partition type for MBR and GPT, functionally a
> > replacement for the BIOS Boot partition, but it would be a partition
> > owned by the bootloader for whatever it wants to use it for. It'd be
> > up to the bootloader to figure out how to segment it for bootloader
> > and environmental portions. We definitely need both MBR and GPT
> > partition types, it should be a partition exclusively reserved for the
> > bootloader. This effectively deprecates the use of the MBR gap, and
> > BIOS Boot partition types, and further it deprecates the use of file
> > systems (all of them, for consistency sake) for the use of grubenv.
> >
> > Variation: Keep BIOS Boot and repurpose it to include grubenv, while
> > also specifying an MBR type code for its equivalent.
>
> The grubenv should be treated as property per grub.cfg, not per image.
> This means that the grubenv partition may have to be divided into slots
> to store settings for each and every grub.cfg, and then additional data
> to record the change (add/removal) and identification - which sounds
> like to work out a filesystem.
>
> So the question is why not use filesystem writable by grub for the
> proposed grubenv partition ? For UEFI we already have one, the EFI
> System Partition.

Upstream GRUB doesn't use this location. Distros who create and sign
their own grubx64.efi (et al) OSLoaders may assume the grub.cfg and
grubenv are in the same path as the *efi OSLoader, but I can't say
whether this is common. Certainly it leaves out sufficiently common
cases including all of BIOS which still represents most virtual
machines even if not most new hardware, and suggests abandoning the
entire "/boot on $nameyourfilesystem" approach. Fedora no longer keeps
the primary grub.cfg on the ESP, it's moved to /boot with a static
grub.cfg on the ESP that fowards to the real one. I thought (open)SUSE
did this too. *shrug*

So is the next era going to be we recommend /boot on FAT?


-- 
Chris Murphy

