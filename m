Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmUzA-0001sd-FY
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2020 23:52:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53620)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmUz8-0001qy-Ap
 for grub-devel@gnu.org; Mon, 07 Dec 2020 23:52:22 -0500
Received: from mail-oi1-x243.google.com ([2607:f8b0:4864:20::243]:41418)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmUz6-0000tD-2g
 for grub-devel@gnu.org; Mon, 07 Dec 2020 23:52:21 -0500
Received: by mail-oi1-x243.google.com with SMTP id 15so6977118oix.8
 for <grub-devel@gnu.org>; Mon, 07 Dec 2020 20:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=leBXuRPwrsu03gyg1fui0U1lY27rfwo7k2/l7DibW84=;
 b=ZqAMjpaTqgt7krUP6Ydsp62NDUnVGBu9HfxGJPgD0t51ZEvAlxSyy2LIV6UyOhDMCr
 0IpoFO3/1A9yaf2f55jNPpshIpH7dgvwjkr9d+otwWcz9bHtttXpssOLsdkzrBi0fdOF
 PCR2oe6w4BKWH2LJV6iYA2Q+8jSbRAb8meDdyi+2tzVJsCPohW9glytw/aEaEVuVvGHI
 0UTIUbwaVOJYcIHkuT3jfl4ffm+nSL6AR/G/mGffMO9OBxb6zVKEx6+EqkYCk8FjMw8P
 s4xJmx5ZE4WIaZJUwULFlkc6FujRzt9BBmJ+fyUOf1qiCkJI5cHbRTpXS/td85GdyUD1
 PGUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=leBXuRPwrsu03gyg1fui0U1lY27rfwo7k2/l7DibW84=;
 b=gE4yK5uyA3epijXYV7YQX9K9ovBZxyVV8eZ4rSIoxAhamFG1I15aO1ZZlg3o85MVGP
 gqholL8Vr2ZNg9lsOv0gFOJCSfG4Ey6x75i5zcy74Ok5LDlmRK/Cme4PCbTCfGzJwyMp
 YxTaNCUdqGgzj+5S/z5mwVzb0TFi5eEaTE+77jW7figPyZVk1bxDHUsztOHopXQFyqh7
 G73mj6ZQukXtXvV4TC7SRDbUOzy/Y+nBbHtGrqG+9ez32ImDuqQ/ubm72LBqLKE22Ahw
 qsDaasoI/BcTd2QBrmlV4p+5RMM6c/MHPMVX84lJ20eWWTafHbQqpDFAjEvuZQ5dBlE8
 kRiQ==
X-Gm-Message-State: AOAM533rKUe3G1J8UugjU3V5NMrWUZgV2qUy2Qa/Q3LETY8DvADGEzin
 9OszOj9IdMhb6PFo4vKJsoajarRb8DGR6w==
X-Google-Smtp-Source: ABdhPJxTWHX3G/X3mElmeImr6kficcygyReSlNM5VXCbpcJ5ox2qnZkRqeNkvunQgkzGMbXcWsCFQA==
X-Received: by 2002:aca:4dc3:: with SMTP id a186mr1424403oib.107.1607403138714; 
 Mon, 07 Dec 2020 20:52:18 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id e1sm2916063oib.11.2020.12.07.20.52.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2020 20:52:18 -0800 (PST)
Date: Mon, 7 Dec 2020 22:52:16 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] loopback: Do not automaticaly replace existing
 loopback dev, error instead
Message-ID: <20201207225216.5debc3a6@crass-HP-ZBook-15-G2>
In-Reply-To: <20201204123444.2oclma3xxycg4tue@tomti.i.net-space.pl>
References: <20201127083624.3482953-1-development@efficientek.com>
 <20201204015711.4102520-1-development@efficientek.com>
 <20201204123444.2oclma3xxycg4tue@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::243;
 envelope-from=development@efficientek.com; helo=mail-oi1-x243.google.com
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
X-List-Received-Date: Tue, 08 Dec 2020 04:52:22 -0000

On Fri, 4 Dec 2020 13:34:44 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, Dec 03, 2020 at 07:57:11PM -0600, Glenn Washburn wrote:
> > If there is a loopback device with the same name as the one to be
> > created, instead of closing the old one and replacing it with the
> > new one, return an error instead. If the loopback device was
> > created, its probably being used by something and just replacing it
> > may cause grub to crash unexpectedly. This fixes obvious problems
> > like `loopback d (d)/somefile'. Its not too onerous to force the
> > user to delete the loopback first with the `-d' switch.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> Daniel
> 
> PS May I ask you to create new thread for new version of the patches
>    instead of attaching them to previous threads?

These two patches were not meant to be a thread together, ie separate
patches, which was why I was treating them separately.  I can see how
that might be confusing now.

Glenn


