Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPZF5-000374-Pl
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2022 19:22:51 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35180)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nPZF3-00036t-U5
 for grub-devel@gnu.org; Wed, 02 Mar 2022 19:22:49 -0500
Received: from [2607:f8b0:4864:20::f35] (port=40775
 helo=mail-qv1-xf35.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nPZEy-0004fH-C8
 for grub-devel@gnu.org; Wed, 02 Mar 2022 19:22:48 -0500
Received: by mail-qv1-xf35.google.com with SMTP id gm1so2895553qvb.7
 for <grub-devel@gnu.org>; Wed, 02 Mar 2022 16:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=r27xkZ5b8kyRniz3PGB55fV8nhZvWDmn1Q5ry5k7tSI=;
 b=ocyhuWfx8N3wHT4ytSTug4nS01RDpq5UNkSvzKp/hBjWK2Ts94EsERW+cv8s85dcDK
 dxRHseuGcZf3yVh/6m8GLCEZgpYlPVEyLgavlQAiAkO/8i/8FZ+iP0etNEBRCI4ud/cp
 tCIdQ+VuIc3oN0btRmta/6kQU0bwV8yhwTf9qjl15DPaZFg9AhXJlmUv0FRg0Flsze/g
 Y2fMg/YoK3BWJPtW91s4kv+7lt++d9zuGIyoULPeq7g7otMB4tVaoQWwF2rCuY5fuZZ0
 Ja/IHgCTlXQYVEMvwU2D+LMEqQ+xAag+eTzJ60bqLqzM7GVyCQEKPlQLbt2VH/WZOPlV
 A36A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=r27xkZ5b8kyRniz3PGB55fV8nhZvWDmn1Q5ry5k7tSI=;
 b=18Ix01ocyS8g7U2VUPWl42wc2vNd+rnocR3CfYhQ4LSaNer3C5B0bEg6jfgU15LYRK
 EYuLQfIMedErFKBt+Rl70937dPs4chhveqf2KHcCgMv1X0iLAPi3hwZFcXItV/x7Ps3X
 IganGJemQkfkNd5Xhbu/EYRPKlwtFHblEX2RYmXYGnWwiZKIzxyF/SdMJtwFAQNodsfs
 2Dodhys3YytIPSs56vzRwNBsV5cxzH2xMxb6Mfv2wrTmTIJwDVddQIbgx7PeDttyh41t
 ytWBNxuLsIcaGpoJetFUIHmvRLX982frY12MaYV/MrlEKQjKhNdirAixnVK2Us3/U1fi
 sE/w==
X-Gm-Message-State: AOAM5306H2vXxEmKif9pjolDnBdKsiypcr2HOpDQgSQJPDw7KYN4YrLV
 nNDho1Dq7w0uZbJRc2/t//OpEg==
X-Google-Smtp-Source: ABdhPJyZXHat56Td4jExWGFFC0f/gJmUtzuB0DgXAmu+Pyn3rNhylMogpH4aZMcf10qchaVrLk55pw==
X-Received: by 2002:ad4:4e6d:0:b0:432:e48b:1636 with SMTP id
 ec13-20020ad44e6d000000b00432e48b1636mr16626261qvb.49.1646266955914; 
 Wed, 02 Mar 2022 16:22:35 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 o21-20020ac85a55000000b002d7847160c0sm346116qta.82.2022.03.02.16.22.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Mar 2022 16:22:35 -0800 (PST)
Date: Wed, 2 Mar 2022 18:22:09 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl
Subject: Re: [PATCH v8 4/6] Drop gnulib no-abort.patch
Message-ID: <20220302182209.7244939c@crass-HP-ZBook-15-G2>
In-Reply-To: <20220302190829.195337-5-rharwood@redhat.com>
References: <20220302190829.195337-1-rharwood@redhat.com>
 <20220302190829.195337-5-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f35
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf35.google.com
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
X-List-Received-Date: Thu, 03 Mar 2022 00:22:50 -0000

On Wed,  2 Mar 2022 14:08:27 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> Originally added in db7337a3d353a817ffe9eb4a3702120527100be9, this
> patched out all relevant invocations of abort() in gnulib.  While it was
> not documented why at the time, testing suggests that there's no abort()
> implementation available for gnulib to use.
> 
> gnulib's position is that the use of abort() is correct here, since it
> happens when input violates a "shall" from POSIX.  Additionally, the
> code in question is probably not reachable.  Since abort() is more
> friendly to user-space, they prefer to make no change, so we can just
> carry a define instead.  (Suggested by Paul Eggert.)
> 
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  bootstrap.conf                              |  2 +-
>  conf/Makefile.extra-dist                    |  1 -
>  config.h.in                                 | 10 ++++++++
>  grub-core/lib/gnulib-patches/no-abort.patch | 26 ---------------------
>  4 files changed, 11 insertions(+), 28 deletions(-)
>  delete mode 100644 grub-core/lib/gnulib-patches/no-abort.patch
> 
> diff --git a/bootstrap.conf b/bootstrap.conf
> index 21a8cf15d..71acbeeb1 100644
> --- a/bootstrap.conf
> +++ b/bootstrap.conf
> @@ -82,7 +82,7 @@ cp -a INSTALL INSTALL.grub
>  bootstrap_post_import_hook () {
>    set -e
>    for patchname in fix-null-deref fix-null-state-deref fix-regcomp-uninit-token \
> -      fix-regexec-null-deref fix-uninit-structure fix-unused-value fix-width no-abort; do
> +      fix-regexec-null-deref fix-uninit-structure fix-unused-value fix-width; do
>      patch -d grub-core/lib/gnulib -p2 \
>        < "grub-core/lib/gnulib-patches/$patchname.patch"
>    done
> diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
> index 15a9b74e9..4ddc3c8f7 100644
> --- a/conf/Makefile.extra-dist
> +++ b/conf/Makefile.extra-dist
> @@ -35,7 +35,6 @@ EXTRA_DIST += grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
>  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-uninit-structure.patch
>  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-unused-value.patch
>  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-width.patch
> -EXTRA_DIST += grub-core/lib/gnulib-patches/no-abort.patch
>  
>  EXTRA_DIST += grub-core/lib/libgcrypt
>  EXTRA_DIST += grub-core/lib/libgcrypt-grub/mpi/generic
> diff --git a/config.h.in b/config.h.in
> index 965eaffce..209e27449 100644
> --- a/config.h.in
> +++ b/config.h.in
> @@ -66,6 +66,16 @@
>  
>  #  ifndef _GL_INLINE_HEADER_BEGIN
>  #    define _GL_ATTRIBUTE_CONST __attribute__ ((const))
> +
> +/*
> + * We don't have an abort() for gnulib to call in regexp.  Because gnulib is
> + * built as a separate object that is then linked with, it doesn't have any
> + * of our headers or functions around to use - so we unfortunately can't
> + * print anything.  Builds of emu include the system's stdlib, which includes
> + * a prototype for abort(), so leave this as a macro that doesn't take
> + * arguments.
> + */
> +#    define abort __builtin_trap

I asked earlier if we couldn't use grub_abort for gnulib's abort and
Daniel referred me to subsequent patch series. I suppose this is the
relevant section he was thinking of, however, its still not clear to me
why we can't use grub_abort(). And actually looking more into it, its
seems to me that using grub_abort() is probably what we should do
because it has platform specific cleanup code. It appears that
__builtin_trap is target dependent[1], but I do not believe that it is
or can be platform dependent.

Is the problem with grub_abort() that it provides some exit
guarantees[2] and we're looking for the equivalent of a machine crash?
That doesn't seem right to me. It is true that grub_abort calls
grub_exit which is platform specific. So for instance for x86_64-efi,
this will not call EFI boot_services->exit. Not being an EFI expert,
I'm not sure of the implications of that. If my suspicion is correct
and an abort in gnulib with this patch would not properly exit the EFI
app and not allow returning control to another EFI app, then I would
consider this patch undesirable. And I notice that other platforms have
special code run on grub_exit. I suspect that GCC's __builtin_trap is
more geared toward user-space programs and not for our use case.

If the problem is that gnulib, as stated above, is built as a separate
object and then linked to GRUB, which does not have an abort symbol
(thus causing a link failure). Then I think the right solution is to
create a symbol in the GRUB kernel named abort that has the same info as
grub_abort.

I have a patch I've been meaning to send which solves this problem for
GDB which in some cases look for symbols free() and malloc(). When
building the GRUB kernel add "-Wl,--defsym=abort=grub_abort" to the
LDFLAGS_KERNEL variable in conf/Makefile.common.

I haven't tested this, so I'm interested in hearing why this won't work
or isn't a good solution. I believe this should work for user-space
platforms like emu because of the platform specific grub_exit(). The one
problem I see is that for the emu platform exit guarantees may be
undesirable. This this case, perhaps grub_abort() should call libc's
abort().

Glenn

[1]
https://gcc.gnu.org/onlinedocs/gcc/Other-Builtins.html#index-_005f_005fbuiltin_005ftrap
[2] https://stackoverflow.com/a/35734843/2108011

>  #  endif /* !_GL_INLINE_HEADER_BEGIN */
>  
>  #endif
> diff --git a/grub-core/lib/gnulib-patches/no-abort.patch b/grub-core/lib/gnulib-patches/no-abort.patch
> deleted file mode 100644
> index e469c4762..000000000
> --- a/grub-core/lib/gnulib-patches/no-abort.patch
> +++ /dev/null
> @@ -1,26 +0,0 @@
> -diff --git a/lib/regcomp.c b/lib/regcomp.c
> -index cc85f35ac..de45ebb5c 100644
> ---- a/lib/regcomp.c
> -+++ b/lib/regcomp.c
> -@@ -528,9 +528,9 @@ regerror (int errcode, const regex_t *__restrict preg, char *__restrict errbuf,
> -        to this routine.  If we are given anything else, or if other regex
> -        code generates an invalid error code, then the program has a bug.
> -        Dump core so we can fix it.  */
> --    abort ();
> --
> --  msg = gettext (__re_error_msgid + __re_error_msgid_idx[errcode]);
> -+    msg = gettext ("unknown regexp error");
> -+  else
> -+    msg = gettext (__re_error_msgid + __re_error_msgid_idx[errcode]);
> - 
> -   msg_size = strlen (msg) + 1; /* Includes the null.  */
> - 
> -@@ -1136,7 +1136,7 @@ optimize_utf8 (re_dfa_t *dfa)
> - 	}
> - 	break;
> -       default:
> --	abort ();
> -+	break;
> -       }
> - 
> -   if (mb_chars || has_period)

