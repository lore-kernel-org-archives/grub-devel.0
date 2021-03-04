Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHc8b-0000XF-VN
	for mharc-grub-devel@gnu.org; Wed, 03 Mar 2021 19:46:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57716)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHc8W-0000V4-GX
 for grub-devel@gnu.org; Wed, 03 Mar 2021 19:46:40 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636]:44470)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lHc8T-0006Wg-5R
 for grub-devel@gnu.org; Wed, 03 Mar 2021 19:46:39 -0500
Received: by mail-pl1-x636.google.com with SMTP id a24so15055961plm.11
 for <grub-devel@gnu.org>; Wed, 03 Mar 2021 16:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=tOsUfwrr/LKUrjJiAMk5ZrRdTHHs8adTKm2QDiKnTdM=;
 b=vQtgnW64BmnmLTRDP9qcggqIVlS93fZTZoF7pzw6B4mPyTMLx26KR8xkd1xz+80611
 IdeD+QISSGKYTQLfZnljJ2gnKWIF92/fGoy3ydaZan5NoB1GdvHsv4rMfe/OWohf+3KH
 dSShFFxfkLpbJ5eKckQAcsHYNPtSloIi2wUQLm/hI6myRwodf0NM96N3cDHuQHgpnOqj
 iBOd3NOmHUYyxWz1efB2Uzyf8UjMeqtBrcCO6O0UmxeS1yIWLrcetrgqIhTXpJHklpDi
 ixcbYBQaD3ywXO5nlUKqp8aVjYlLVXKO9yEgWy0y6yCcyXiM3tdup5GvOsWPC9NUlDyy
 2lJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=tOsUfwrr/LKUrjJiAMk5ZrRdTHHs8adTKm2QDiKnTdM=;
 b=NlNT2BtILpSX2XRJWsWjrjINayTWsnzoO1Bo/F8PuKHxIKuwz0S2QmgFqcKCZFT9BW
 4Tts2jpHUOeAh7+mxXnn5BBOtQfh/4GumISAFYfwTOsGxM6wCtHWLhEmyP8rDU4HdzVm
 Px444EN5KlLyn+srGgW+rbVK7joL5wKcB22g9TUxy3mfuI1SYfuR3Q7saG8sTYt0CqeV
 xPmYgfL1yM1aN2Eil4/pBGXBadZAr1gwvTLgW0hagFzo8pofF4d/+3pKKr6Y+zGCjNmD
 FdOUQxjKMSKQUT6x2Nsxeh2XIkya3hvSznrb4e6PK2CHx6DXgNrDi3ZJSMg53N40QMqe
 P6MA==
X-Gm-Message-State: AOAM533rrkP603UQxScMVQznr5nFK/X/Pu/BrYlxVFhF2wlQMJpg7+nl
 3Wyl40Ajf9NCTRYqmRXEh43HgdBSk3fCsQ==
X-Google-Smtp-Source: ABdhPJzlFXy/goNDswo/l6yr/bnCowhL3ILbHhdNOAGjJoap/rj6BFxZcKxYZdbTIbjMzGuH65Q2Fg==
X-Received: by 2002:a17:90a:7e94:: with SMTP id
 j20mr1822309pjl.8.1614818794900; 
 Wed, 03 Mar 2021 16:46:34 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:a76b:9596:1e1a:28ee])
 by smtp.gmail.com with ESMTPSA id q128sm25876963pfb.51.2021.03.03.16.46.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 03 Mar 2021 16:46:34 -0800 (PST)
Date: Wed, 3 Mar 2021 18:46:26 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 12/13] error: Use format code llu for 64-bit uint
 bp->blk_prop in grub_error
Message-ID: <20210303184626.1dc2768f@crass-HP-ZBook-15-G2>
In-Reply-To: <20210303181731.oqxbgiy7itr6b3hk@tomti.i.net-space.pl>
References: <cover.1613700218.git.development@efficientek.com>
 <041adc37aa48c09c7e63f07406afe9b0b4031f50.1613700218.git.development@efficientek.com>
 <20210227120509.gabuyn5xrqcddovc@tomti.i.net-space.pl>
 <20210228151052.0b667476@crass-HP-ZBook-15-G2>
 <20210303181731.oqxbgiy7itr6b3hk@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=development@efficientek.com; helo=mail-pl1-x636.google.com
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
X-List-Received-Date: Thu, 04 Mar 2021 00:46:40 -0000

On Wed, 3 Mar 2021 19:17:31 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Sun, Feb 28, 2021 at 03:10:52PM -0600, Glenn Washburn wrote:
> > On Sat, 27 Feb 2021 13:05:09 +0100
> > Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > > On Thu, Feb 18, 2021 at 08:47:13PM -0600, Glenn Washburn wrote:
> > > > For some reason PRIuGRUB_UINT64_T is not expanding to llu, but
> > > > to lu, which causes the format string check to fail. Use
> > > > literal and force cast until this is debugged.
> > >
> > > I think the problem is that currently BF64_DECODE() uses "1ULL". I
> > > think it should look like this
> > >
> > >   #define BF64_DECODE(x, low, len) P2PHASE((x) >> (low),
> > > ((grub_uint64_t) 1) << (len))
> > >
> > > instead of
> > >
> > >   #define BF64_DECODE(x, low, len) P2PHASE((x) >> (low), 1ULL <<
> > > (len))
> > >
> > > Same or similar for other macros there.
> > >
> > > I would prefer if you fix macros in include/grub/zfs/spa.h first
> > > and then do proper fix here.
> >
> > Yep, completely agree, just hadn't figured out a proper solution.
> > And not being familiar with the code and not doing the zfs
> > functional tests (GitLab CI shared runners do not have zfs kernel
> > support), I'm hesitant to make such intrusive changes. However,
> > your suggestion is the better way to do it and I've confirmed that
> > it work on i386 and x86_64. I'll update the patch in the next patch
> > series.
> 
> I am still afraid doing that before release until we are able to
> confirm that everything works for 32-bit and 64-bit architectures. If
> not I would not merge this patch and next one at this point.

Is there anyone here that can do this testing?

I does seem a little ridiculous that patch #13 would be blocked by zfs,
since its generally useful for the whole code base. My presumption
based on experience here is that if I'm not here to keep pushing for
#13, it will get forgotten about. This is why I'd like to get it in
now. Patch #12 may not be ideal, but its certainly an improvement. I
think it makes sense to include it for now, so that #13 can be
merged. Then at a later date when zfs testing can be done, the better
fix can be done.

Glenn

