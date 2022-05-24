Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ntWtf-0008F2-VS
	for mharc-grub-devel@gnu.org; Tue, 24 May 2022 11:56:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46928)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangweilst@gmail.com>)
 id 1ntWtZ-0008Bn-3V
 for grub-devel@gnu.org; Tue, 24 May 2022 11:56:29 -0400
Received: from mail-oi1-x236.google.com ([2607:f8b0:4864:20::236]:40844)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangweilst@gmail.com>)
 id 1ntWtX-00082l-Dp
 for grub-devel@gnu.org; Tue, 24 May 2022 11:56:28 -0400
Received: by mail-oi1-x236.google.com with SMTP id t144so18633338oie.7
 for <grub-devel@gnu.org>; Tue, 24 May 2022 08:56:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=Ax/3vR/bJZum6+tSLDeLJlBgUcc/SclTvQJDfjMGKF0=;
 b=KSzSAYBMY006BUF+xYf9+ox1lQNxfhKiqVxAJiBjCfQ5UtBfSMd+BbEMZdRXnvNYlq
 I+j5zXoYNRw4xHY+CBe6VKenHWRF4eIDAzM8K1gfRdpqye1Z5W9qdAlfGSq1ToEaum44
 DwL0a/CmjuWEugroboxPf1qdShiuiTnCnQ1+4T0JpLnj07Zid6mv+pid5LmSHOFW8TQ7
 1xS+TnCr97oJQ3V4o4w31qCtaYYQjLAj2FXi6V/1CylLslBvQsY5oFW4P8zH1CJQx0lO
 LwxcFa+T+lPPClWWt+vVCqEj5qso6LOTrwM0k1cfYRz0qAsyqlop/F7WoX6xeYYLSM+w
 hpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=Ax/3vR/bJZum6+tSLDeLJlBgUcc/SclTvQJDfjMGKF0=;
 b=3mac8c5G/VA8FJNS6cyTzyeWcTLtI89OZmPTgT3uMxANnsjD7q81ZOWj1QqlLjEk9q
 0kVLZca9GOi63mgI53/Be5NtX6vRGCjvsVjX/JwhqnnRd3VadsDGidoGKJrPGzuK7sht
 eCeBjEwxTZ1aDfQukKombvvf2KLlMr8C4Ph7EX3akBnoBFhgFFTQmj9eyiXGCfBvS66v
 MR3rVdLk1HWxgmwnvhanNcwOw7lYvMGz1uazcU3LlNx+JQxyAo+tonpiurqANpn66bs+
 OmP1HVuUo5HnFhMHi/BMzmIBLXWCgcRMRfhQ5Xg7XTblR7apd9KvRrsloXaw76Y6U1J0
 u/XA==
X-Gm-Message-State: AOAM530GcA5DtBS7nbGyPVA01F1uU3kJJD1ZSQyvCkAHLkAlhT0eqqa4
 KOhCte/icMf0RoUuQHCt2hMOaXNDM2LTVMsB+xhjV0d7ZwFzag==
X-Google-Smtp-Source: ABdhPJyLp5LEseq4/ZUOWr5CUASGJEG/PFuxOUDbuQ2C3K/xqAGWImMlWeb08kR7tLcV5VmBFWsi8BrHuYp2pTwYJ4w=
X-Received: by 2002:a05:6808:2125:b0:32a:f1fd:8e01 with SMTP id
 r37-20020a056808212500b0032af1fd8e01mr2604214oiw.43.1653407783373; Tue, 24
 May 2022 08:56:23 -0700 (PDT)
MIME-Version: 1.0
References: <12163cb.5da.180e9cb5c97.Coremail.zhangweilst@126.com>
In-Reply-To: <12163cb.5da.180e9cb5c97.Coremail.zhangweilst@126.com>
From: Wei Zhang <zhangweilst@gmail.com>
Date: Tue, 24 May 2022 23:56:12 +0800
Message-ID: <CAOWMExzGPsO-oVcoybOjGbtETsn1DTz8ZRLOn+e7bbx-k-RhuA@mail.gmail.com>
Subject: Re: [RFC] 64-bit boot protocol for Linux x86
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::236;
 envelope-from=zhangweilst@gmail.com; helo=mail-oi1-x236.google.com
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
X-List-Received-Date: Tue, 24 May 2022 15:56:29 -0000

I already have a working code, and I did three things:
1, Using xloadflags (linux boot protocol 2.12+) to determine whether
it's a 64-bit kernel.
2, Setting up an identity mapped page table for the 64-bit kernel.
3, Using grub_relocator64_boot instead of grub_relocator32_boot to boot.

The main concern here may be that the page table will take up 6 pages,
24KB, and I allocated the space right after the protected kernel. On
most systems 24KB is not an issue, but I'm not one hundred percent
sure.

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

