Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n9wVy-0007YO-JM
	for mharc-grub-devel@gnu.org; Tue, 18 Jan 2022 16:59:43 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37428)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n9wVw-0007Wy-0k
 for grub-devel@gnu.org; Tue, 18 Jan 2022 16:59:40 -0500
Received: from [2607:f8b0:4864:20::102b] (port=37844
 helo=mail-pj1-x102b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n9wVl-0007a3-9O
 for grub-devel@gnu.org; Tue, 18 Jan 2022 16:59:34 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 z17-20020a17090ab11100b001b4d8817e04so3286661pjq.2
 for <grub-devel@gnu.org>; Tue, 18 Jan 2022 13:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Uv1SZVWjON4PBa/hBm7j1Bf0MHEzA5goFgNHCvN7zrk=;
 b=oe65EOJre2vVQLjz/8kTDd+ptlq8TE7fA+CE+SufXeXzFYKjGzStf6QX3nNT2LFTXM
 gR5S6qu+pB4hsp6n0TbsT3Vls4UVbfzdpQUoEF/S54rpmeX03VyArM7z6x0R3PxW8d87
 fM2KEk4o+JhIzcGsZoJk28PS3oeP39yYCstrF3u3Z2PQeNjnAAe7H35t+vrvGZf0pfDC
 0SKfuB99iqyt+3rwfJQUKdS5TraUYk6zQ8rk/XjOkfhQoPsKzrFvmjhGMSrfPhMf2CgL
 /DCQFKMiCgMjnEVIbjxQPidHXlNFoTEsiEukxFWSbvFipe/fAS306K0jv4H+OlsHl9RP
 jEXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Uv1SZVWjON4PBa/hBm7j1Bf0MHEzA5goFgNHCvN7zrk=;
 b=Ij9t68vqTPqw7Tzk2Dqr8ghQEbl07mY7ZotBPoQaIHnZFkK/I0J83+jmaENcAFhWMp
 +aZ5etKyDcgb9Y7qPAvEGMt2HDZmX3Vt9CAeRG5Lmx67hUVivK6butDWV8VNVdy/P10w
 o0UszeCEWQXnlbtz0WSaQvmLfet0A2xFR8Ao2EjlEdgHaUEKB+V8KSLJ8eO1XM6doRfZ
 vwiXtZZrRj7yxGSMfOnf9qFDVjxHqguLnLd4dCndfQ2M9DQ+Wm3S+CzQ+krpFhqRfIIF
 IMDywmJ03VFFzOg8L4+HSi5cesdHGeXhuxPsyMOfYIKcbE66pHbcHEww72z5KtUPyss3
 a0pw==
X-Gm-Message-State: AOAM531aNm3KDVOQ6eLmaSc/hEB2EQXQGLv+/bQOpPh08Q2aP9ofayMt
 igQ50SpZccIMKGRO2nLeTWGZnQ==
X-Google-Smtp-Source: ABdhPJxB46eCrKtIsanGtBwbW+6V8LyUp3gH9KADv6oteTesRYW/2H/KAns+ahtQUBzT1bqYACVWFw==
X-Received: by 2002:a17:902:7fc8:b0:14a:e403:2f18 with SMTP id
 t8-20020a1709027fc800b0014ae4032f18mr3337164plb.45.1642543159824; 
 Tue, 18 Jan 2022 13:59:19 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id q14sm3607704pjp.49.2022.01.18.13.59.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Jan 2022 13:59:19 -0800 (PST)
Date: Tue, 18 Jan 2022 15:57:01 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Correct sorting of kernel names containing '_'
Message-ID: <20220118155701.3e0ed255@crass-HP-ZBook-15-G2>
In-Reply-To: <jlgbl093p2l.fsf@redhat.com>
References: <20220118172943.9903-1-rharwood@redhat.com>
 <jlgbl093p2l.fsf@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::102b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=development@efficientek.com; helo=mail-pj1-x102b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 18 Jan 2022 21:59:41 -0000

On Tue, 18 Jan 2022 12:56:34 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> Robbie Harwood <rharwood@redhat.com> writes:
> 
> > sort(1) from GNU coreutils does not treat underscore as part of a
> > version number for `sort -V.  This causes misorderings on x86_64, where
> > e.g. kernel-core-3.17.6-300.11.fc21.x86_64 will incorrectly sort
> > *before* kernel-core-3.17.6-300.fc21.x86_64.
> >
> > To cope with this behavior, replace underscores with dashes in order to
> > approximate their intended meaning as version component separators.
> >
> > Fixes: https://savannah.gnu.org/bugs/?42844
> > Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> > ---
> >  util/grub-mkconfig_lib.in | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
> > index 301d1ac22..23d41475f 100644
> > --- a/util/grub-mkconfig_lib.in
> > +++ b/util/grub-mkconfig_lib.in
> > @@ -243,8 +243,8 @@ version_test_numeric ()
> >  
> >  version_test_gt ()
> >  {
> > -  version_test_gt_a="`echo "$1" | sed -e "s/[^-]*-//"`"
> > -  version_test_gt_b="`echo "$2" | sed -e "s/[^-]*-//"`"
> > +  version_test_gt_a="`echo "$1" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> > +  version_test_gt_b="`echo "$2" | sed -e "s/[^-]*-//" -e "s/_/-/g"`"
> >    version_test_gt_cmp=gt
> >    if [ "x$version_test_gt_b" = "x" ] ; then
> >      return 0
> > -- 
> > 2.34.1
> 
> Before yinz bikeshed this into the ground, here are some other
> approaches I considered:

Let the bikeshedding begin! Just kidding :)
This seems like a simple solution. Not being in the weeds on this, can
you comment on the short coming of changing the '_' to '-'? Are there
any known version string formats where this would be worse? At the
moment, it seems like a good incremental solution.

> 
> - Use a C program to invoke librpm.  This has the advantage of being
>   already written - it's what we currently do downstream:
>   https://github.com/rhboot/grub2/commit/81e155df39c9fbc97803cf9032f4138f5d9a0310
>   I dislike the approach regardless because it's heavyweight and doesn't
>   generalize to non-RPM distros (especially since e.g. Debian can
>   install a /usr/bin/rpm & co.).  But it is "more correct", so if you
>   want to merge that instead, there's the patch :)

Agreed, not a fan of this approach.

> - Invoke rpmdev-vercmp if available.  Problem here is that it may not be
>   (it's not part of the rpm package itself on Fedora, but rather
>   rpmdev-tools), and again, won't generalize to non-RPM distros.

I like this as a supplement to this patch. I'm thinking first identify
the distro (using /etc/os-release?), if known RPM distro look for
rpmdev-vercmp, else look for dpkg (to use dpkg --compare-versions), and
if neither is found fall back to this approach. This could be extended
to other package manager compare logic as desired.

> - Strip out any dot-delimited section that contains non-numerics.  This
>   has also been written and is the attached solution to
>   https://savannah.gnu.org/bugs/?42844 - but since it hasn't been merged
>   in the six years since posting, I have to assume it's been rejected.
>   It also would not correctly handle the case of
>   e.g. kernel-core-2.6.32-1_test2.x86_64 vs kernel-core-2.6.32-1.x86_64

This patch actually removes the last part of the version string
starting with the first dot segment whose first character is
non-numeric. Regardless, this doesn't seem like a great approach.

> - Strip underscore entirely, either with sed or tr.  This has the same
>   problem as the previous one in my mind - underscore is intended as a
>   separator, and this causes it to not be treated as one.

Agreed.

> - Ignore the sorting problem and keep the status quo as it is in
>   upstream.  Attractive, but my bugzilla mailbox has plenty of angry
>   people in it already :)

I think at a minimum this patch seems like a step in the right
direction. It would be nice to have it accompanied by my suggestions
above, but also recognize its a non-insignificant amount of effort.

Glenn

