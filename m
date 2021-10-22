Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1me242-0000eY-Dv
	for mharc-grub-devel@gnu.org; Fri, 22 Oct 2021 17:26:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38746)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1me23z-0000dG-JW
 for grub-devel@gnu.org; Fri, 22 Oct 2021 17:26:57 -0400
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e]:34339)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1me23x-0000sg-J3
 for grub-devel@gnu.org; Fri, 22 Oct 2021 17:26:55 -0400
Received: by mail-qk1-x72e.google.com with SMTP id g20so6019817qka.1
 for <grub-devel@gnu.org>; Fri, 22 Oct 2021 14:26:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=CIUfYhFitCLIoCds6MHDWitmFelK245tqt9+ztVJh2g=;
 b=paLydHl6bhIbRTO4E1PJXv8cw/viRf1EqoTjhU9Y5Bsbz2HKVX5pbjZn2mTYK+6lny
 cPmXs3gB85hRq9PNyGxR5dU7fw+8La76CRmHfR3Ue97bDMeA/OaXGoldLl8BMrXOcWnr
 b3sU0XtWDXlQZySkJ7C91Ee2EZ6vRbY99C+zZ/NN4Vs9iFVCy111SV5YyfLCpMLBFd1s
 ehphNeOMdXzEx99KupWhyXj1mQ6fhaSzD3Dc3OdQ9zQeRiqb2jAnehG5OCS/g5UgeO/f
 7pP6CvEluU6osdx0HAu1Ak3HNXdcmCm3RvPqhppGcxsL72aDG3hkqQZjNuvFM9tBhk35
 +SnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=CIUfYhFitCLIoCds6MHDWitmFelK245tqt9+ztVJh2g=;
 b=06fQn0DnURQ00nl6nkLNMv/bDzCVhTjR/antU/pFpyY7jVAX8bJGlFzMjuvX9hBa9h
 H4a+OSUlVkCnX9AojnPv5fAr1SIsE1dPIRxUThcVrdJslQMgPM2u/EGTZG+RGlJjkD+S
 UzTzlHbrIx9YJ2Wq+MWcO1vnTV9R8VEuKp8GF9dY/1HttfhCMGaUQ9BBxhi7jkFXcKPy
 aJ10YlFPg/9s1g/659vGA051jREg6ohcOjbVBMVgM3Wj4GaBIhmfOhCjkKhz3Kha3GBH
 TEPybvo2eXo9e/fow1IUtVbY5vxc4TKZjDtrAHhV3Z10mpnbjXEOqB3EhOrv5pPhbTtG
 kUJQ==
X-Gm-Message-State: AOAM530V4gMSQhgXtKWyRpLEDOryo/PmE0/fKlfVTLae2tqBU+UFqHrp
 whfrKHvJfm4roGVmUVomZza9szkexUbeyQ==
X-Google-Smtp-Source: ABdhPJxQ5zvUVoI0dEjn/qXW+4fwlcshgb7EKfnj+k69sgjNZ/nr2YCZqwg8Iidu+cv7XHT/1mjphQ==
X-Received: by 2002:a05:620a:4153:: with SMTP id
 k19mr2082819qko.246.1634938011719; 
 Fri, 22 Oct 2021 14:26:51 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id b8sm4677504qtr.82.2021.10.22.14.26.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 22 Oct 2021 14:26:51 -0700 (PDT)
Date: Fri, 22 Oct 2021 16:26:41 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] bootstrap: When a commit hash is specified, do a
 shallow fetch if possible
Message-ID: <20211022162641.2826c075@crass-HP-ZBook-15-G2>
In-Reply-To: <20211022164415.lsh3f4v3yofxcmqf@tomti.i.net-space.pl>
References: <20211021174919.895813-1-development@efficientek.com>
 <20211022164415.lsh3f4v3yofxcmqf@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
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
X-List-Received-Date: Fri, 22 Oct 2021 21:26:57 -0000

On Fri, 22 Oct 2021 18:44:15 +0200
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Thu, Oct 21, 2021 at 12:49:19PM -0500, Glenn Washburn wrote:
> > The gnulib sources are large but more importantly have lots of changes. So
> > initial checkout of the repository can take a long time when network or
> > cpu resources are limited. The later is especially acute in a non-KVM QEMU
> > virtual machine (which can take 40+ minutes compared to <30 seconds with
> > this change[1]). The problem is specific to how GRUB uses gnulib, which is
> > by pegging the desired checkout to a specific git revision. In this case,
> > git can not do a shallow clone by using the --depth option because git does
> > not know ahead of time how deep the revision is from the tip. So git must
> > clone the whole repository.
> >
> > However, there is an alternate method that requires support from the git
> > server[2], namely by asking for a specific commit on fetch. Refactor to use
> > fetch and fallback to fetching the entire repository if fetching by commit
> > hash fails.
> >
> > Currently the git server hosting the official gnulib git repository does not
> > support fetch by commit hash[3]. However, there are mirrors which do support
> > this[4], and can be specified by setting the $GNULIB_URL.

This paragraph is now out of date, the git server configuration change
happened much more quickly than I expected. So before committing it
should be removed along with the last two references.

> >
> > [1] https://savannah.nongnu.org/support/index.php?110553#comment1
> > [2] https://stackoverflow.com/a/3489576/2108011
> > [3] https://savannah.nongnu.org/support/index.php?110553
> > [4] https://github.com/coreutils/gnulib
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  bootstrap | 16 ++++++++++++++--
> >  1 file changed, 14 insertions(+), 2 deletions(-)
> >
> > diff --git a/bootstrap b/bootstrap
> > index 5b08e7e2d..914f911f8 100755
> > --- a/bootstrap
> > +++ b/bootstrap
> > @@ -665,9 +665,21 @@ if $use_gnulib; then
> >        shallow=
> >        if test -z "$GNULIB_REVISION"; then
> >          git clone -h 2>&1 | grep -- --depth > /dev/null && shallow='--depth 2'
> > +        git clone $shallow ${GNULIB_URL:-$default_gnulib_url} "$gnulib_path" \
> > +          || cleanup_gnulib
> > +      else
> > +        git fetch -h 2>&1 | grep -- --depth > /dev/null && shallow='--depth 2'
> > +        mkdir -p "$gnulib_path"
> > +        git -C "$gnulib_path" init
> > +        git -C "$gnulib_path" remote add origin ${GNULIB_URL:-$default_gnulib_url}
> > +        # Can not do a shallow fetch if fetch by commit hash fails because we
> > +        # do not know how the to go to get to $GNULIB_REVISION, so we must get
> > +        # all commits.
> > +        git -C "$gnulib_path" fetch $shallow origin "$GNULIB_REVISION" \
> > +          || git -C "$gnulib_path" fetch origin \
> > +          || cleanup_gnulib
> > +        git -C "$gnulib_path" reset --hard FETCH_HEAD
> 
> Is this hunk from gnulib upstream? If not I would prefer if you upstream
> it into gnulib. We should avoid custom patches for imported code as much
> as possible.

I agree in general. As mentioned in a follow up reply to this patch, I
did submit the patch upstream[1]. The only difference is the commit
message. It has not been responded to yet. However, even once accepted
upstream we'll have to cherry-pick it to the GRUB repo. Are you
thinking we'd need to get all changes to bootstrap at that time? It
doesn't look like there's anything that would be that useful (except
maybe using the https repo url). I'm curious how you'd like to handle
this.

I don't think the issue of a custom patch in this instance is a problem
though. Bootstrap very rarely changes, even in upstream (<10 changes in
the last 2 years). So there I'm not concerned about having to maintain
a lot of custom patches on top of it (like the situation of many
distros vis-a-vis GRUB). So I think if its not accepted upstream (I
don't see why it wouldn't be), I think we should use in GRUB because it
provides significant reduction in bandwith and a drastic reduction in
time to checkout on a qemu VM (but also significant not on a VM, 5min
vs 1min) depending on the CPU resources available. This is especially
useful for a CI/testing system that is frequently run.

I'm fine with waiting a few weeks and see what happens upstream.

Glenn

[1] https://lists.gnu.org/archive/html/bug-gnulib/2021-10/msg00052.html

