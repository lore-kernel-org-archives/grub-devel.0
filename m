Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPpMm-0006zN-HS
	for mharc-grub-devel@gnu.org; Thu, 03 Mar 2022 12:35:52 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55506)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nPpMl-0006xY-HE
 for grub-devel@gnu.org; Thu, 03 Mar 2022 12:35:51 -0500
Received: from [2607:f8b0:4864:20::f2c] (port=39509
 helo=mail-qv1-xf2c.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nPpMj-00020I-ER
 for grub-devel@gnu.org; Thu, 03 Mar 2022 12:35:51 -0500
Received: by mail-qv1-xf2c.google.com with SMTP id iv12so3211076qvb.6
 for <grub-devel@gnu.org>; Thu, 03 Mar 2022 09:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=T1Kt18hbId8x7An/pwlvHy5KcG8amuJx143NlEuFKS4=;
 b=TkoJE8B0Q2651/ApB08tzWmAXKr9Zs8U0PyfOth4vIB6D6hYMQWO1BbXSDCRfFSB+W
 r6ocYxK228xOZLxeJFEI/B8qHqR84czcXhyr/Gn9qq6/h9/WSOnxvXmYei/1iopvDluw
 ikeqmwH40q4N9JESD886eyIauakaT4/myFF/tENfwWoTUsNbN2/bqEeVYa8sQE98OXqR
 hcoe2ChIeqEJKoN6yoFt3CAQQrpTQx62hFu8FIBHQyTF++BZ+om1fe2rRkHm/LtiSA3a
 NtJnhwyzfS/q2TSc9iODQYQHctTpx2b9gaadrpNeg7b+0Pu19KJWWH/uBgsfSyKmdpsp
 /kaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=T1Kt18hbId8x7An/pwlvHy5KcG8amuJx143NlEuFKS4=;
 b=oKIrZgSEZJbvIcdk3OnNOw7Lvi5jpNpocTvWcCn6fhSDuTyHvyIfZO3MZbKcTUoxrq
 fgrNdlrPjBDLjQJYI1KsUliPTUQj55CC6H+G02ZTIjOxcVjjaBOsbGP3lZuYj5vRUQqv
 si/NG6Z5A2LSQ/9NTg0BvlndhKunhPqdYAr0SV44mjantuoJ1ZzHHXLTZWKspR5g0sGC
 mrWy5XH+y2xyrJO5f6C285rghX+GyGEKEFL12NQMIlBBLh2KKAsDQX3PEGNpXrG6QqW7
 n1CjbwWESpHUF4ZWymkLCY+0GQ96V+hqavf9bgeGyCj590LTaC/7jauVUVRkN2e+XVyI
 7PoQ==
X-Gm-Message-State: AOAM5327GE8ifeA7IqcOVNrqu1Mj5UMVCW4SfkokdtdhOmwwEkE1EvMO
 i1BXQT4TL31XyNcFkY/oblFO1tSXZQ2abg==
X-Google-Smtp-Source: ABdhPJxyW51tb/I1KneJJTicKNUn5KVK9+gldxtqVL4Y5IFjOArP+PFWhNt+Me6Mer3QIcBYjkDReA==
X-Received: by 2002:a05:6214:1c84:b0:432:6dd5:ba71 with SMTP id
 ib4-20020a0562141c8400b004326dd5ba71mr25361814qvb.109.1646328948250; 
 Thu, 03 Mar 2022 09:35:48 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 24-20020a05620a06d800b0047bc1e91c34sm1316191qky.114.2022.03.03.09.35.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Mar 2022 09:35:48 -0800 (PST)
Date: Thu, 3 Mar 2022 11:35:31 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl
Subject: Re: [PATCH v8 4/6] Drop gnulib no-abort.patch
Message-ID: <20220303113531.5843179b@crass-HP-ZBook-15-G2>
In-Reply-To: <jlgmti7q8gs.fsf@redhat.com>
References: <20220302190829.195337-1-rharwood@redhat.com>
 <20220302190829.195337-5-rharwood@redhat.com>
 <20220302182209.7244939c@crass-HP-ZBook-15-G2>
 <jlgmti7q8gs.fsf@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f2c
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2c;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2c.google.com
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
X-List-Received-Date: Thu, 03 Mar 2022 17:35:51 -0000

On Thu, 03 Mar 2022 11:58:11 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> Glenn Washburn <development@efficientek.com> writes:
> 
> > On Wed,  2 Mar 2022 14:08:27 -0500
> > Robbie Harwood <rharwood@redhat.com> wrote:
> >
> >> Originally added in db7337a3d353a817ffe9eb4a3702120527100be9, this
> >> patched out all relevant invocations of abort() in gnulib.  While it was
> >> not documented why at the time, testing suggests that there's no abort()
> >> implementation available for gnulib to use.
> >> 
> >> gnulib's position is that the use of abort() is correct here, since it
> >> happens when input violates a "shall" from POSIX.  Additionally, the
> >> code in question is probably not reachable.  Since abort() is more
> >> friendly to user-space, they prefer to make no change, so we can just
> >> carry a define instead.  (Suggested by Paul Eggert.)
> >> 
> >> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> >> ---
> >>  bootstrap.conf                              |  2 +-
> >>  conf/Makefile.extra-dist                    |  1 -
> >>  config.h.in                                 | 10 ++++++++
> >>  grub-core/lib/gnulib-patches/no-abort.patch | 26 ---------------------
> >>  4 files changed, 11 insertions(+), 28 deletions(-)
> >>  delete mode 100644 grub-core/lib/gnulib-patches/no-abort.patch
> >> 
> >> diff --git a/bootstrap.conf b/bootstrap.conf
> >> index 21a8cf15d..71acbeeb1 100644
> >> --- a/bootstrap.conf
> >> +++ b/bootstrap.conf
> >> @@ -82,7 +82,7 @@ cp -a INSTALL INSTALL.grub
> >>  bootstrap_post_import_hook () {
> >>    set -e
> >>    for patchname in fix-null-deref fix-null-state-deref fix-regcomp-uninit-token \
> >> -      fix-regexec-null-deref fix-uninit-structure fix-unused-value fix-width no-abort; do
> >> +      fix-regexec-null-deref fix-uninit-structure fix-unused-value fix-width; do
> >>      patch -d grub-core/lib/gnulib -p2 \
> >>        < "grub-core/lib/gnulib-patches/$patchname.patch"
> >>    done
> >> diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
> >> index 15a9b74e9..4ddc3c8f7 100644
> >> --- a/conf/Makefile.extra-dist
> >> +++ b/conf/Makefile.extra-dist
> >> @@ -35,7 +35,6 @@ EXTRA_DIST += grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
> >>  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-uninit-structure.patch
> >>  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-unused-value.patch
> >>  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-width.patch
> >> -EXTRA_DIST += grub-core/lib/gnulib-patches/no-abort.patch
> >>  
> >>  EXTRA_DIST += grub-core/lib/libgcrypt
> >>  EXTRA_DIST += grub-core/lib/libgcrypt-grub/mpi/generic
> >> diff --git a/config.h.in b/config.h.in
> >> index 965eaffce..209e27449 100644
> >> --- a/config.h.in
> >> +++ b/config.h.in
> >> @@ -66,6 +66,16 @@
> >>  
> >>  #  ifndef _GL_INLINE_HEADER_BEGIN
> >>  #    define _GL_ATTRIBUTE_CONST __attribute__ ((const))
> >> +
> >> +/*
> >> + * We don't have an abort() for gnulib to call in regexp.  Because gnulib is
> >> + * built as a separate object that is then linked with, it doesn't have any
> >> + * of our headers or functions around to use - so we unfortunately can't
> >> + * print anything.  Builds of emu include the system's stdlib, which includes
> >> + * a prototype for abort(), so leave this as a macro that doesn't take
> >> + * arguments.
> >> + */
> >> +#    define abort __builtin_trap
> >
> > I asked earlier if we couldn't use grub_abort for gnulib's abort and
> > Daniel referred me to subsequent patch series. I suppose this is the
> > relevant section he was thinking of, however, its still not clear to me
> > why we can't use grub_abort(). And actually looking more into it, its
> > seems to me that using grub_abort() is probably what we should do
> > because it has platform specific cleanup code. It appears that
> > __builtin_trap is target dependent[1], but I do not believe that it is
> > or can be platform dependent.
> >
> > Is the problem with grub_abort() that it provides some exit
> > guarantees[2] and we're looking for the equivalent of a machine crash?
> > That doesn't seem right to me. It is true that grub_abort calls
> > grub_exit which is platform specific. So for instance for x86_64-efi,
> > this will not call EFI boot_services->exit. Not being an EFI expert,
> > I'm not sure of the implications of that. If my suspicion is correct
> > and an abort in gnulib with this patch would not properly exit the EFI
> > app and not allow returning control to another EFI app, then I would
> > consider this patch undesirable. And I notice that other platforms have
> > special code run on grub_exit. I suspect that GCC's __builtin_trap is
> > more geared toward user-space programs and not for our use case.
> >
> > If the problem is that gnulib, as stated above, is built as a separate
> > object and then linked to GRUB, which does not have an abort symbol
> > (thus causing a link failure). Then I think the right solution is to
> > create a symbol in the GRUB kernel named abort that has the same info as
> > grub_abort.
> >
> > I have a patch I've been meaning to send which solves this problem for
> > GDB which in some cases look for symbols free() and malloc(). When
> > building the GRUB kernel add "-Wl,--defsym=abort=grub_abort" to the
> > LDFLAGS_KERNEL variable in conf/Makefile.common.
> >
> > I haven't tested this, so I'm interested in hearing why this won't work
> > or isn't a good solution. I believe this should work for user-space
> > platforms like emu because of the platform specific grub_exit(). The one
> > problem I see is that for the emu platform exit guarantees may be
> > undesirable. This this case, perhaps grub_abort() should call libc's
> > abort().
> 
> If you have a patch that makes this work, I don't have a problem with
> it.  However, I was unable to make that work in practice.

Can you provide some specifics on what problem you were running in to?
Was it a link issue at build time? platform specific? Did it build fine,
but blew up in testing? Did you try using the linker options I suggested
above?

I don't mind trying to get this to work, but I'm not sure if it'll be
soon.

I'm not convinced that the patch as is is actually the right thing to
do, and could actually be introducing a bug / undesirable behavior. I
suppose the impact is small because abort is an edge case. If we
ultimately do go with this, I think a FIXME or TODO comment should be
added saying that we should be using grub_abort() so that platform
specific cleanup code can be run.

Glenn

