Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nPTOQ-0006bL-52
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2022 13:08:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58832)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nPTOM-0006YA-B3
 for grub-devel@gnu.org; Wed, 02 Mar 2022 13:08:02 -0500
Received: from [2607:f8b0:4864:20::82e] (port=34556
 helo=mail-qt1-x82e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nPTOI-0007d0-Qz
 for grub-devel@gnu.org; Wed, 02 Mar 2022 13:08:01 -0500
Received: by mail-qt1-x82e.google.com with SMTP id c4so2409125qtx.1
 for <grub-devel@gnu.org>; Wed, 02 Mar 2022 10:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=EfztXVVjai7ZyrS1RpvXLxhOb7ZGEPjpWEOIcW666yY=;
 b=CYBvc3oAz3YnZ7i9miFJnLrzv20JfzpBxvRRCpTkiO69QPLNF04h1kRTo9iHk4nrPR
 3c4YcRmdhaibMw12FSlf1xOrEY90DHpk3HDHEJOoLQIA7MLsgBKN/GfyeUaTYNOv/tPh
 j8V99SMXNjKqVXOLmwH36gjstuXuyMtzxpphwFYgLB/YwwK+EyjDpagUwVP1/Ym+qQX2
 lpuLAw8PIvyXb4SVnzdmlCyHWPJS/1MZuttBY7hYOrX10TlJNZmxVHfx8alZXmMEMLhf
 0tdJdjJdUjTrVgy07ks84imGRdLjWfitofhxV505H0cGcFVcrSgb7325FFIFXv5T+HZ8
 jwsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=EfztXVVjai7ZyrS1RpvXLxhOb7ZGEPjpWEOIcW666yY=;
 b=0UH9Gmhb7d6+N5KeVJITYVaC5v1TpDttu6pdhLwLkH941mL0wAwtPhP1gMGY1OM/JJ
 frZacVFKnYFUp5QKjSbIDbu79JBWDJjOG0Bhr+v36bf5+Lvlz9r1/Unu8nZPtkvphmBM
 WorZE7mccy2CfY2mLT182DVCmj0p4kAdEUwsu7u5VZSTD6SQOhUVyTZcEZWi7xiiqaih
 FtHX7bxTJUvKfrBOEOr5FKUWu1toZaQE9yDi0W/wrLPNjvBq3NGMtQrosf18U+5CjVT0
 JSS5wONYw2POUIDXv8l3QIXCy9ldk7X8/05MXY9X+IDX/10LpHkMWIGD6f87nzNShbHZ
 S5Jg==
X-Gm-Message-State: AOAM533BRYYLYJJCiLVCYI2sKIg2gl1g8VmzxzIVSkjkF/c+KqlnozDa
 5TQpvMSLMehyNuib+TR3jM7p6g==
X-Google-Smtp-Source: ABdhPJxOsB1+V/2kC/GIHIaaa5F+pdXPkxd1MePiHqOrxxCySP8B4L/j2nNqajxinYw3EfKkrmn9cg==
X-Received: by 2002:a05:622a:1055:b0:2de:3ea:f2ad with SMTP id
 f21-20020a05622a105500b002de03eaf2admr24971440qte.327.1646244476800; 
 Wed, 02 Mar 2022 10:07:56 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 x12-20020a05620a14ac00b0060deaee7a21sm8501166qkj.51.2022.03.02.10.07.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Mar 2022 10:07:56 -0800 (PST)
Date: Wed, 2 Mar 2022 12:07:33 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Robbie Harwood
 <rharwood@redhat.com>
Subject: Re: [PATCH v6 4/5] Drop gnulib no-abort.patch
Message-ID: <20220302120733.036b5c79@crass-HP-ZBook-15-G2>
In-Reply-To: <20220302170011.ox3srdpiv3utvzw5@tomti.i.net-space.pl>
References: <20220224183720.1016021-1-rharwood@redhat.com>
 <20220224183720.1016021-5-rharwood@redhat.com>
 <20220302170011.ox3srdpiv3utvzw5@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82e;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82e.google.com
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
X-List-Received-Date: Wed, 02 Mar 2022 18:08:02 -0000

On Wed, 2 Mar 2022 18:00:11 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, Feb 24, 2022 at 01:37:19PM -0500, Robbie Harwood wrote:
> > Originally added in db7337a3d353a817ffe9eb4a3702120527100be9, this
> > patched out all relevant invocations of abort() in gnulib.  While it was
> > not documented why at the time, testing suggests that there's no abort()
> > implementation available for gnulib to use.
> >
> > gnulib's position is that the use of abort() is correct here, since it
> > happens when input violates a "shall" from POSIX.  Additionally, the
> > code in question is probably not reachable.  Since abort() is more
> > friendly to user-space, they prefer to make no change, so we can just
> > carry a define instead.  (Suggested by Paul Eggert.)
> >
> > Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> > ---
> >  bootstrap.conf                              |  2 +-
> >  conf/Makefile.extra-dist                    |  1 -
> >  config.h.in                                 |  3 +++
> >  grub-core/lib/gnulib-patches/no-abort.patch | 26 ---------------------
> >  4 files changed, 4 insertions(+), 28 deletions(-)
> >  delete mode 100644 grub-core/lib/gnulib-patches/no-abort.patch
> >
> > diff --git a/bootstrap.conf b/bootstrap.conf
> > index 21a8cf15d..71acbeeb1 100644
> > --- a/bootstrap.conf
> > +++ b/bootstrap.conf
> > @@ -82,7 +82,7 @@ cp -a INSTALL INSTALL.grub
> >  bootstrap_post_import_hook () {
> >    set -e
> >    for patchname in fix-null-deref fix-null-state-deref fix-regcomp-uninit-token \
> > -      fix-regexec-null-deref fix-uninit-structure fix-unused-value fix-width no-abort; do
> > +      fix-regexec-null-deref fix-uninit-structure fix-unused-value fix-width; do
> >      patch -d grub-core/lib/gnulib -p2 \
> >        < "grub-core/lib/gnulib-patches/$patchname.patch"
> >    done
> > diff --git a/conf/Makefile.extra-dist b/conf/Makefile.extra-dist
> > index 15a9b74e9..4ddc3c8f7 100644
> > --- a/conf/Makefile.extra-dist
> > +++ b/conf/Makefile.extra-dist
> > @@ -35,7 +35,6 @@ EXTRA_DIST += grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
> >  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-uninit-structure.patch
> >  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-unused-value.patch
> >  EXTRA_DIST += grub-core/lib/gnulib-patches/fix-width.patch
> > -EXTRA_DIST += grub-core/lib/gnulib-patches/no-abort.patch
> >
> >  EXTRA_DIST += grub-core/lib/libgcrypt
> >  EXTRA_DIST += grub-core/lib/libgcrypt-grub/mpi/generic
> > diff --git a/config.h.in b/config.h.in
> > index 965eaffce..a1f2b63e6 100644
> > --- a/config.h.in
> > +++ b/config.h.in
> > @@ -66,6 +66,9 @@
> >
> >  #  ifndef _GL_INLINE_HEADER_BEGIN
> >  #    define _GL_ATTRIBUTE_CONST __attribute__ ((const))
> > +
> > +/* We don't have an abort() for gnulib to call in regexp. */
> > +#    define abort __builtin_unreachable
> 
> There are more abort() calls in the gnulib than just regexp one. So,
> I think this definition is wrong. IMO we should print an error message
> if possible and jump into endless loop or use __builtin_trap() to safely
> reboot the machine.

Is it naive to think we can use grub_abort()?

Glenn

