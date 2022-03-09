Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nS2sQ-0005QR-Kq
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2022 15:25:42 -0500
Received: from eggs.gnu.org ([209.51.188.92]:33188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nS2sP-0005QI-62
 for grub-devel@gnu.org; Wed, 09 Mar 2022 15:25:41 -0500
Received: from [2607:f8b0:4864:20::732] (port=34584
 helo=mail-qk1-x732.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nS2sM-0007l5-TV
 for grub-devel@gnu.org; Wed, 09 Mar 2022 15:25:40 -0500
Received: by mail-qk1-x732.google.com with SMTP id 1so2166353qke.1
 for <grub-devel@gnu.org>; Wed, 09 Mar 2022 12:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=m/2Mn5LuA99Bnu9Izdebg2QbBgg1PqEpB4zOK+Q7Ehg=;
 b=4jwq1mYf8kumCBlVvEe/zR/Hr0cl6i1q5Q1AYUAf44A9QjNLmuS8kByvX57P0oUp+K
 PbX378SohPlHGCkhTqCyGtlBT/9otqZN9X3rMP3TmuD7qnS8kLBtNA6SL8FxPLJ3Ygfn
 GwS0nijORYDCV7Ivhrj8vmQ5R2RXAtP9k/iba0n9h2Nn8kmbtvTjbzGanZpbVRyDUwHp
 0Dy37o0yPC9gpjlsZvMmfeUZFVIehVZUYxGcsk6mqPr67f5T/v0pepsE0aJgfF6+r6lh
 ovV9O68T0jav5PgRD5D1/RUK7vHvlnvCCDrr0O0Qu4YlzkCWIwbIpKSsD40AV3T+mDwd
 Vf6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=m/2Mn5LuA99Bnu9Izdebg2QbBgg1PqEpB4zOK+Q7Ehg=;
 b=Au8XM/KAcbckBNyoNTZMc1EoZsQ1UxbU7zBxuMp5PoJ33GNsPUd+9c8Pef9Kv+jCuw
 pua2/mA8vVvQVjcN5cKeuka3wk3rmUlsCokq/4Dejyny3syyQLPqhKl8NqrcNjM6K/e7
 XpAoJG0arZKzFG/3wrSYYF1e9ZQv7sazA0puVuLEBJNmzgh8fN6z2BSVvv/YHPAzWck0
 kMPxL7PT9gLzKkKlPCFdznEnOfZ3aoepR1aEnesfeYNa5CCg/N/sftZJsCoYCnTy6uzp
 4KxXf2Uf54m7OXDRUI7Oo+wt8mzKZo8Oe64wLoG6lIJtkqCS/Uzury+9itVfS2cwb0Xu
 863A==
X-Gm-Message-State: AOAM532Eivla5Kt7IQEL6wn6BDSgFvaLH+Cf7/5Yygj75OxaHodegxFl
 /cFA/JlvSvsAxqKBfuTVPJ6Iyg==
X-Google-Smtp-Source: ABdhPJz1W+fIv/DaxGdkQ77p1+p79LlSWggw/zscNk8UTsPgvkMvX8CG4/8gAn7S1KxcbcQFqaZ/OQ==
X-Received: by 2002:a37:a9d3:0:b0:47d:876b:a51e with SMTP id
 s202-20020a37a9d3000000b0047d876ba51emr983932qke.476.1646857537852; 
 Wed, 09 Mar 2022 12:25:37 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 v31-20020a05622a189f00b002e077568b77sm1937628qtc.59.2022.03.09.12.25.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Mar 2022 12:25:37 -0800 (PST)
Date: Wed, 9 Mar 2022 14:25:28 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] gdb: Add malloc and free symbols to kernel.exec to
 improve gdb functionality
Message-ID: <20220309142528.6161cde6@crass-HP-ZBook-15-G2>
In-Reply-To: <20220309154957.fprzbmse3kk3ap5y@tomti.i.net-space.pl>
References: <20220303002512.10596-1-development@efficientek.com>
 <20220309154957.fprzbmse3kk3ap5y@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::732
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Wed, 09 Mar 2022 20:25:41 -0000

On Wed, 9 Mar 2022 16:49:57 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Wed, Mar 02, 2022 at 06:25:12PM -0600, Glenn Washburn wrote:
> > Add linker flags when linking kernel.exec to have malloc and free point to
> > grub_malloc and grub_free respectively. Some gdb functionality depends on
> > gdb locating the symbols "malloc" and "free", such as dynamically creating
> > strings for arguments to injected function calls. A trivial example would
> > the gdb command 'p strlen("astring")'.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> > This should have been included in the gdb patch series I recently sent,
> > although its not required by nor requires any of those patches.
> >
> > Glenn
> >
> > ---
> >  conf/Makefile.common | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/conf/Makefile.common b/conf/Makefile.common
> > index f0bb6e160a..069b428c1a 100644
> > --- a/conf/Makefile.common
> > +++ b/conf/Makefile.common
> > @@ -36,6 +36,7 @@ BUILD_CPPFLAGS += $(CPPFLAGS_DEFAULT)
> >
> >  CFLAGS_KERNEL = $(CFLAGS_PLATFORM) -ffreestanding
> >  LDFLAGS_KERNEL = $(LDFLAGS_PLATFORM) -nostdlib $(TARGET_LDFLAGS_OLDMAGIC)
> > +LDFLAGS_KERNEL += -Wl,--defsym=malloc=grub_malloc -Wl,--defsym=free=grub_free
> 
> Could not we teach gdb somehow to use grub_malloc()/grub_free() instead
> of malloc()/free()?

Considering the tons of options that GDB has, I was hoping the same
thing. Unfortunately, it appears to be hardcoded[1]. So not without
changing the source.

Glenn

[1]
https://sourceware.org/git/?p=binutils-gdb.git;a=blob;f=gdb/valops.c;hb=HEAD#l169

> 
> Daniel

