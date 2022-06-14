Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o19RW-0004o5-J6
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 12:31:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48498)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o19RU-0004la-4U
 for grub-devel@gnu.org; Tue, 14 Jun 2022 12:31:00 -0400
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732]:42928)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o19RR-0008Nb-LO
 for grub-devel@gnu.org; Tue, 14 Jun 2022 12:30:59 -0400
Received: by mail-qk1-x732.google.com with SMTP id 68so6765129qkk.9
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 09:30:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=bmcL2smvM3weUq2BwwvUYcbpEtL8jIstv/mBJlSK52E=;
 b=oCXThe/bwCw3UNT0yfEjQlk4WCqtskZ5+/DEmKrNaalu/bGqYz2XFCS2/JM+75KKX3
 TdpSna5umNDndPstpPD45bS4AjdMplmRC5zmwBdwkFJEIBowhx/eag1omMoLMIp48utq
 POCiyTRg6PdrLpcXX5lcM202mem2oW4yBJuwuvJBsaxodmWNozW7HwQA2P14qkaXLHbL
 Ige1Ew1oKG5ibmbimUl7drScf/9Dmo5kBNcTu/U+fsbK5EcEnjsMz1ytgdRZhADaga1W
 QPlGEK8h/lRywllqDEa9RAT4shKtNvG3NV7fPMwjDQ4uc9oBynH9zGmkw/i4YVXj+OLZ
 pbjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=bmcL2smvM3weUq2BwwvUYcbpEtL8jIstv/mBJlSK52E=;
 b=vow3m5We+xO6yLIMEYg57sFu5adrDP3Icn5AQFooXYOyC5XzHwd5d/136/isrdf64L
 BNCvFhm8fKQ/HS2gQtXK2qiyxeEDvAyv1sCSCKMXPWerFqgyIYIm5ibf2fYYeguyAjYT
 ZN5eyKLeWqknmqRRPdMh50CZDVmhkKjyIn4EItYtCLkoCTJw1R6Gs8eBixZvTY0WRP/I
 mCLESYanTF32dupZdshcKBgoJvGP93i2wp1K2wrB8J8IA+c+WcFKxnLKimkSpzeaGPqY
 DhNZbl3vV0RrF7AvuUNGTSqJ4dCHDxbd372UDgehVtYVpQ7AsDdlyen6nZ3ZUNAMvzrE
 Dutg==
X-Gm-Message-State: AOAM533zrueecq3PqlI3EiSvV6Wog2JViKWMLDxsY3WwF1NHSOLXtXZb
 jHBwtvvXfhzaz5SOGWX8yjfTBg==
X-Google-Smtp-Source: ABdhPJx8sBbW/ZKm+u0ncWZFyLbyWctLn67WY8a4L6nprjlFvGaysCt/CcokV71t1iRbcP4VodG82A==
X-Received: by 2002:a05:620a:4086:b0:6a6:f8b3:6eed with SMTP id
 f6-20020a05620a408600b006a6f8b36eedmr4528255qko.777.1655224256109; 
 Tue, 14 Jun 2022 09:30:56 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 z17-20020ae9c111000000b006a6f68c8a87sm9006542qki.126.2022.06.14.09.30.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Jun 2022 09:30:55 -0700 (PDT)
Date: Tue, 14 Jun 2022 11:30:47 -0500
From: Glenn Washburn <development@efficientek.com>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>, WANG Xuerui <git@xen0n.name>
Subject: Re: GRUB 2.12 release, etc.
Message-ID: <20220614113047.2a024bce@crass-HP-ZBook-15-G2>
In-Reply-To: <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
References: <20220610172058.6qqt4mkgktg5zlan@tomti.i.net-space.pl>
 <8de55d6a-3c1a-e803-b1b7-cf17c89607f4@loongson.cn>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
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
X-List-Received-Date: Tue, 14 Jun 2022 16:31:00 -0000

On Tue, 14 Jun 2022 17:48:39 +0800
Xiaotian Wu <wuxiaotian@loongson.cn> wrote:

> Hi Daniel.
>=20
> Thank you for your release plan.
>=20
> I would like to ask, can GRUB-2.12 add a new LoongArch architecture suppo=
rt?
>=20
> LoongArch is a RISC instruction set from China. Currently, Linux-5.19=20
> adds LoongArch CPU support and will support complete EFIStub in version=20
> 5.20.
>=20
> On GRUB, including 2 patch sets:
>=20
> 1. Add the basic support of LoongArch so that GRUB can run on the=20
> LoongArch machine. See=20
> https://github.com/loongarch64/grub/tree/dev/patchwork/base
>=20
> 2. Add the loader for kernel, but it depends on a series of patch of=20
> Loadfile2. See https://github.com/loongarch64/grub/tree/dev/patchwork/efi
>=20
> These patchs are already available, and tested on CLFS and Archlinux for=
=20
> LoongArch.
>=20
> If we plan to support LoongArch in GRUB-2.12, I will update these patchs=
=20
> and release the 4th version of the patch for review.

I think it would be great to have LoongArch in GRUB. It should be a hard
requirement that support for the architecture be added for the make
check tests. This will require that QEMU have support for LoongArch. It
looks like the current release of QEMU does not have support for
LoongArch, but there is a patch series[1] which adds it. I presume that
will get accepted at some point. I'd suggest the tests be made assuming
that (or some other patch LoongArch patch series) will get accepted.
The INSTALL file can be updated to indicate that QEMU > 7 is required,
or something like that. Also, if there's any special build requirements
those should also be noted in the INSTALL file and docs/grub*.texi
should be updated for the new arch. For example, what's the minimum GCC
version needed to compile?

Glenn

[1] https://patchew.org/QEMU/20210920080451.408655-1-git@xen0n.name/

> Thanks
>=20
> =E5=9C=A8 2022/6/11 =E4=B8=8A=E5=8D=881:20, Daniel Kiper =E5=86=99=E9=81=
=93:
> > Hi,
> >
> > I am going to release GRUB 2.12 around October 2022. I will publish
> > exact dates closer to the release and at least month before freeze date.
> > If you think some features and fixes should land in the GRUB 2.12 please
> > replay to this email.
> >
> > I am not going to release any of earlier released versions with recent
> > security fixes on top of them. Though if somebody wants to step up and
> > prepare them I am happy to create relevant branch in the GRUB git repos=
itory.
> >
> > Daniel
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

