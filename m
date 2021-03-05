Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lIJg0-0002FE-Qx
	for mharc-grub-devel@gnu.org; Fri, 05 Mar 2021 18:16:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57746)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lIJfy-0002DW-Gq
 for grub-devel@gnu.org; Fri, 05 Mar 2021 18:16:06 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d]:40989)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lIJfw-0006DX-0D
 for grub-devel@gnu.org; Fri, 05 Mar 2021 18:16:06 -0500
Received: by mail-pg1-x52d.google.com with SMTP id w34so1295238pga.8
 for <grub-devel@gnu.org>; Fri, 05 Mar 2021 15:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=CARCKyhqbsbocc6pq6eC8Rsi75vsZwpMCJp9sKt8KCI=;
 b=zlQdAOXIwLntfAtsEdVtExy7KhapgIH8+qT4VNj9b8I+KW3Aw0QI57ExRhWflQzAi1
 VAQ8xvhy0DjHC5cFcnefPvLYZM+9icnAth3fu80d6F6g6gY6PVVvmneKw7wpfEaIap1x
 pcm62fY85z1OklO9ovRAO1uOM9A1Kb7CtrAS8EH75KamKR7S/vnvJ9pPmq745aAbAgf4
 a6BENZUqcgE/WP7XFOvfcd/HmcHBJEVu5UsFaQEuLHVRVwUCp+Fa5+bKwL3gEQwxpQnF
 pTleK9p6IiKQKr60X+C5HxGHSFH+5KTIhVfmveGVAQUFtsILwe/rwNW5kmsoFSgIJD95
 oLYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=CARCKyhqbsbocc6pq6eC8Rsi75vsZwpMCJp9sKt8KCI=;
 b=h3e39Nk57a86Or0ok/DgosWlZs9eRocnIPzGrOYt2X6tYJ91bInK2amIC7/aRhPJM1
 eO5Jq+aAUXcRbhg/Lh4flax9CScI9bR7U9niNoZE4V8xhgeREWTzry/YshTrc9UJb42B
 UMvlf6o4GNuTuWNiQO8MCFWNwU3MK8DkDHED+s9tgSN3tMeOqinQK+rvvdbYSk+v//OE
 BEpwqsuB3nUJD4MHFWNXlT9E53NNfbq9w6ksDlybiEL3nRXtMr8PMQzXngHdry1+eqqq
 eJbu86iz6Bzcmu4OHYlLR7E/GxaG5KJImukty7C6o6K1aUpNwn7ogc9ktMRirVTvKQa+
 rZJg==
X-Gm-Message-State: AOAM532zhEMD73pwCQeYKBzqQV1dibSi5O8TdoBYuMWFTXZkYpf1xTGi
 t2fuC/r6MMXmXgykS8S9YCmdj2Lg/SockQ==
X-Google-Smtp-Source: ABdhPJypdv25vyL4qCdmrSBKIRw4+KL3fGIff2h+e53HSq7o6m3A2mkqVBu4Dmz60xmavVDrVMTukQ==
X-Received: by 2002:a63:f350:: with SMTP id t16mr11056921pgj.441.1614986161768; 
 Fri, 05 Mar 2021 15:16:01 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:d300:c892:9186:805b])
 by smtp.gmail.com with ESMTPSA id t19sm3416544pgj.8.2021.03.05.15.16.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 05 Mar 2021 15:16:01 -0800 (PST)
Date: Fri, 5 Mar 2021 17:15:58 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v6 00/14] error: Do compile-time format string checking
 on grub>
Message-ID: <20210305171558.2c485f55@crass-HP-ZBook-15-G2>
In-Reply-To: <20210305162701.4cdquaj4wiwndvd3@tomti.i.net-space.pl>
References: <cover.1613700218.git.development@efficientek.com>
 <cover.1614903653.git.development@efficientek.com>
 <20210305162701.4cdquaj4wiwndvd3@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=development@efficientek.com; helo=mail-pg1-x52d.google.com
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
X-List-Received-Date: Fri, 05 Mar 2021 23:16:06 -0000

On Fri, 5 Mar 2021 17:27:01 +0100
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Thu, Mar 04, 2021 at 06:22:31PM -0600, Glenn Washburn wrote:
> > Daniel, you mentioned wanting a separate patch series which is the
> > real fix for patch #12. I've added it to this patch series, since
> > they go together. I can send the single patch as a separate thread
> > if that still desirable.
> 
> For all Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> I will take all stuff up to #13. The #14 will be applied after 2.06
> release.

Great!

> Thank you for fixing these issues.
>
> By the way, my I ask you once again to send each patch series as
> separate thread. Now you are attaching all patch sets to one cover
> letter which is confusing. Please stop doing that.

How do you pull patch series from the mailing list? I'm curious if this
is messing with that. Also what email client do you use?

You are correct that I'm attaching all new versions of the patch series
to one cover letter, but each patch series also has its own cover
letter. So I don't consider the cover letter that is the root of the
thread to be the cover letter for the new patch series.

I can't find our prior correspondence. I recall saying that the
patchset series in question had been not done in a less than ideal way
because I had start by replying to the cover letter of the prior
patchset and then switched to replying to a particular patchset cover
letter. This was because with experience I determined that attaching to
the thread of the next version of a patchset to the cover letter of the
first version of the patchset looked much nicer in my browser. I
also recall saying that I'd do this in the future to see if it worked
well doing it properly from the start.

My goal is to keep all versions of a patchset together in a client
with tree view of threads (eg. my mail client claws-mail). This makes
it easy to go back to a prior patchset to look at comments. I also
wanted to meet this goal in an aesthetically pleasing way. The first
attempt which attached a new version of a patchset to its priors cover
letter did not meet this because it created a deep tree for patchsets
with lots of revisions. However, attaching each new patchset to the
cover letter of the first patchset, keeps thread tree to a minimum.  It
also makes it to collapse only certain patchset versions (aside from
the first). Also, since I have threads sorted by thread date, I see
patchsets ordered from most recent to least recent, which it how I like
to order all my emails.

The current case does not strictly adhere to these rules because I'm
taking v4 as the initial patchset, which perhaps may be the source of
some confusion. Other than that I think its worked out nicely.

So I'm curious if this is causing some issue with tooling. And I'm
curious what exactly is causing confusion? In my browser its fairly
obvious that the root of the thread is the cover letter for v4 of the
patch series and that the cover letters of attached patch series are
different, noted by a different version number.

Glenn

> Daniel
> 
> > Changes since v5
> >  * Fix formatting issues with spaces around format string macros
> > and casts
> >  * Add extra patch #14 which is the better fix for #12, but needs
> > more testing
> >
> > Glenn
> >
> > Glenn Washburn (14):
> >   misc: Format string for grub_error should be a literal
> >   error: grub_error missing format string argument
> >   error: grub_error format string add missing format code
> >   dmraid_nvidia: Format string error in grub_error
> >   grub_error: Use format code PRIuGRUB_SIZE for variables of type
> >     grub_size_t
> >   pgp: Format code for grub_error is incorrect
> >   efi: Format string error in grub_error
> >   error: Use PRI* macros to get correct format string code across
> >     architectures
> >   error: Use format code PRIxGRUB_UINT64_T for 64-bit uint argument
> > in grub_error
> >   error: Use format code PRIxGRUB_UINT64_T for 64-bit arg in
> > grub_error error: Use format code PRIuGRUB_UINT64_T for 64-bit
> > typed fileblock in grub_error
> >   error: Use format code llu for 64-bit uint bp->blk_prop in
> > grub_error error: Do compile-time format string checking on
> > grub_error zfs: Use grub_uint64_t instead of 1ULL in BF64_*CODE
> > macros

