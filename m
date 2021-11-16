Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mn5ay-0004nJ-F3
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2021 16:02:24 -0500
Received: from eggs.gnu.org ([209.51.188.92]:34998)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mn5aw-0004mH-S2
 for grub-devel@gnu.org; Tue, 16 Nov 2021 16:02:22 -0500
Received: from [2a00:1450:4864:20::536] (port=33430
 helo=mail-ed1-x536.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mn5at-0007hM-HO
 for grub-devel@gnu.org; Tue, 16 Nov 2021 16:02:22 -0500
Received: by mail-ed1-x536.google.com with SMTP id t5so1002966edd.0
 for <grub-devel@gnu.org>; Tue, 16 Nov 2021 13:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=a+fXPwr8BxFbxoJELViMPXa5vUcyLAG6Y8azMoRZwSY=;
 b=cjhkzWcs5C3SLMCnmDn3ex1OSUdb9c8tBJ9qCSngKFOiLmtT2KWN69sxP0UUxG3P7w
 eRiBGIQjDnRgcvu1mNFpsM2CUbi9LRf8WetPlXfzuUYYuKjVi4E9uk4sAOjRQjpZNmpL
 Sxi/uLhceA++odea9qirwcR60Koqfi4IG5Sg/dkjvtosbhWsmZnr0KgUPdbDcMpvvoSH
 +VHqIOvH2OrVh3msYKbVeTejIXKgdbGnivD/pF1c5C4ycK4XXU8UYHEJtB3bSJMQG2wG
 rcr2RDx9UvdSP+P86ZWS5pqtvpFbgwVD2w5itpz88Vy7gB4snCj9rOSuaMTtTmMv7vZk
 L2yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=a+fXPwr8BxFbxoJELViMPXa5vUcyLAG6Y8azMoRZwSY=;
 b=DofQv8U/Z1nBq7xH8mIiLxEOH9845dX1qEZ3aHwU3FCA5R6Es0Z4DK3/8Qp3EUCqmj
 c0kDvjq05kkwftwPOBPmpi8bBC1KOhjxYNMnSVi5XjfQdkLbexEzUbdAM3T20vAZ09SZ
 5TCSJi52k3f6ZQZVpPg003F2E4HxS2/1X7VE73CkMNWbEErdEOhnBsKWGRWeyYLUQepy
 52Jz5GMStgEEq+TqnA4VK+soF8evfkFNMrrlnF2+Sp3cePNONGDf82wBQRCu0rpDhOps
 3mbMt0B/qweLx6WQaL0ZtbABfUV43uwIMGA1clh9hjmdBaUOMNVbPpOD6AbXvxJK5Ky5
 XyDQ==
X-Gm-Message-State: AOAM530+0hatCFb2crWy1LeAKDSxIRYK3L7Gt6odSsu2gQdeV2FJiBvf
 ZUaihe6k70kRl5Bm8lwO6VJUEk9mMfzmPyjhzNE=
X-Google-Smtp-Source: ABdhPJxJKzYFXVdvBuWhWwtJvx4m0wEqOTJxpkqnG5YvsbATvXA12H+QkTTRpyt/AZm9p4Pe7adKdRUy1no5I6L0X9o=
X-Received: by 2002:a50:da06:: with SMTP id z6mr14260285edj.50.1637096537799; 
 Tue, 16 Nov 2021 13:02:17 -0800 (PST)
MIME-Version: 1.0
References: <20211116034205.463101-1-dja@axtens.net>
 <20211116034205.463101-2-dja@axtens.net>
 <CAEaD8JPpwPZXU=S+b43_FVpFcWv5Rk-4bg0OZXe8Jc5EgY1nDg@mail.gmail.com>
 <jlg4k8chx9u.fsf@redhat.com>
 <9bb4780b-4d69-8db5-4b8d-70cfe886c9ca@physik.fu-berlin.de>
 <c4ea61c1-9791-1b75-5149-6436d3311cac@physik.fu-berlin.de>
 <jlgilwsj7oo.fsf@redhat.com>
In-Reply-To: <jlgilwsj7oo.fsf@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 16 Nov 2021 22:02:06 +0100
Message-ID: <CAEaD8JPQxQum5qmXmgpvPF3yOS_HRdSh10ECeRbyEwEjAeNF7w@mail.gmail.com>
Subject: Re: [PATCH 1/2] powerpc-ieee1275: load grub at 8MB, not 2MB
To: Robbie Harwood <rharwood@redhat.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::536
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x536.google.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 16 Nov 2021 21:02:23 -0000

On Tue, Nov 16, 2021 at 7:07 PM Robbie Harwood <rharwood@redhat.com> wrote:
>
> John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> writes:
>
> > On 11/16/21 17:48, John Paul Adrian Glaubitz wrote:
> >
> > I work a commercial Linux vendor myself, but I find it a bit frustrating
> > when some people think Linux development should care about commercial use
> > cases only.
>
> This is a mischaracterization of what I said - I didn't mention anything
> about use cases, commercial or otherwise.  My statement was that we
> shouldn't be bound by behavior on retro hardware that we can't test.  If
> you're willing and able to test them, that's great and I'll go be quiet.

I'll be able to test in O(2 weeks) if nobody gets to it earlier.

Also my suggestion if this breaks powermacs isn't to kill the patch
altogether but to switch powerpc to choose linking address at mkimage
time like we already do on ARM. This would be little effort as most
code is already there and I can do it in an hour or less.
It seems that the lowest amount of RAM on powermacs is 32 MiB. However
at least 64 MiB seems to be more typical. My two models have 384 MiB
(powermac G3) and 512 MiB (powerbook G4). With 128 MiB or more,
loading at 2MiB or 8 MiB shouldn't be much of a difference probably
(still needs to be tested). However I wonder of the impact on 32 MiB
and 64 MiB machines but not able to test outside of emulator
>
> Be well,
> --Robbie



-- 
Regards
Vladimir 'phcoder' Serbinenko

