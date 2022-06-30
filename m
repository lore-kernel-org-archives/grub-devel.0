Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o71Ni-0001fp-Qw
	for mharc-grub-devel@gnu.org; Thu, 30 Jun 2022 17:07:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45614)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o71Ng-0001ff-WC
 for grub-devel@gnu.org; Thu, 30 Jun 2022 17:07:21 -0400
Received: from mail-qv1-xf34.google.com ([2607:f8b0:4864:20::f34]:37548)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o71Ne-0008Sa-H7
 for grub-devel@gnu.org; Thu, 30 Jun 2022 17:07:20 -0400
Received: by mail-qv1-xf34.google.com with SMTP id u7so1131813qvm.4
 for <grub-devel@gnu.org>; Thu, 30 Jun 2022 14:07:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=jNjK2Sasvsd8DMZYEra0Ii0kPhLInEozM8SPsA6GAz0=;
 b=EMzk+c8+bxW+fSSHIwosTWypa9i1+xeFAwznVD948WKNIyFP/PEP2e8UCGyLd/8bpD
 RJ2xKE9/Hq90AjGlo/FaN2i/PK2Z7ECOAHhVkhQuCwYNlgwDLXrw+iq9wXJK0kStQjEt
 PPgVQhHRIC0Pow0WSQ6msyJfLYwLWPlca/1kRiTKl+7h5hWEUr8mUmEAr12ZVerM2YL0
 sOPPDFDk//MWgvxqPXfMmvhXmOF/Bpi6LZTNzYmPpBS2M5ToIVww88itle4w8sgF51IX
 jwFuMMwktfXlg1ls5aC8vfUgPBX86dj5KJ1KuO6y4TV+wqcsEKA+6hXVoP96FIKNzMoE
 0AMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=jNjK2Sasvsd8DMZYEra0Ii0kPhLInEozM8SPsA6GAz0=;
 b=c5ok4MJX5p+sGBLHN/RypMwudrKYmKuokoI/U4sr7ywvm6DL+nBlvqZb6LJTA3JWT6
 wcwPsgbvTK+Xy2+EmoQO9EGQUqYa7GtBcKu8gOKaKb7a2FeVDAlAdQvUhgyM4ilzbEcb
 E2VtHS1UcCrkM8W8/8p1vyDO13yko3t8qVs1qMIqDDAP3w1PI5TWr2i/tuTRlQBVI0oZ
 /sT0NiK/ydshJlbHm0oB3vzXeeGd8Uog+74U+EnU/3zHnmilcyFJPhj7YguploFQ/TiY
 86UU/vKjk7Ow0v1Fv7j5RACiKFWq4dKMZKnnBi//lFXIuk1LZ2G4LaHl7cIT8Np/+dx0
 Wh9A==
X-Gm-Message-State: AJIora/J1tWItCYj79rgL8b0W+6sD0t0js57rokNTKHAcZuQ+IqDC5qp
 eexGYR8anpPO2NrFA5Xw+GzeipxGRHI8lQ==
X-Google-Smtp-Source: AGRyM1slPmRMGu7XHRNbjtYg1lWmbA0UPjpa4WagmcjPWP6nLpKg4h1OU5RsWiVjF9F4mebqkbv9ww==
X-Received: by 2002:ad4:4ea9:0:b0:471:c3cf:149c with SMTP id
 ed9-20020ad44ea9000000b00471c3cf149cmr13419739qvb.84.1656623237005; 
 Thu, 30 Jun 2022 14:07:17 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 ay37-20020a05620a17a500b006af0d99c7fesm5341025qkb.132.2022.06.30.14.07.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 Jun 2022 14:07:16 -0700 (PDT)
Date: Thu, 30 Jun 2022 16:04:49 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Xiaotian Wu <wuxiaotian@loongson.cn>, The development of GNU GRUB
 <grub-devel@gnu.org>, WANG Xuerui <git@xen0n.name>
Subject: Re: GRUB 2.12 release, etc.
Message-ID: <20220630160449.66c23ac4@crass-HP-ZBook-15-G2>
In-Reply-To: <20220630131213.tsubekvxwcgu2zzh@tomti.i.net-space.pl>
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
 <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
 <20220614113047.2a024bce@crass-HP-ZBook-15-G2>
 <20220630131213.tsubekvxwcgu2zzh@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f34;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf34.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 30 Jun 2022 21:07:21 -0000

On Thu, 30 Jun 2022 15:12:13 +0200
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Tue, Jun 14, 2022 at 11:30:47AM -0500, Glenn Washburn wrote:
> > On Tue, 14 Jun 2022 17:48:39 +0800
> > Xiaotian Wu <wuxiaotian@loongson.cn> wrote:
> >
> > > Hi Daniel.
> > >
> > > Thank you for your release plan.
> > >
> > > I would like to ask, can GRUB-2.12 add a new LoongArch architecture support?
> > >
> > > LoongArch is a RISC instruction set from China. Currently, Linux-5.19
> > > adds LoongArch CPU support and will support complete EFIStub in version
> > > 5.20.
> > >
> > > On GRUB, including 2 patch sets:
> > >
> > > 1. Add the basic support of LoongArch so that GRUB can run on the
> > > LoongArch machine. See
> > > https://github.com/loongarch64/grub/tree/dev/patchwork/base
> > >
> > > 2. Add the loader for kernel, but it depends on a series of patch of
> > > Loadfile2. See https://github.com/loongarch64/grub/tree/dev/patchwork/efi
> > >
> > > These patchs are already available, and tested on CLFS and Archlinux for
> > > LoongArch.
> > >
> > > If we plan to support LoongArch in GRUB-2.12, I will update these patchs
> > > and release the 4th version of the patch for review.
> >
> > I think it would be great to have LoongArch in GRUB. It should be a hard
> > requirement that support for the architecture be added for the make
> > check tests. This will require that QEMU have support for LoongArch. It
> > looks like the current release of QEMU does not have support for
> > LoongArch, but there is a patch series[1] which adds it. I presume that
> 
> What is the status of this patch series right now? If it is in or close
> by I would ask for at least minimal tests for the LoongArch support in
> the GRUB.

After more investigation, it looks like that patch series is dead. I
think WANG Xuerui should be able to confirm this and tell us the
roadmap looks like for QEMU system support. The latest series that
looks to add support to QEMU (and appears to be on the verge of getting
merged) looks like its only linux-user emulation, not full system
emulation[1], which we need. Looking again at the originally mentioned
patch series[2], I'm seeing now that that series was for adding support
for emulating various architectures on LoongArch, not visa-versa. So
maybe full-system emulation is still far off, but I'd like confirmation
from WANG Xuerui or Xiaotian Wu.

Glenn

[1]
https://patchew.org/QEMU/20220624031049.1716097-1-gaosong@loongson.cn/
[2] https://patchew.org/QEMU/20210920080451.408655-1-git@xen0n.name/

> > will get accepted at some point. I'd suggest the tests be made assuming
> > that (or some other patch LoongArch patch series) will get accepted.
> > The INSTALL file can be updated to indicate that QEMU > 7 is required,
> > or something like that. Also, if there's any special build requirements
> > those should also be noted in the INSTALL file and docs/grub*.texi
> > should be updated for the new arch. For example, what's the minimum GCC
> > version needed to compile?
> 
> Yeah, that would be nice if INSTALL file is updated too.
> 
> Daniel

