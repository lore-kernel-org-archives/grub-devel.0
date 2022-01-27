Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nCuzJ-0003Jy-LM
	for mharc-grub-devel@gnu.org; Wed, 26 Jan 2022 21:58:17 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37752)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nCuzH-0003Jm-QB
 for grub-devel@gnu.org; Wed, 26 Jan 2022 21:58:15 -0500
Received: from [2607:f8b0:4864:20::534] (port=39526
 helo=mail-pg1-x534.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nCuzF-0001uK-Q2
 for grub-devel@gnu.org; Wed, 26 Jan 2022 21:58:15 -0500
Received: by mail-pg1-x534.google.com with SMTP id j10so1044752pgc.6
 for <grub-devel@gnu.org>; Wed, 26 Jan 2022 18:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=spvN9f/R17eYqSpsivpyNz4bCXfrAlcwRWbg5rs5N8s=;
 b=uJ1mnwQwnJaBO7TweYyreRNhvfe+6q1iTgSkKLIJNmIIuMiwyfUaRf5BLjJzPFZ9zc
 VbimAdCQ/r4MspVzNt9DXHEC7W/AvIVbFJd91g8FukTZRYfgybUszptlwuNUuNX9BmLp
 s2k6XDO34trKlZoWA7KlHad/PG9wtHFZwOoRXi3QcExIPgvV5BG96fuWNO/a5GMc8157
 HBuCz0Gyl0JH9LFYKaXrFimeyFDOIfyCvOzszRX6RTKHSEU2NCIzVR7NpoJ9s6G/uaaf
 pGHRvxFHsfbbH9nR561YOkPqu0+QbZg4xksfbNFPAUM3fpYggkYVfqzvYvWHAW1tKAgL
 CdOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=spvN9f/R17eYqSpsivpyNz4bCXfrAlcwRWbg5rs5N8s=;
 b=2IWEwAtIvvYfzaTmqTj2TCZpBUP3Pox1M3Njzs0QZ76NKwFM8KxMMrM/Kbkvj4WYFz
 A7PmCiRes2t99KxuX5rmYZIXrWUk4FhVcbeM6rqI84NmeQSZtTV7goWTOF8Ibd392bGN
 mF/VhbHkVVmOrGqwMzZIRUaFHB/EU73ZqMfQup/kvNVKnfMPO4LorpkXGk8Fq9JV6Hiz
 FN1vfAwf0+nM1SYEGO9RnMc8wB39ddycR4Mv7B+CcsN1sq4eFla0pH7w+EiIVHU1nU+B
 wLMo7BXXXXbbbyPYV87V3cqBRixJtU4W1tAhsN6/ENMeerrNWqICLP9Jcey7QnrS9UqM
 iAow==
X-Gm-Message-State: AOAM531InfTNoA314QOV4DH34J5Yewlhsiap8kbWWgIexyYTxL7tAt7q
 x51mnfutJX/NBdzpdpN71+w4yKVh4rxejA==
X-Google-Smtp-Source: ABdhPJzHjMtEIT4mAfwCEiyZ5GgZa035pu/LNbnmSSeVvu3T80if06f8Kr3U4E4VZL5DAH+XZSeCeg==
X-Received: by 2002:a63:e302:: with SMTP id f2mr1292755pgh.451.1643252292159; 
 Wed, 26 Jan 2022 18:58:12 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (yal.riseup.net. [199.58.83.9])
 by smtp.gmail.com with ESMTPSA id p21sm3475617pfh.89.2022.01.26.18.58.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 26 Jan 2022 18:58:11 -0800 (PST)
Date: Wed, 26 Jan 2022 20:55:48 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl,
 darren.kenny@oracle.com, ps@pks.im, dja@axtens.net
Subject: Re: [PATCH v2 0/4] Update gnulib and drop patches
Message-ID: <20220126205548.7054a4ff@crass-HP-ZBook-15-G2>
In-Reply-To: <20220126220912.84413-1-rharwood@redhat.com>
References: <20220126220912.84413-1-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::534
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=development@efficientek.com; helo=mail-pg1-x534.google.com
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
X-List-Received-Date: Thu, 27 Jan 2022 02:58:16 -0000

On Wed, 26 Jan 2022 17:09:08 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> This patchset is an expansion of "Drop gnulib fix-base64.patch" and rolls us
> forward to current gnulib development head.  Not carrying patches means we
> don't have to maintain a gnulib tree (nor do downstream distros).  It also
> allows us to pull in static analyzer fixes that gnulib has applied.
> 
> I've attempted to address concerns from previous review about _GL_* stuff, but
> it's possible I've misunderstood the request there.
> 
> fix-width.patch has not merged upstream.  A version has been proposed, but
> would need significant rewrite.  It doesn't seem worth the effort to carry,
> and once this changeset merges to grub, it becomes easier to increment our
> gnulib version if something like it ever does merge there.

Thanks Robbie for updating gnulib, this is something I've been wanting
to get done. If I'm understanding you correctly, fix-width.patch is
being dropped but there is not replacement for what it did. How was
this patch functionally being used by GRUB? And what will the effects
be of dropping it? Looking at the patch maybe one of the places its
used is in GRUB's help command. If so, does that mean that line
wrapping when printing help will be affected?

Glenn

> 
> Be well,
> --Robbie
> 
> Robbie Harwood (4):
>   Use visual indentation in config.h.in
>   Drop gnulib fix-base64.patch
>   Drop gnulib no-abort.patch
>   Update gnulib version and drop all gnulib patches
> 
>  bootstrap                                     | 297 ++++++++++--------
>  bootstrap.conf                                |  14 +-
>  conf/Makefile.extra-dist                      |  10 -
>  config.h.in                                   |  78 +++--
>  configure.ac                                  |   2 +-
>  grub-core/Makefile.core.def                   |   1 +
>  grub-core/lib/gnulib-patches/fix-base64.patch |  21 --
>  .../lib/gnulib-patches/fix-null-deref.patch   |  13 -
>  .../gnulib-patches/fix-null-state-deref.patch |  12 -
>  .../fix-regcomp-uninit-token.patch            |  15 -
>  .../fix-regexec-null-deref.patch              |  12 -
>  .../gnulib-patches/fix-uninit-structure.patch |  11 -
>  .../lib/gnulib-patches/fix-unused-value.patch |  14 -
>  grub-core/lib/gnulib-patches/fix-width.patch  | 217 -------------
>  grub-core/lib/gnulib-patches/no-abort.patch   |  26 --
>  grub-core/lib/posix_wrap/sys/types.h          |   7 +-
>  grub-core/lib/xzembed/xz.h                    |   5 +-
>  17 files changed, 226 insertions(+), 529 deletions(-)
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-base64.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-null-deref.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-null-state-deref.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-regcomp-uninit-token.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-regexec-null-deref.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-uninit-structure.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-unused-value.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-width.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/no-abort.patch
> 

