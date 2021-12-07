Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1muiVA-0008Ms-D1
	for mharc-grub-devel@gnu.org; Tue, 07 Dec 2021 16:59:56 -0500
Received: from eggs.gnu.org ([209.51.188.92]:58162)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1muiV6-0008Mg-Mm
 for grub-devel@gnu.org; Tue, 07 Dec 2021 16:59:53 -0500
Received: from [2607:f8b0:4864:20::72f] (port=36774
 helo=mail-qk1-x72f.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1muiV4-0000BY-8O
 for grub-devel@gnu.org; Tue, 07 Dec 2021 16:59:52 -0500
Received: by mail-qk1-x72f.google.com with SMTP id i9so286468qki.3
 for <grub-devel@gnu.org>; Tue, 07 Dec 2021 13:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=ut2CBq0PNxDvFcAKy2/zOoLamDMpxn5Z71hDurhbyzc=;
 b=Gy6eOacxmfnGgPV5WonlFF0d+Ap6gmnHOdcCI4d3TLbSq5rhsadXG1YOIIJkrB2pGO
 DHJYe1HcrMEsE6ftupYnjNkrX9IWN7cLXeIzlALVmDVOBPbUghUC1fAeGiTMelb0Q3G9
 HwI7S0EVy8gOXaf7lAI02ZmVqsnF9F31cIzbJ0Hsxv0v3X7Nj4hpRllq2QVPdK1xtvwc
 tItmlAC0G7JZWd1LlrStQGNwZnvveoxYbw/n/IHlh6oO+IkMmgJYuq/74LX0KgVgkO3e
 hoCU7WE4dX9fN2MU/NEV9dv+NRZLeeilw+0t9cfNJYF9v6TaBOPzKEjlmn8rU7MxBalE
 jhJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=ut2CBq0PNxDvFcAKy2/zOoLamDMpxn5Z71hDurhbyzc=;
 b=PJkMARoDzECllbXqo9Hx/bEkqlDlZkthctrea6cOV2BgUNeAQCwoWb/ASeqltHln3G
 9+fXACY0b9Aeq0VYpL+uz1DNywx9XXctQVBbrp+2V6lZTrL8hyw//c/t475qjSZnyhgX
 xvgzx9vEk4kyTBAA+H80Px3xzp8fwJG7icZ5MTQY45nPs4yByaCJgneyhU1yIPz55z6m
 2StTF/tPQlHJDEXbqLG6Yy5/ZaywbisCJZnmACY2sAmnfjk7HBcwyebsAas2HxBWcLNA
 2DmudDxKCwumjy1gwcOj/80sr9jxwhjtjNywsnozSe4uW6sPq5DTxsyw7fRV3IFUmAKb
 DOAA==
X-Gm-Message-State: AOAM532oitsanRlANHEcPCp5czN/N57lldJzLOT7pM+uiYVmy87mJ5fu
 PwzgxrAWPicZOCx97CgxU/ZXyw==
X-Google-Smtp-Source: ABdhPJy8NYOzJBEkPjvJm3AMshj8x2gDZwE9h/2og9yc9/0JtpQCNQS588b7nqSNzKTcUl4qFt5qdg==
X-Received: by 2002:a05:620a:20d8:: with SMTP id
 f24mr2379545qka.256.1638914387610; 
 Tue, 07 Dec 2021 13:59:47 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id bj30sm474421qkb.58.2021.12.07.13.59.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 07 Dec 2021 13:59:47 -0800 (PST)
Date: Tue, 7 Dec 2021 15:59:40 -0600
From: Glenn Washburn <development@efficientek.com>
To: Michael Schierl <schierlm@gmx.de>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: [PATCH v2] misc: Allow selective disabling of debug facility names
Message-ID: <20211207155940.4a9627ea@crass-HP-ZBook-15-G2>
In-Reply-To: <22537d2d-ce09-2d01-400a-1f86f1debfac@gmx.de>
References: <20211206170312.811318-1-development@efficientek.com>
 <9af6034e-e8f4-5fbf-babf-fa4cd9988695@gmx.de>
 <20211207031742.17bd0474@crass-HP-ZBook-15-G2>
 <22537d2d-ce09-2d01-400a-1f86f1debfac@gmx.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72f
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72f;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72f.google.com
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
X-List-Received-Date: Tue, 07 Dec 2021 21:59:53 -0000

On Tue, 7 Dec 2021 22:01:14 +0100
Michael Schierl <schierlm@gmx.de> wrote:

> Hello Glenn,
> 
> 
> Am 07.12.2021 um 10:17 schrieb Glenn Washburn:
> 
> >> maybe move the conditional before the assignment of ret?
> >
> > I'm understanding you to be suggesting to move the assignment of ret to
> > after the if statement that follows it.
> 
> Correct.
> 
> > The only point I see is saving
> > an assignment in the case that debug=all. Is there more to it?
> 
> No. It just bugged me to do a definitely never used assignment directly
> before returning. Feel free to ignore it.

I'll think about this. Originally, I didn't think it looked as nice, but
on second look it seems fine.

> > Yep, this is an issue. It was intentional when I had the code only
> > running in the case "all" was present, in which case skipping the
> > condition if its the at the start of $debug is fine because the
> > condition is already enabled. After changing to run also without "all"
> > being present, this becomes an issue.
> 
> If "all" still was present I would probably have complained about
> initializing it to +1 instead of +3 as the first three characters cannot
> be a match if they are "all". :)

Yes, but I didn't want to assume that "all" is the first item in the
list. I decided that just the presence of an "all" item any where in
the list of conditionals enables all conditionals at the beginning of
processing. So debug="-btrfs,all" is the same as debug="all,-btrfs" and
means all of the debug conditionals are turned on except btrfs.

I decided that it doesn't make as much sense to have the position of
"all" matter, and effectively be a macro for all conditionals, because
at that point why append ",all,...", just set debug to "all,..."
erasing the previous contents.

I'm open to suggestions on what the preferred way to handle this might
be. We could say that "all" must appear at the beginning, but that
seems unnecessary and overly restrictive. What's less clear to me is
what situation I might want to put have "all" not at the beginning of
the string. I'm thinking there might be one, which is why I'm leaving
that as an option, but maybe I'm wrong.

> 
> > I was using grub_iswordseparator in the original patch, but decided
> > against it this round because the documentation states that separators
> > are whitespace or comma.
> 
> Fair point. I don't think there are any common cases where this
> backward-incompatible change really matters.

Yeah, and its undocumented that other seperators would work.

Glenn

