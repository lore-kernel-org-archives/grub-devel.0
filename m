Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcw00-0004AI-P3
	for mharc-grub-devel@gnu.org; Tue, 19 Oct 2021 16:46:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43000)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcvzs-00049a-IF
 for grub-devel@gnu.org; Tue, 19 Oct 2021 16:46:08 -0400
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733]:42649)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mcvzo-0002mJ-Si
 for grub-devel@gnu.org; Tue, 19 Oct 2021 16:46:08 -0400
Received: by mail-qk1-x733.google.com with SMTP id y10so1199122qkp.9
 for <grub-devel@gnu.org>; Tue, 19 Oct 2021 13:46:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=na6TFlVU4rhAI13baqspS28vwX//lXRkGC3WD1rvMuA=;
 b=dN1bvbqRsI1rycsrxXyFZNeq9PMHs+sDPLZ0lVwODDQUCwiyhCyIab2ElBfjt7ppHv
 kCh1ENBjB5jZDM5R42tGm/NL05XEyDeLQgFm9rlLDkctMIYBjsSizbo+lTeO9NAhDsI3
 iXkZufI69Rq7gKaSNL/F7Tetoktg9L/TlwwRGYtHUnLEnrvneFE3bQ185p2HmAfZFW7Y
 GqXmX4cUwRGoxS2PYPrW5hrSzJSGSkY8FSua+yQmEcWgiSNdovx86KluSQtx0qeT3HpR
 LwUXHFa/YDnAGyKghAltXpHHDYreVIvxYS79WmyIc9mqdM6umMoC+4Cpzanu9ejMzQ3d
 YFOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=na6TFlVU4rhAI13baqspS28vwX//lXRkGC3WD1rvMuA=;
 b=IVHzzGAOl8ceqnc2anwrY+x/7hgHN5/joEfuPvA1QpjZIsm2tDSH03OGxoHzh/na9w
 j8nLXzEKM+DxXwvVd8r5xghMBxuTe58CNCH2HW628uIqhO7PP5ZU4XdR5sdavPLO1bJq
 wsfqfyCLrAo0RzUGZB+wMSnNLnjJ+8Ivs3rab6XyGh2e1ABzODlA4mRkIdZfysH9OnaL
 Svd/GJMBFjgKp1Ahz9xXzv5aF4Ns6f7RyEXkigpfAjhKksK4zMcZxwxez9PT+AFUE2AI
 UTMHEcfzT5UkuXmYwyW962sYfJhVxZnIMxEuZhDU3a01q5SON1Me3jotvUEyGrLObJmY
 YuaQ==
X-Gm-Message-State: AOAM531WzF8VwPKS3w53Z6YQ4rda28aUnWYzgIfCjKUcTce9gt5lezvY
 uLEw0fyalH30DF6TqUqe0nvuyg==
X-Google-Smtp-Source: ABdhPJzdrkXixa0hdXz14C6ItyA0Vxk1EK9HzayxSZIpuAmo3mxcung6O4mLJpQSHHjyxJtnKErdaA==
X-Received: by 2002:a37:b147:: with SMTP id a68mr2001569qkf.157.1634676359522; 
 Tue, 19 Oct 2021 13:45:59 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id m66sm59166qkb.87.2021.10.19.13.45.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Oct 2021 13:45:59 -0700 (PDT)
Date: Tue, 19 Oct 2021 15:45:32 -0500
From: Glenn Washburn <development@efficientek.com>
To: Michael Schierl <schierlm@gmx.de>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [DEBUG 1/2] misc: Allow selective disabling of debug conditionals
Message-ID: <20211019154532.54a86ac3@crass-HP-ZBook-15-G2>
In-Reply-To: <6cfaf195-5b65-9d2c-302a-717c5def4cb7@gmx.de>
References: <cover.1634625674.git.development@efficientek.com>
 <244f7f85841dacaa9eedbd85b6d1a2c8bb717a81.1634625674.git.development@efficientek.com>
 <6cfaf195-5b65-9d2c-302a-717c5def4cb7@gmx.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=development@efficientek.com; helo=mail-qk1-x733.google.com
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
X-List-Received-Date: Tue, 19 Oct 2021 20:46:08 -0000

On Tue, 19 Oct 2021 21:10:27 +0200
Michael Schierl <schierlm@gmx.de> wrote:

> 
> Hello,
> 
> 
> Am 19.10.2021 um 08:47 schrieb Glenn Washburn:
> >
> > Note, only the first occurance of the conditional is searched for to
> > determine if the conditional is enabled. So simply appending ",-conditional"
> > to the $debug variable may not disable that conditional, if, for example,
> > the conditional is already present. To illustrate, the command
> > "set debug=all,btrfs,-scripting,-btrfs" will not disable btrfs.
> 
> A sligtly bigger problem of the implementation is that
> 
> 
> set debug=all,-cryptodisk,-crypt,-disk
> 
> will only exclude cryptodisk, as the other two are found as substrings
> first. Same for e.g. fs,xfs or ata,pata.

Hmm, good catch.

> 
> But it is probably the best compromise (both performance- and code-size
> wise) when considering grub's built-in string functions, when parsing
> this exact command syntax.

Yes, I was trying to avoid a loop, but looks like it really should have
one. I think this patch needs another version.

> 
> As there is no real advantage of both including and excluding
> conditionals (with the exception of "all"), a pragmatic approach may be
> to change the syntax, so that instead of
> 
> set debug=all,-scripting,-btrfs
> 
> one has to specify
> 
> set debug=-scripting,btrfs
> 
> (i.e. if the first character of the variable is a -, the rest is a list
> of excluded debug conditionals). So after comparing the first character,
> you can skip it and use grub_strword on the rest.

This is not a bad idea, and I like that it makes things simpler. I
don't feel great about the implied "all" though and I think the syntax
may be confusing for the user at first. Performance wise, I'd say its
about the same as me adding a loop to this patch.

I'm not opposed to this, but I'd want Daniel or others
to chime in on their thoughts.

Thanks for taking a look!
Glenn

