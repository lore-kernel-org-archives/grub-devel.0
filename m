Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kANIV-0001JU-7V
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2020 20:58:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53180)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ctuffli@gmail.com>) id 1kANIT-0001J3-9G
 for grub-devel@gnu.org; Mon, 24 Aug 2020 20:58:45 -0400
Received: from mail-qk1-f177.google.com ([209.85.222.177]:38634)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ctuffli@gmail.com>) id 1kANIR-00025h-Oh
 for grub-devel@gnu.org; Mon, 24 Aug 2020 20:58:45 -0400
Received: by mail-qk1-f177.google.com with SMTP id 144so9537510qkl.5
 for <grub-devel@gnu.org>; Mon, 24 Aug 2020 17:58:43 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=QbuY0IYKc/RlPYQUEerxwnTB8sSr+mWJi9WP2DGcKpA=;
 b=VEPGYl9gUFMtbGZjQgHEJCI5MbhPK/TrFPnm/BcsaOiz/OMmNC3jfmCYwJab0xXYfG
 PpO0+LhCIgrhgWAygTNTJBZqAdkv7GaaB1DzZ16VeVfNCAiNWwMZLZnrfa/cEKXzJBRk
 NJhDLVHWi0yrLNsRHLSrdLWbl29Z4s91LRKH72pOM5iy9Wf3TcIAwku7bh/CKpXZSce3
 F3Ljzi1VM3UJUQ4V3wWWhOtT/O2tQQmke9ko72/EMkhYVtczAQcK6Oh2Wqt1vmmrOx7o
 iGC0JzNPny5r7rNIWWTqrV7AtMdOBO3Q11I/c6klzq5ucD2qY/cPSQEb/tDqn/boCqM9
 6icA==
X-Gm-Message-State: AOAM532MRy9yQ0QEmVWNiNjWYBEV9IETFihJp3no6nWFQv6dP1laGoNe
 2m0dPLXm2ebITGm5RdROqio0DkcxDTs=
X-Google-Smtp-Source: ABdhPJxQB5arcq54NTvioLnYTF8js4N8CRSxvae5+5OrMKs2S8mRRcL9pG//Hr8ExkBE3JidjSIvWg==
X-Received: by 2002:a37:ac03:: with SMTP id e3mr3506963qkm.247.1598317122278; 
 Mon, 24 Aug 2020 17:58:42 -0700 (PDT)
Received: from mail-yb1-f176.google.com (mail-yb1-f176.google.com.
 [209.85.219.176])
 by smtp.gmail.com with ESMTPSA id g13sm5102882qki.62.2020.08.24.17.58.42
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 24 Aug 2020 17:58:42 -0700 (PDT)
Received: by mail-yb1-f176.google.com with SMTP id x2so6212569ybf.12
 for <grub-devel@gnu.org>; Mon, 24 Aug 2020 17:58:42 -0700 (PDT)
X-Received: by 2002:a25:7453:: with SMTP id p80mr11145800ybc.441.1598317121787; 
 Mon, 24 Aug 2020 17:58:41 -0700 (PDT)
MIME-Version: 1.0
From: Chuck Tuffli <chuck@freebsd.org>
Date: Mon, 24 Aug 2020 17:58:30 -0700
X-Gmail-Original-Message-ID: <CAKAYmM+pUJbm4sAHmaRZx6931uE+kSSXLYBeFAuW89GZrVF+pA@mail.gmail.com>
Message-ID: <CAKAYmM+pUJbm4sAHmaRZx6931uE+kSSXLYBeFAuW89GZrVF+pA@mail.gmail.com>
Subject: adding support for a hypervisor
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=209.85.222.177; envelope-from=ctuffli@gmail.com;
 helo=mail-qk1-f177.google.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/24 20:58:42
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.248, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 25 Aug 2020 00:58:45 -0000

Hi

I work on FreeBSD's hypervisor, bhyve. We have been using a modified
version of grub 2.02 (a.k.a. grub2-bhyve [1]) to load Linux guests
into the virtual machine's memory. Recently, I've needed a more up to
date version of grub with support for things like XFS. Instead of
porting the existing changes to a later version of grub, I wanted to
find out how to approach this such that the changes might be accepted
upstream.

grub2-bhyve leverages grub-emu and adds compile-time #ifdef's to parse
new command line options and do back-end things like create a virtual
machine and map memory. Looking at the documentation, my guess is the
right way to do this is by adding a new platform for bhyve. I started
down this path by following the Porting section of the developer's
manual [2], but am running into issues and wanted to check if this was
the right approach. If so, is the emu platform a good example to
reference, or should I be modeling this after the qemu platform as
bhyve is conceptually similar to qemu?

--chuck

[1] https://github.com/grehan-freebsd/grub2-bhyve
[2] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Porting

