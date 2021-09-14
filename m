Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mQCEI-0006lc-Ku
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2021 13:28:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46628)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mQCE9-0006jK-Tc
 for grub-devel@gnu.org; Tue, 14 Sep 2021 13:28:13 -0400
Received: from mail-io1-xd34.google.com ([2607:f8b0:4864:20::d34]:36548)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mQCE3-0002dA-C7
 for grub-devel@gnu.org; Tue, 14 Sep 2021 13:28:13 -0400
Received: by mail-io1-xd34.google.com with SMTP id q3so18115873iot.3
 for <grub-devel@gnu.org>; Tue, 14 Sep 2021 10:28:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=+hsc1DOVrZKquUZgM+Do5lz1nWNI+j2eAxwWPjHYY+k=;
 b=SA+mV1kFOeYBSv2N66tqJbO4N8ww9J+T0fJtdNl6agfA07KqcP4/SoKe4Bv1EV7BDb
 o6rcfR013a02HbeGYCMAncqHqUKWoOSetjhTEV6EgBmDna+Av91Bj8MnyAfvryE+Dywr
 3jVLEiJLhVdVVtaMXbVqVbDvR8nKXfK3FU+lISK1j9/jR2Do7ScCrchrljjT59T3FFg9
 vIeTbVCVw7ZF5bMvsMU41E3Oci2NM/X7T7/12MeiVhwl/v9C8RrAr4pY3Ysek/BNOoxg
 8KoWKNbUNfX52S25FgNAyO1qpAT/hB2wAWKAWImxmFNIs8X+mty3AcghSdVmNOEoHRuj
 VZRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=+hsc1DOVrZKquUZgM+Do5lz1nWNI+j2eAxwWPjHYY+k=;
 b=tM3pd8TZZM7kDWIVTLInPpaf23t67oBrCKDiuX/3lx/nU5zCd+9fZgjBN2Gf6n+07J
 LHXTyxJGAhwhVEgoUo/5dzc9HjK7x6ZmcmtJHjkPLh5QN9ruIYp1+wh1fZ5hWFcaKSlR
 9nduW0RaBf3XTN1DW8HQnAoExZXIGl1Zm1Fnuvdl6HYP1XrjnJ9HKAdlokFKsSFa6jFn
 iiiILvRwY9R/878w8iWi7HNOyHzHKcmR2kqORd6ODYYtyMwrDf/GW2DK0EwDKi7JXSyo
 H5GOzF7HAjqAZHUdUb6WMnctGa2whrH8lZ+GdCqa+wAq810fnyffKT6rFOtXdXqvnxll
 VZNg==
X-Gm-Message-State: AOAM531KyYw8P1u4D46Fc4W/K6cQiQeqFR6M9lcZ9Plw+k8ULzu7I1vK
 1NpeLN5PPZyHVTXqFYEs/rv+PQ==
X-Google-Smtp-Source: ABdhPJzSa91b9fVnjHfzSh0vsFTUeiZGUXCn87gn/TMqv1X+t8K/w6JBo0Nqp6voM9fgWgISbU6Hig==
X-Received: by 2002:a5e:990e:: with SMTP id t14mr14822826ioj.75.1631640485849; 
 Tue, 14 Sep 2021 10:28:05 -0700 (PDT)
Received: from ubuntu ([2806:103e:1d:2421:bf4a:e8ea:b57:7e94])
 by smtp.gmail.com with ESMTPSA id e13sm6969885iod.36.2021.09.14.10.28.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Sep 2021 10:28:05 -0700 (PDT)
Date: Tue, 14 Sep 2021 17:27:55 +0000
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, GNUtoo@cyberdimension.org, ps@pks.im
Subject: Re: IS: Glenn's patches status WAS: Re: [PATCH 00/12] Grub-shell
 improvements
Message-ID: <20210914172755.6f1e5cc9@ubuntu>
In-Reply-To: <20210914110431.hhsjqcrl7xghm3ad@tomti.i.net-space.pl>
References: <cover.1617240986.git.development@efficientek.com>
 <20210825180630.5378bb5c@crass-HP-ZBook-15-G2>
 <20210826180032.qf7z5ybrizro3wdt@tomti.i.net-space.pl>
 <20210826170821.040d202b@crass-HP-ZBook-15-G2>
 <20210830152344.v6rgven6wnpnygcg@tomti.i.net-space.pl>
 <20210914110431.hhsjqcrl7xghm3ad@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.8 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d34;
 envelope-from=development@efficientek.com; helo=mail-io1-xd34.google.com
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
X-List-Received-Date: Tue, 14 Sep 2021 17:28:14 -0000

On Tue, 14 Sep 2021 13:04:31 +0200
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Mon, Aug 30, 2021 at 05:23:44PM +0200, Daniel Kiper wrote:
> > CC-ing Denis and Patrick...
> >
> > On Thu, Aug 26, 2021 at 05:08:21PM -0500, Glenn Washburn wrote:
> > > Hi Daniel,
> > >
> > > On Thu, 26 Aug 2021 20:00:32 +0200
> > > Daniel Kiper <daniel.kiper@oracle.com> wrote:
> > >
> > > > Hi Glenn,
> > > >
> > > > On Wed, Aug 25, 2021 at 06:06:30PM -0500, Glenn Washburn wrote:
> > > > > Hi Daniel,
> 
> [...]
> 
> > > As far as I can tell, this is the full list.
> >
> > Great!
> 
> It looks I missed at least this one:
>   - [PATCH 00/17] Fixes and improvements for cryptodisks+luks2 and a
> few other things.
> https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00050.html
> 
> Do you still care about it?

No, these can be skipped. The changes in that patch series that aren't
integrated, are in other patch series or I'll send to the list in the
future.

> > > My order preference is as follows:
> > >
> > > These two patches are only first because it should be a quick
> > > review.
> > >   - [PATCH] command: Add silent mode to read command to suppress
> > >     input echo
> > >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00291.html
> > >   - [PATCH] fs: Allow number of blocks in block list to be
> > > optional, defaulting length to device length
> > >     https://lists.gnu.org/archive/html/grub-devel/2021-03/msg00286.html
> >
> > OK.
> 
> I merged them yesterday.

Thanks!

> > > This is a high priority because I think it should be merged
> > > before the keyfile and detached header support patch series. If
> > > this is merged, I'll submit and updated keyfile and detached
> > > header patch series that works with this patch series.
> > >   - [PATCH 0/3] Refactor/improve cryptomount data passing to
> > > crypto modules
> > >     https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00129.html
> >
> > Denis, Patrick, are you both OK with this?
> 
> I can see a discussion about this patch set. Should I wait for a new
> version for review?

Yes, there will be a new version of the patch series coming. I'm
waiting to tie up the last concern of Patrick's.

> > > Based on discussion with Thomas Schmitt, I think the first patch
> > > of this series should be dropped. Should I make a v3, or would
> > > you review it and if acceptable drop the first patch?
> > >   - [PATCH v2 0/8] Various fixes/improvements for tests
> > >     https://lists.gnu.org/archive/html/grub-devel/2021-08/msg00110.html
> 
> Next on my list for review...
> 
> Daniel

Great! I also have some more testing fixes / changes coming in this
vein.

Glenn

