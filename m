Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIGlR-0002aU-7H
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 16:14:05 -0500
Received: from eggs.gnu.org ([209.51.188.92]:41226)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nIGlP-0002Zo-Bn
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:14:03 -0500
Received: from [2607:f8b0:4864:20::b2f] (port=41633
 helo=mail-yb1-xb2f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nIGlM-0008EB-FK
 for grub-devel@gnu.org; Thu, 10 Feb 2022 16:14:03 -0500
Received: by mail-yb1-xb2f.google.com with SMTP id g14so19223656ybs.8
 for <grub-devel@gnu.org>; Thu, 10 Feb 2022 13:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=RtRB2BYMNTI4+oEychq6Fn47dkxU2FsvKr7IOtjN4G8=;
 b=fwoemYfAAB778Ol+OEdI1ToOR4FmHTg1PoT5zA2moZXHFWlrs9mvopK6+q4c3OoBNI
 JPYykJNIBO7XtZkc2/wnUVako8womht6j401jbhZR308KIp8IaGrdLItLikh/EnGG9hD
 KTOax+8zFekw1bXPAygoMv3TQHZrB351FVkavsEu0C9OV4+XQjGV5ILjVdwrJi2mnSiI
 loKhtXD+UGE/FaKSVvi2hVrtfvTeeZmgrieca/ytfzUgKilm14AX1MRqfpOt+bi1mCXw
 rdrnZCoH3HhpfFc3nouu9+V5/fuQjL6qjYdHWlauBBmN8un3+cTx3kbe5hPYcjT5mzn1
 zPHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=RtRB2BYMNTI4+oEychq6Fn47dkxU2FsvKr7IOtjN4G8=;
 b=03MAHZctVSOKAyNEch5zwAwaZDTfF6PRqBWO3C+Y+hDN9n+1k+zWB1CCOgWlSCLE82
 CFlqaCuOVC+bvXkK9VF3Egp68G+mpwHac7BePIsmBD6RjCesANK/GfOEtEncXW3H5A1z
 6m81oU7YuhRmR/v6rzbTV3GyYleRjdshY03HLXg36iU64/hGSUUaGlbasUNHXsHOnc6f
 tL7eoPG7MbGFUNSzocqbQGZRk83sh4SXHcmRm1XdpfkcT6hswCmCcngcdXsz4rNCQla2
 r/wX7x+lX3nNIH1s/SC01T+T8EB4OkFNt9HOYo48T9+YfXL2eHLhraeVYs4BPesa8lhC
 qngA==
X-Gm-Message-State: AOAM5313DQAfJ+WzKRaU0NO0vPCsHVi7u1TbJpoU8T3FDimhmK7Qc3eq
 +lDT1LTI7CZAAgNFRh3fwBcw+27wLJkIQuR6wrAGG6l35nEr2g==
X-Google-Smtp-Source: ABdhPJywOPQGivdmhntsKRdoGQzqw/gX0upADJT1kgmXttEvBxJIxBAVMwDzfKNmRICIR0M8YYEkRn0N7yxeOnFV3Fk=
X-Received: by 2002:a25:b706:: with SMTP id t6mr8488388ybj.695.1644527638888; 
 Thu, 10 Feb 2022 13:13:58 -0800 (PST)
MIME-Version: 1.0
References: <CAJCQCtQFFYgrNy2yO8b3qm0F0cvKsUjojhz00GwmYeCABmEkfw@mail.gmail.com>
 <YgUl2cl+gFcGueY+@csclub.uwaterloo.ca>
 <CAJCQCtStVRoXQmgQv2k7hEYopXDstP=tSpUznMdJosS2qek+4g@mail.gmail.com>
 <YgVnRqTJkVTnKebn@csclub.uwaterloo.ca>
In-Reply-To: <YgVnRqTJkVTnKebn@csclub.uwaterloo.ca>
From: Chris Murphy <lists@colorremedies.com>
Date: Thu, 10 Feb 2022 14:13:43 -0700
Message-ID: <CAJCQCtRE=qZSrwPAgJ60ca0jTFUwP6r9mHnGSk8dKNzPjjtnWQ@mail.gmail.com>
Subject: Re: How to boot Windows when Bitlocker enabled with key sealed in TPM
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::b2f
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2f;
 envelope-from=chris@colorremedies.com; helo=mail-yb1-xb2f.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Feb 2022 21:14:03 -0000

On Thu, Feb 10, 2022 at 12:29 PM Lennart Sorensen
<lsorense@csclub.uwaterloo.ca> wrote:
>
> On Thu, Feb 10, 2022 at 11:46:33AM -0700, Chris Murphy wrote:
> > On Thu, Feb 10, 2022 at 10:18 AM Lennart Sorensen
> > <lsorense@csclub.uwaterloo.ca> wrote:
> > >
> > > On Mon, Feb 07, 2022 at 04:48:43PM -0700, Chris Murphy wrote:
> > > > One idea I've heard floated is, having GRUB alter efivars such that
> > > > BootNext is changed to do a one time boot of Windows, instead of using
> > > > chainloader. If BIOS, use chainloader as now. If UEFI, set BootNext
> > > > efi variable? This has the benefit of working even on UEFI systems
> > > > which aren't BitLocker encrypted.
> > > >
> > > > Can GRUB modify efivars now? If not, what work would be needed to
> > > > enable GRUB to modify efivars? Alternatives?
> > >
> > > I am pretty sure I have read of cases where systems used such low quality
> > > flash for their UEFI variables that they broke after being written too
> > > many times.  I think Ubuntu had a bug that caused it to rewrite some
> > > UEFI variable ever boot that initially spotted the problem or something
> > > like that.  Cheap flash is often 10000 writes or even less in some cases.
> > >
> > > But rewriting the variable each time you boot sounds like a "Don't do
> > > that" thing.
> >
> > Not every boot. Just when the user picks the Windows entry in the
> > menu. Anyway, the death of NVRAM is orthogonal to the issue, which is
> > that the current paradigm isn't working for newer systems. Eventually
> > it'll be the common case. So is the idea to just leave it broken, or
> > fix it? At a certain point it makes more sense to stop creating
> > Windows boot entries if they're not going to work.
> >
> > Also, systemd-boot is going to support BootNext.
> > https://github.com/systemd/systemd/pull/22043/commits/661615a0afacee3545cde0a48286c0fef983f8fe
>
> Well every time you boot windows counts as every boot.  Perhaps not
> every boot of the system.  Still seems like way too often at least.

If you boot windows once a day, it's changing what, 1-4 bytes, per
day? The entry for Windows is already in NVRAM, it doesn't need to be
written each time. You're only changing the BootNext value that points
to the Windows entry (and then the firmware removes it).

> Secureboot combined with dual (or more) booting sure does seem like a
> huge mess.

This is not Secure Boot. It's measured boot. They're using the TPM to
measure the bootchain and make sure it hasn't been tampered with
before revealing the encryption key. If the user has written down the
recovery key, they can still boot from the BitLocker recovery window,
but that's an untenable default user experience following the
installation of a Linux distro. It's a 48 digit key.



-- 
Chris Murphy

