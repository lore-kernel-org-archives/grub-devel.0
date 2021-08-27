Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJSZq-0005k3-4O
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2021 23:30:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50784)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJSZo-0005ha-4S
 for grub-devel@gnu.org; Thu, 26 Aug 2021 23:30:44 -0400
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31]:35700)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJSZj-0007zK-3h
 for grub-devel@gnu.org; Thu, 26 Aug 2021 23:30:43 -0400
Received: by mail-qv1-xf31.google.com with SMTP id g11so3318995qvd.2
 for <grub-devel@gnu.org>; Thu, 26 Aug 2021 20:30:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=1p7M8IuO0Dw0CnNLE57cfM1dprTWSePQCcM2EvOBO/A=;
 b=P6xoqhb+OGFw+3KkzMvrigp3w+QYf+JuYIeZ+myYrkjXFsk6Mm8bvPHXO+YMn9+dEJ
 Xp5iS8zBuv9kC2NwTi4qTih8mxBDAEn+5c9YMelKRV3VjAAYQ0VUFYeJ/wi/iwFQNobn
 PSmWzcOrJw9Q6uKlw5DX1QKVtCVVnyFasaQLnppK7M/i8ndJrG84vBRM9hEgDmgw6a7j
 oNFDbLkU720iTWnBw9KXv8E5kitu0rzuUaa0XsqYmgK/Rx3EwfFASwS+SHiRl/CNfP9R
 GYW2U6cysOt+OqmasD87zRQeY1KLPohv2dsCeDzAVr8jKM5JO9VrsHhM8BPmEQ1JChvj
 853A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=1p7M8IuO0Dw0CnNLE57cfM1dprTWSePQCcM2EvOBO/A=;
 b=cAcEYqd1znB7IhzjskSq9L8iJxdDenBqqoS2nk6EiHzzAi9YoIcGMso6cHOtaeFmdJ
 RFJtvw1pxouvy+kG+JpqwxuN8BQYKw6UcZIRiHP7xJre0RVTxOolIYENcc0j7B650RPp
 R1RO0yNKM3pkQN7heCy2BQhzhoT0hjP23HANYRbwnuXJBoH9sIpvDesTMpJo6cQ4bXJz
 /SQwqTGktNc80UoHepeac7GWKeLG2ZQQTpTQOxeoFWa19Agnr59aaS7lbEDiW/NiR8il
 0DcZ8Bj0uCBwTSGbxcuBeWZDd+9rm3sy8op0rslzMvmZdPCHOJuP4TxqroA9Znv+gWaK
 6SWg==
X-Gm-Message-State: AOAM533/M57hdZ0/W2xP6bCYOKFG35eLSiX2VnHG5hbkhEEywW1MiOpg
 qXJHc3dGNitNqU9Ta9lB08KYUA==
X-Google-Smtp-Source: ABdhPJyObEC1f041nB9BcFyAl2quUgHj08luGA6T2uVjYCXMA74d5wm8CMeolAYniVJ8Xe+AnisbEw==
X-Received: by 2002:a05:6214:f6c:: with SMTP id
 iy12mr7868102qvb.10.1630035037771; 
 Thu, 26 Aug 2021 20:30:37 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.11])
 by smtp.gmail.com with ESMTPSA id x10sm2942698qto.41.2021.08.26.20.30.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Aug 2021 20:30:37 -0700 (PDT)
Date: Thu, 26 Aug 2021 22:30:30 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [grub-fs-tester.in] zisofs test looks unsuitable
Message-ID: <20210826223030.2fcc80c1@crass-HP-ZBook-15-G2>
In-Reply-To: <6218361576704902201@scdbackup.webframe.org>
References: <20210826161837.5438ced7@crass-HP-ZBook-15-G2>
 <6218361576704902201@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.8 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf31.google.com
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
X-List-Received-Date: Fri, 27 Aug 2021 03:30:44 -0000

On Fri, 27 Aug 2021 00:14:20 +0200
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi.
> 
> Glenn Washburn wrote:
> > I think the changes to get the test
> > working are worthy of inclusion so that the tests are ready when
> > this feature gets implemented.
> 
> Do you think my draft of a commit message is ok ?

Seems good to me.

> Probably i should mention that this test will fail until zisofs is
> implemented.

Yes, but as I noted before, the ziso9660 is not actually run by any
"make check" tests, which makes sense if its not actually implemented.
Also the ziso9660 fs test fails currently anyway, so I don't see a
problem here.

> > I'm not familiar with that code nor the
> > format details, but it sounds like you might be able to determine if
> > its something somewhat easy to add to GRUB.
> 
> Well, i wrote an implementation as libisofs filter (which differs much
> from a filesystem driver) and a documentation of the format:
>   https://sources.debian.org/src/libisofs/1.5.2-1/doc/zisofs_format.txt
> (Since noon our project web server is down. I need to pester the web
> master to check which useless piece of software crashed it this time.)
> 
> Implementing SUSP entry "ZF" would be a substantial change to
> grub-core/fs/iso9660.c including a new dependency on zlib.

There wouldn't be a new dependency on zlib. Grub already supports zlib
decompression using grub_zlib_decompress in grub-core/io/gzio.c. I
suspect this would work fine.

> The adventure would probably begin at function susp_iterate_dir()
> which interprets some Rock Ridge SUSP entries.
> Then i'd need to know which functions tell the file size and do the
> reading of file content data and how to make the info from the ZF
> entry known to them.

Functions for dealing with files can be found in include/grub/file.h
and grub-core/kern/file.c

> The Linux kernel has an implementation from the inventor, H.Peter
> Anvin. (With a bug for machines with PAGE_SIZE > 32 KB
>   https://lore.kernel.org/linux-scsi/20201120140633.1673-1-scdbackup@gmx.net/T/#u
> and a dire need for a readahead implementation.)
> 
> And there is the successor format zisofs2, not yet in the kernel
>   https://fossies.org/linux/misc/xorriso-1.5.4.pl02.tar.gz/xorriso-1.5.4/doc/zisofs2_format.txt?m=t
> (Thanks to all the sites which store what i write.)
> Last november a zisofs2 patch of ~200 lines enabled the then actual
> 5.10.0 release candidate to read the new format. But nearly a year of
> bitrot already devalued my readahead patch. So my local test kernel
> is the only one in the world which can read giant zisofs2 compressed
> files at high speed.

I'm sure support for the new format would be welcome as well and it
sounds like you're well-positioned to make that happen.

Glenn

