Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o7QAa-0000z1-Fc
	for mharc-grub-devel@gnu.org; Fri, 01 Jul 2022 19:35:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43602)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o7QAY-0000ym-Ay
 for grub-devel@gnu.org; Fri, 01 Jul 2022 19:35:26 -0400
Received: from mail-ua1-x931.google.com ([2607:f8b0:4864:20::931]:43999)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o7QAR-00078w-9c
 for grub-devel@gnu.org; Fri, 01 Jul 2022 19:35:25 -0400
Received: by mail-ua1-x931.google.com with SMTP id l27so1353219uac.10
 for <grub-devel@gnu.org>; Fri, 01 Jul 2022 16:35:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=iu+9DFEoGhhU9AH05DSRTxkx9knf+rIV3Kh/jHzUjPU=;
 b=G2a51k7FTvwfWYweQndBRP7wJOX6mPEgO+NlpqbUCNXZIknIqxZPP1El4QHF8IAsiW
 mzppVjXdnYMsDj5T2E1yD72s1yRMxG2eV9WjBxeliY/0aMVXzonYH0qRUvkVroMxTYjp
 eZUGQvyWYdPmZb8muXCc8qpvLoanzoGyVycF7pV9eTZ9vOKlF/7dbpzF6Ag5M+fsyhha
 XhSUitAZchX5/LU0CEnXZVyYZ323IjyS3BaluuKMvr+WcT3yxq5WyaVlPFXr0UYK5Xxl
 4ndpFL99RDQnbe5KrH3yPDRtywBWeXKMIY29d/rdAWMBNO99XTjT108f4ACNlI4yN8zt
 uE6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=iu+9DFEoGhhU9AH05DSRTxkx9knf+rIV3Kh/jHzUjPU=;
 b=etuyoA2B5XY5lj5Zx36jtlVSy7Y9v9hM3eziwoxKkejIs1gu/Ua4+EiDB7pffg3rgw
 rvrHtrStYCa2bvrYv4D9mDJlIsPofO0R8qWEPF4vGeAHyBrhlE1pg0rNpeKLecKmjn9k
 qpa14LAiXpjf76T20PBhOCx+HsudpzRiTYBWt/FF0Lg3PHhXxrtavmzIbclLjBPHSzdc
 G2o7qt1vm7pTW7ZrSnCeLQgtyvhCTUbM+cQzse1sBaL09O6tYb/9qhVsMEtSA4HVkmH7
 eyTDV73DfxKLprSohc5mPPmpUx+As+CZvnMQCyIiomjH7x1lwh0O8SDfAGG5qDNEiU6e
 CIVw==
X-Gm-Message-State: AJIora8uOvzSWbeQ2OHYJ5Rf/1VGYQSLF/5zXxiOQiO0T8+YqBTMAklT
 bHKrecfOPd0DQKN8Jf6UKjyrnA==
X-Google-Smtp-Source: AGRyM1v3IAjblrXg97kD/9TQJxjqxRBLwUnboFionivHaQhDlGapaM1nm8uUrITeovpu66HIoXV3bw==
X-Received: by 2002:ab0:376e:0:b0:382:6976:d625 with SMTP id
 o14-20020ab0376e000000b003826976d625mr3283uat.66.1656718517522; 
 Fri, 01 Jul 2022 16:35:17 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 s7-20020a1f4507000000b0036bf47b519asm4139454vka.54.2022.07.01.16.35.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jul 2022 16:35:17 -0700 (PDT)
Date: Fri, 1 Jul 2022 18:35:04 -0500
From: Glenn Washburn <development@efficientek.com>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>, WANG Xuerui <git@xen0n.name>
Subject: Re: GRUB 2.12 release, etc.
Message-ID: <20220701183504.61e097eb@crass-HP-ZBook-15-G2>
In-Reply-To: <148e7945-0d01-3314-4aa3-d3c6e3a824ff@loongson.cn>
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
 <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
 <20220614113047.2a024bce@crass-HP-ZBook-15-G2>
 <20220630131213.tsubekvxwcgu2zzh@tomti.i.net-space.pl>
 <148e7945-0d01-3314-4aa3-d3c6e3a824ff@loongson.cn>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::931;
 envelope-from=development@efficientek.com; helo=mail-ua1-x931.google.com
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
X-List-Received-Date: Fri, 01 Jul 2022 23:35:26 -0000

On Fri, 1 Jul 2022 18:26:05 +0800
Xiaotian Wu <wuxiaotian@loongson.cn> wrote:

>=20
> =E5=9C=A8 2022/6/30 =E4=B8=8B=E5=8D=889:12, Daniel Kiper =E5=86=99=E9=81=
=93:
> > On Tue, Jun 14, 2022 at 11:30:47AM -0500, Glenn Washburn wrote:
> >> On Tue, 14 Jun 2022 17:48:39 +0800
> >> Xiaotian Wu <wuxiaotian@loongson.cn> wrote:
> >>
> >>> Hi Daniel.
> >>>
> >>> Thank you for your release plan.
> >>>
> >>> I would like to ask, can GRUB-2.12 add a new LoongArch architecture s=
upport?
> >>>
> >>> LoongArch is a RISC instruction set from China. Currently, Linux-5.19
> >>> adds LoongArch CPU support and will support complete EFIStub in versi=
on
> >>> 5.20.
> >>>
> >>> On GRUB, including 2 patch sets:
> >>>
> >>> 1. Add the basic support of LoongArch so that GRUB can run on the
> >>> LoongArch machine. See
> >>> https://github.com/loongarch64/grub/tree/dev/patchwork/base
> >>>
> >>> 2. Add the loader for kernel, but it depends on a series of patch of
> >>> Loadfile2. See https://github.com/loongarch64/grub/tree/dev/patchwork=
/efi
> >>>
> >>> These patchs are already available, and tested on CLFS and Archlinux =
for
> >>> LoongArch.
> >>>
> >>> If we plan to support LoongArch in GRUB-2.12, I will update these pat=
chs
> >>> and release the 4th version of the patch for review.
> >> I think it would be great to have LoongArch in GRUB. It should be a ha=
rd
> >> requirement that support for the architecture be added for the make
> >> check tests. This will require that QEMU have support for LoongArch. It
> >> looks like the current release of QEMU does not have support for
> >> LoongArch, but there is a patch series[1] which adds it. I presume that
> > What is the status of this patch series right now? If it is in or close
> > by I would ask for at least minimal tests for the LoongArch support in
> > the GRUB.
>=20
> These patchs can be worked, and I just sent the V4 version of the patch=20
> to the email list.
>=20
> About the QEMU, we have maintained a branch[1] to generate=20
> qemu-system-loongarch64, but there are still some jobs that are not=20
> completed. The expected result is to add it to QEMU-7.1.
>=20
> I have added related tests in the patch of the second part[2], but=20

Great, this is what I was looking for. Especially important is adding
support for LoongArch via QEMU in grub-shell, which that commit appears
to do.

> because the QEMU work is not completed, it cannot pass the all testcase,=
=20
> although it works well on the physical machine.

I would like something like that commit mentioned to be included with
the series adding support for LoongArch. The GRUB tests that you don't
plan on having support in QEMU to pass anytime soon should be skipped
(as it looks like has been done from that commit). For tests that need
support that is currently lacking in QEMU but is planned to be added
soon, I'm fine with them failing. It would be nice if this situation
could be detected (perhaps QEMU version check?) and a hard error (exit
99) returned, rather than a normal failure. But if its a big pain, is
not super important for me.

Glenn

> [1] https://github.com/loongson/qemu/tree/tcg-full-system
>=20
> [2]=20
> https://github.com/loongarch64/grub/commit/fe92204a681d9d550b724bd9fdc319=
71eebc77e0
>=20
>=20
> >> will get accepted at some point. I'd suggest the tests be made assuming
> >> that (or some other patch LoongArch patch series) will get accepted.
> >> The INSTALL file can be updated to indicate that QEMU > 7 is required,
> >> or something like that. Also, if there's any special build requirements
> >> those should also be noted in the INSTALL file and docs/grub*.texi
> >> should be updated for the new arch. For example, what's the minimum GCC
> >> version needed to compile?
> > Yeah, that would be nice if INSTALL file is updated too.
> >
> > Daniel
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel

