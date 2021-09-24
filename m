Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mTbR1-00056m-37
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2021 22:59:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59750)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1mTbR0-00056e-3x
 for grub-devel@gnu.org; Thu, 23 Sep 2021 22:59:34 -0400
Received: from mail-yb1-xb2e.google.com ([2607:f8b0:4864:20::b2e]:44735)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1mTbQy-0007kc-A6
 for grub-devel@gnu.org; Thu, 23 Sep 2021 22:59:33 -0400
Received: by mail-yb1-xb2e.google.com with SMTP id f133so2666813yba.11
 for <grub-devel@gnu.org>; Thu, 23 Sep 2021 19:59:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=VLudi+hM4XwN3ZX7oyCnPQxpDxiw18WCdYZJuJfpQyI=;
 b=2AKoX4009kY8QD+nemcjUG/bZ1DB5rDMhjfrSMCdp2uNciiLbnW2reJCCnitqAUrOZ
 hY2AJcfNB3PQuDNw42ebWfrdIU2rQNznjsU7QKWSidpdxOwqRIakwui7E5c/qh0PscHA
 M6YKt7nhxALFdWW+QGa7f0l8mn9LQN000X01vfLglECjGj3sTwPr5+rLoI/Y6dE4eRgS
 y0v7OasKYE0szgxpDc2Firlwz9rnZ2MOUqU+ia/0ejyHlFsyQqQKPLmUlhnWctR6r3JA
 dSeDvFOMIfaI8VFYMCyLMJorHXJmlWv0is8LVCbcc/fN8FG+69Ip+91CqI8cR8+A9lHg
 Wj6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=VLudi+hM4XwN3ZX7oyCnPQxpDxiw18WCdYZJuJfpQyI=;
 b=dIQKyHwrznPSvbW3UwzpBeioKNybyQKG8acvVcr5m89l9l0xPsLeiKYoxD8BzZNNdi
 J69DPbtSnYNuVYDlSYbPG9EhVuNrDkv0sjJTbaX5+jVvGxauZs8yeMuHdxUpVrM8bIqo
 Y02HiqnTOEhzHtyC1CsLGpuNruWxIja7OvjyPbPZQDrlb4Qbn0gIumGNmzyavRAwMiIV
 eJBcq4RKAP0d/c+XRNcVL/f5Cuug33KUyiMP9XWz3nd45fzW1iswfgOy+JNRxDcFlT4j
 5BopKdgA581b5UyiXah7y3O4wPG8sG/VntmX1kscVE/Y27ze7vZGqa6wi9sDlj3obvwa
 p0cw==
X-Gm-Message-State: AOAM5319OVaMmEhQFM6aNpiVHLAagiZrXRLwgB8pKSREmQryi/7+xOVo
 9U6easKIu/qTAjIUVufgmbLyEsUhDscq6D00lWwFvw==
X-Google-Smtp-Source: ABdhPJybAILLD47D+ZIoWGmpp3Nky/oWjmY4F+2U18uUhSgEbphkGu/J/2Qm9xrmBC/J5nEwNksP6sgNciD6+qI3Av0=
X-Received: by 2002:a25:10a:: with SMTP id 10mr1517881ybb.391.1632452369995;
 Thu, 23 Sep 2021 19:59:29 -0700 (PDT)
MIME-Version: 1.0
References: <CAJCQCtRkJ+LJB2CMg=meqn4jsV08wWPwf26DtBFAvOFcGYfH5A@mail.gmail.com>
 <20210526091621.GB3985@mercury>
 <CAJCQCtS5yOvX3b232efi2OnmR7Ss4Sz5tjptnCnf=k-0d8pOTw@mail.gmail.com>
 <20210527085942.GA8422@mercury>
 <CAJCQCtSRspHMcw0CG06F3VL5uheJr7rC+3=h4B5wk5AW=9KVLw@mail.gmail.com>
 <20210728122334.zl5obnjymlq626zy@tomti.i.net-space.pl>
In-Reply-To: <20210728122334.zl5obnjymlq626zy@tomti.i.net-space.pl>
From: Chris Murphy <lists@colorremedies.com>
Date: Thu, 23 Sep 2021 20:59:14 -0600
Message-ID: <CAJCQCtTJ3RxZStJyX7+j+255OU3U8q=xM1J6qpQ6YVpVJ6=-Fw@mail.gmail.com>
Subject: Re: RFC: A partition for grubenv, etc.
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Chris Murphy <lists@colorremedies.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>, behlendorf1@llnl.gov,
 chris.coulson@canonical.com, 
 george.wilson@delphix.com, Javier Martinez Canillas <javierm@redhat.com>,
 konrad.wilk@oracle.com, 
 Luiz Angelo Daros de Luca <luizluca@gmail.com>, mahrens@delphix.com,
 Michael Chang <mchang@suse.com>, 
 pcd@delphix.com, "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 Peter Jones <pjones@redhat.com>, 
 sebastien.roy@delphix.com, Toomas Soome <tsoome@me.com>, xnox@ubuntu.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2e;
 envelope-from=chris@colorremedies.com; helo=mail-yb1-xb2e.google.com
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
X-List-Received-Date: Fri, 24 Sep 2021 02:59:34 -0000

On Wed, Jul 28, 2021 at 6:23 AM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> At this point I am not fully convinced the /boot/grub should be on
> a separate filesystem. Though after going through this thread it seems
> to me we should add full write support to the GRUB for a simple file
> system. The FAT looks like a good candidate. Does not it? This way we
> will be able to support writable grubenv without any limitations and have
> flexibility to add other writable files without bigger hassle if needed.

On UEFI, the firmware's FAT driver should be write capable, but I
don't know if GRUB can make use of it directly rather than using
GRUB's own FAT driver?

On non-UEFI systems, we still need GRUB to have its own read-write
capable driver. I think parity between BIOS and UEFI is important, but
I'd also say if there's a faster/easier/more maintainable path with
some other file system for other bootloaders, that'd be even more
preferred. I don't know of such a file system. But UDF is in the same
ballpark, long since supported in the kernel, supports optical,
removable, hard drive use cases.

> Additionally, it is worth mentioning the [1] work which adds a save_env
> redirection layer. It allows us to choose target for grubenv. However,
> if we want make it more generic then we could redirect any writes to any
> target which can be potentially useful.

Btrfs has two fairly large areas for exclusive bootloader usage,
~64KiB from partition start to the superblock. And ~1-2 MiB after the
first superblock and before the first block group. But no other file
system I'm aware of has such a large reservation for the bootloader.
XFS has none. ext4 might have 512 bytes. I think it's valid to ask for
an explicit reservation for bootloader usage, but this is just more of
the same issue as grubenv and BIOS Boot. There is no file system in
such a location so in effect it's up to GRUB to internally implement
something, in which case it might as well just have a dedicated
partition for grubfs or whatever it'd be.

> Last but not least, I think we do not need to change anything in current
> partitions usage. In particular it seems to me the BIOS Boot Partition
> usage should stay as is.

I don't mind just retasking BIOS Boot into a  general "bootloader"
partition that bootloaders can use. Or even make it explicitly a GRUB
bootloader partition type GUID. It's better if each bootloader has its
own? Originally BIOS Boot wasn't "owned" by GRUB, any bootloader can
use it, but insofar as I'm aware it's the only bootloader that uses
this partition type GUID.





--
Chris Murphy

