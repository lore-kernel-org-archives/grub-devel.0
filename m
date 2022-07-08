Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o9fpC-0001Vv-Ae
	for mharc-grub-devel@gnu.org; Fri, 08 Jul 2022 00:42:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39328)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o9fpA-0001Rk-BC
 for grub-devel@gnu.org; Fri, 08 Jul 2022 00:42:40 -0400
Received: from mail-vs1-xe34.google.com ([2607:f8b0:4864:20::e34]:34506)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o9fp8-0006nH-84
 for grub-devel@gnu.org; Fri, 08 Jul 2022 00:42:40 -0400
Received: by mail-vs1-xe34.google.com with SMTP id a184so11212443vsa.1
 for <grub-devel@gnu.org>; Thu, 07 Jul 2022 21:42:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Jz0p8+KsxtS4iEQQ00Miy2cQohVBKzsDyXWsJR3r+ao=;
 b=GM9MbI3kQ5wf07kUS/+nNZpKjflwAd0jxAFBgWI+n0a9svbnfAv9eG6w0LrByXQRnO
 KVB+KM3pLAVZRm9rkEuBYx2c4dRu/lR9kxTz2DySFJQoPRC9STN3vxUoFOt5PUmnSm8x
 Eqgab7lw4uLLac4QhMUUqJz7HaBG9ZdEP5sezEYp6fGk2x677qYOvSMLyp8MOWxHxeCh
 h2urDqMJYaEJ+CVHiY8wNzD9ZJ26uKV2xWMBNWRVP/1zFLlH0g/bp3tMREMwgguIxrNw
 IUI39V9YKKrsaGmcw+D7dwkOJVm7PKUhqa9LsImRZVyl2kEb850Vz22ymBBM2pqMZmhX
 +eeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Jz0p8+KsxtS4iEQQ00Miy2cQohVBKzsDyXWsJR3r+ao=;
 b=OTRJ0fUgPeQYiKo/96rCzl6zkBBKZkunkfQ6XvlzNEKrCnzuiBKVRAyg/Hnmh5a64F
 USATZzY2xAeuhp2nuuws+BFwubvp8sNtSvd1IXz9V/KJXXZVmVwr8Y8uU88n8bocN6Zh
 Mq2xt65NamQFnQ9RXHhQpmn6hSPUjpWPT5xHOoLmn0dJeeg0a8EEZlAJYKUKwA3wnv0i
 mWVL803y1EHQq5y4CF7GvEaacCctScUwALjO1LH2YRaBFj8T6XqP7ZqdZ8SeRJGy6XX5
 ZEr1sFLOg3nEh/DS+uGtSTwJakY2EuBmsPqJEeFGD6TZXYtpVT/2HFdi8kWEoq2438rM
 KMFw==
X-Gm-Message-State: AJIora+SP4BQ8C/J+HKpStDWXjpU8n5nUsqHFghx2yX30+YFH84S5GH9
 2FWb4xHdISriTaQSQ1LswPxqNA==
X-Google-Smtp-Source: AGRyM1u7/Iqv3SogD5btAudgok/2REZK9xYKLydcvqVQqcVLltu+jd9qaGitASCEGSmkKoLNxZfR/Q==
X-Received: by 2002:a67:e09e:0:b0:356:d2dc:7b5f with SMTP id
 f30-20020a67e09e000000b00356d2dc7b5fmr453753vsl.4.1657255356663; 
 Thu, 07 Jul 2022 21:42:36 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 f13-20020ab0634d000000b00382da3e16c0sm4987147uap.24.2022.07.07.21.42.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 07 Jul 2022 21:42:36 -0700 (PDT)
Date: Thu, 7 Jul 2022 23:42:31 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>, Robbie Harwood
 <rharwood@redhat.com>
Subject: Re: [PATCH v2 00/15] GDB script fixes and improvements
Message-ID: <20220707234231.69234482@crass-HP-ZBook-15-G2>
In-Reply-To: <20220705111627.vrqxglzucyxhkyqo@tomti.i.net-space.pl>
References: <cover.1652482822.git.development@efficientek.com>
 <20220705111627.vrqxglzucyxhkyqo@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e34;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe34.google.com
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
X-List-Received-Date: Fri, 08 Jul 2022 04:42:40 -0000

On Tue, 5 Jul 2022 13:16:27 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> Hi Glenn,
> 
> On Fri, May 13, 2022 at 06:12:33PM -0500, Glenn Washburn wrote:
> > There's been a lot of changes since v1. There are more fixes and more
> > features. The majority of the shell code has been moved to an external
> > file named gdb_helper.sh, instead of being inline in the GDB script. The
> > one (direct) PERL dependency in GRUB has been removed and converted to
> > shell script. Also a section on debugging is added to the developer docs.
> >
> > Glenn
> >
> > Glenn Washburn (15):
> >   gdb: Fix redirection issue in dump_module_sections
> >   gdb: Prevent wrapping when writing to .segments.tmp
> >   gdb: If no modules have been loaded, do not try to load module symbols
> >   gdb: Move runtime module loading into runtime_load_module
> >   gdb: Get correct mod variable value
> >   gdb: Do not run load_module if module has already been loaded
> >   gdb: Add functions to make loading from dynamically positioned targets
> >     easier
> >   gdb: Remove Perl dependency for GRUB GDB script
> >   gdb: If enabled, print line used to load EFI kernel symbols when using
> >     gdb_grub script
> >   gdb: Conditionally run GDB script logic for dynamically or statically
> >     positioned GRUB
> >   gdb: Only connect to remote target once when first sourced
> >   gdb: Allow user defined "onload_<modname>" command to be run when
> >     module is loaded
> >   gdb: Allow running user-defined commands at GRUB start
> >   gdb: Add ability to turn on shell tracing for gdb helper script
> >   docs: Add debugging chapter to development documentation
> >
> >  config.h.in                 |   3 +
> >  docs/grub-dev.texi          | 191 ++++++++++++++++++++++++++++++++++
> >  grub-core/Makefile.core.def |   4 +-
> >  grub-core/gdb_grub.in       | 198 ++++++++++++++++++++++++++++++++----
> >  grub-core/gdb_helper.sh.in  | 108 ++++++++++++++++++++
> >  grub-core/gmodule.pl.in     |  30 ------
> >  grub-core/kern/efi/efi.c    |   4 +-
> >  grub-core/kern/efi/init.c   |  19 +++-
> >  include/grub/efi/efi.h      |   2 +-
> >  9 files changed, 501 insertions(+), 58 deletions(-)
> >  create mode 100644 grub-core/gdb_helper.sh.in
> >  delete mode 100644 grub-core/gmodule.pl.in
> 
> This is great improvement. However, after looking at the list of changed
> files it seems to me it should be rebased. May I ask you to do that?
> Sorry for the inconvenience.

A rangediff of this series against the rebased commits shows nothing
has changed. Confirming rangediff, only docs/grub-dev.texi has been
changed in master since this series was sent and those changes are all
after the changes in this series. So there's no reason to send an
updated series as it would just be the exact same patch files.

Glenn

> 
> Daniel

