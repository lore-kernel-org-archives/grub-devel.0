Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nscyh-0007wl-Jp
	for mharc-grub-devel@gnu.org; Sun, 22 May 2022 00:14:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40072)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangweilst@gmail.com>)
 id 1nscye-0007vi-91
 for grub-devel@gnu.org; Sun, 22 May 2022 00:14:00 -0400
Received: from mail-oa1-x34.google.com ([2001:4860:4864:20::34]:39591)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangweilst@gmail.com>)
 id 1nscyc-0002BI-NA
 for grub-devel@gnu.org; Sun, 22 May 2022 00:14:00 -0400
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-f1d5464c48so14551159fac.6
 for <grub-devel@gnu.org>; Sat, 21 May 2022 21:13:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=Y/mVewBopjchhiH4FsGEB/f2z0LDnA43VVGxCCcCl9U=;
 b=AIdvRlXPy7ng6abfTn6JPdlIPpQtOVBhWnXBgj3P5uBNkv8ZMMsIQIPSxbLA2ILoLL
 nyvJMcCjjvSqdO+L4UHzCVkIFJ5bCATjqkj6vF8KDn6sMuvvJ7JL5RoPR8kaQmdVC+BY
 KDOpZfyjoiXq905ex0xD80Af30yAVoVzeoHITCXvAnc6Jxf+x7mVi7412kJHx3GE49ZO
 WY2fV1RiETenTM+PdVVUzVuhVS3h08pMy5VjqtbzVSCswkV/PkXuiGgtYRCGTKSF1ky0
 JP8yG5JUkvs9endTsz75qkrGDlB80TTMMUT/nN8U51ls6Jf9YIq6yZTopzZzUs8VTLrp
 97Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=Y/mVewBopjchhiH4FsGEB/f2z0LDnA43VVGxCCcCl9U=;
 b=JC0zXGRjdqPvKjp+XIuFUWtd07XYR4LhZ4nR804fOEaKd/2goWCFl3SK9mj4kJG8Xw
 okANUgbSXFawtiXtmrMEd5B5IwNes4RHSVNFFYzCXRhugEB1Sf0rEmEsVvx6yHBrN14Q
 0CTcjjzRkeH2BetWb6G1HTFpnVrdLJd5wEjfVHFSlW2MHpHzzRutKDNAATHr+iPGGST0
 4De35VyZLbOVxYUXi8xsf7AUzHmWtCcJ47VpxAQUKVXbtnc34jcHaFR0k2DWNVy9XM5X
 x9NK8rm6QdIntAkXRvBL1UPNw8KX2zAb37zVqsRiaO1jM4zbQHQpBzbI4jY92GQXzj/1
 fYZw==
X-Gm-Message-State: AOAM5328xccyau2WNDMQQXba89oEQVWbigAqWccD2qgmC1D1aAN+QX+D
 IhMKoJrEpx1baY/MOEZfY3D7ifZ0mWII8awEc5pZmj7dF7E=
X-Google-Smtp-Source: ABdhPJzT5MNr1/ndvQQiLMcO+Hi9ifp1oFzTSsV86yfxw1ml1tD8EV5upP6r/aEK6fm+LkczVrrpR/SylFIl3Dy0lKM=
X-Received: by 2002:a05:6870:1c7:b0:f1:957b:8fb0 with SMTP id
 n7-20020a05687001c700b000f1957b8fb0mr9620577oad.134.1653192837270; Sat, 21
 May 2022 21:13:57 -0700 (PDT)
MIME-Version: 1.0
References: <12163cb.5da.180e9cb5c97.Coremail.zhangweilst@126.com>
In-Reply-To: <12163cb.5da.180e9cb5c97.Coremail.zhangweilst@126.com>
From: Wei Zhang <zhangweilst@gmail.com>
Date: Sun, 22 May 2022 12:13:46 +0800
Message-ID: <CAOWMExy6kFQtBs-OJ9Ex3ziCVuyc+aAuVOPGTGdeCAuSR3+vVw@mail.gmail.com>
Subject: Re: [RFC] 64-bit boot protocol for Linux x86
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:4860:4864:20::34;
 envelope-from=zhangweilst@gmail.com; helo=mail-oa1-x34.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 22 May 2022 04:14:00 -0000

Sorry about having sent the message twice, please ignore the previous one.

Wei Zhang

On Sun, May 22, 2022 at 11:56 AM Wei Zhang <zhangweilst@126.com> wrote:
>
> Hi guys,
> If I understand the Linux boot correctly, GRUB 2 will drop Linux in a 32-bit protected mode,
> using the Linux 32-bit boot protocol.
> Since Linux has a 64-bit boot protocol, I'm thinking that we can make use of that. On x86_64
> target, if we can make use of 64-bit boot protocol, we'll drop Linux in long mode directly, thus
> less code executed in the GRUB side, and less code in Linux side.
> Obviously it's cleaner to just use 32-bit protocol to boot both i386 and x86_64 kernel, but this
> will not add much complexity.
> Just new to this mailing list, am I missing anything?
>
> Wei Zhang
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

