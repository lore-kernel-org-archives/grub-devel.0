Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHYCq-0000cQ-HA
	for mharc-grub-devel@gnu.org; Tue, 08 Feb 2022 16:39:24 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60022)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHYCn-0000bB-Cv
 for grub-devel@gnu.org; Tue, 08 Feb 2022 16:39:22 -0500
Received: from [2607:f8b0:4864:20::834] (port=38472
 helo=mail-qt1-x834.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHYCj-0003lw-KB
 for grub-devel@gnu.org; Tue, 08 Feb 2022 16:39:20 -0500
Received: by mail-qt1-x834.google.com with SMTP id r14so288423qtt.5
 for <grub-devel@gnu.org>; Tue, 08 Feb 2022 13:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=tSokdj59gmqtypW3SzmSfKz4/+MGNrjqwZu3HUx20mQ=;
 b=FEpjHi95WwjPZAM9FofTYFDxyEugKIgWevKEdVnovs54xz5BpuQG7JgjGoHj8E1lzp
 S8DkGMznToxwYcvIUZT2/0I0myYMTJcwu7qAmeusukScZa0u5wdvsbZFEl/XTsXNYPGL
 lsPox116ch/9FmgIZ7E3xlJ8LnEXegeEpO3G0GlEfr8OluqlHDCu7kQm3+cvKlQCmNvC
 wXEnRnmnjUkqgXea4a4Dsm2h0FqA3cDHJ/nDoVxYd8BtBIMHo9oO6AQgKQFW2JIM9HSo
 wnBnLqTRl9XjzqW/9rYENXjcTSpLA+pmHYWQViQ6dA/p7Zx4upRZArVii8oGQPzoI6y0
 DwSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=tSokdj59gmqtypW3SzmSfKz4/+MGNrjqwZu3HUx20mQ=;
 b=46QSfQbeDYlXEqxKApsTw1+PuJuXFIs0NHqjC91mKNYo8Qeu5g6HAwFjtUMh/Y+iuu
 VnWDAT3ykZmjAknQutpI0cMUIfKoju07Niw8qokovl8GHClcDNBWKkutM+oGfP3oqSaa
 C5COv6s4efxbTkHnp8apGxw6/QW6BvpPnGYwA0gI0eNAhbVgtpA7wtQURUkHL0NqPonF
 F6BhSVyz0GjNoRhZ8YvcoKQfjRDs7HRpynozdpqKc3s0u1UeYGKC1yMF0Lh1PNv7UYep
 uupqlO9IpTC8ZdN1mQbKgp6egN1VBdpBDmCeOMuVU4t/eVNci0CKPRv2wD1ktu0uISzf
 VLBQ==
X-Gm-Message-State: AOAM532uIlRCbUIv6Yh2ApwmBvlp9COiUm03t6K9SLxdw/fhUyu12YEN
 qKzDqj/h2YpyqbezyHpOVTVwtw==
X-Google-Smtp-Source: ABdhPJwwYJ7Gfxd6MN4mCL2807llIniPuxZFDOWcsDgcqsrl5rQfEwPaYMHQoKJCATFkx4IU5rPYeA==
X-Received: by 2002:a05:622a:10f:: with SMTP id
 u15mr4292414qtw.339.1644356352505; 
 Tue, 08 Feb 2022 13:39:12 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id n2sm7780969qti.59.2022.02.08.13.39.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Feb 2022 13:39:12 -0800 (PST)
Date: Tue, 8 Feb 2022 15:38:45 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Axtens <dja@axtens.net>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, Vladimir
 'phcoder' Serbinenko <phcoder@gmail.com>, John Paul Adrian Glaubitz
 <glaubitz@physik.fu-berlin.de>
Subject: Re: [PATCH] Revert "iee1275/datetime: Fix off-by-1 error."
Message-ID: <20220208153845.087216b0@crass-HP-ZBook-15-G2>
In-Reply-To: <871r0e3qqq.fsf@dja-thinkpad.axtens.net>
References: <20220125021051.721464-1-development@efficientek.com>
 <871r0e3qqq.fsf@dja-thinkpad.axtens.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::834
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::834;
 envelope-from=development@efficientek.com; helo=mail-qt1-x834.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 08 Feb 2022 21:39:22 -0000

On Tue, 08 Feb 2022 15:51:41 +1100
Daniel Axtens <dja@axtens.net> wrote:

> Hi,
> 
> I tested a pseries guest under:
>  - qemu + KVM on a Power8 host with a fairly modern qemu
>  - qemu + TCG
> 
> Here the 'date' command simply reports "error: no cmos found", so
> this patch will have no impact on those platforms.

I suspect its the same on KVM and TCG because the machine definition is
the same and doesn't container either an RTC nor a CMOS. What confusing
to me is, don't these machines have clocks?

> 
> I also tested an LPAR on a Power8 PowerVM machine. In this case, before
> the patch, grub printed:
> 
> grub> date
> 2022-02-09 04:31:10 Wednesday
> 
> whereas on booting:
> 
> [dja@sauce ~]$ date -u
> Tue Feb  8 04:46:40 UTC 2022
> 
> After applying the patch, grub printed:
> 
> grub> date
> 2022-02-08 04:51:27 Tuesday
> 
> It seems the patch makes things better.

Great thanks Daniel for confirming this.

Glenn

> 
> Tested-by: Daniel Axtens <dja@axtens.net>
> 
> Kind regards,
> Daniel
> 
> Glenn Washburn <development@efficientek.com> writes:
> 
> > This is causing the test grub_cmd_date to fail because the returned date is
> > one day more than it should be.
> >
> > This reverts commit 607d66116a67e5a13eb0d46076f26dedc988e6a4.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> > Hi all,
> >
> > Reverting this commit allows the grub_cmd_date test to pass. It appears that
> > this commit is (now) causing an off-by-1 error in QEMU and the latest OpenBIOS.
> > What I'm unsure of is if the original commit is actually correct on real
> > hardware and that potentially OpenBIOS has a bug.
> >
> > Adrian and Daniel A, could you test the reverting of this commit on real
> > hardware and see if date does in fact produce the expected date (and do current
> > builds show a date one day ahead of what it should be)? Can anyone point to
> > documentation saying that the original commit is in fact what should
> > be done? If the issue is in OpenBIOS I'd like to have some documentation
> > to back up a bug report.
> >
> > Vladimir, do you have any thoughts on this?
> >
> > Glenn
> >
> > ---
> >  grub-core/lib/ieee1275/datetime.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/grub-core/lib/ieee1275/datetime.c b/grub-core/lib/ieee1275/datetime.c
> > index b81fba2ed..74578f15a 100644
> > --- a/grub-core/lib/ieee1275/datetime.c
> > +++ b/grub-core/lib/ieee1275/datetime.c
> > @@ -95,7 +95,7 @@ grub_get_datetime (struct grub_datetime *datetime)
> >  
> >    datetime->year = args.year;
> >    datetime->month = args.month;
> > -  datetime->day = args.day + 1;
> > +  datetime->day = args.day;
> >    datetime->hour = args.hour;
> >    datetime->minute = args.minute;
> >    datetime->second = args.second;
> > @@ -140,7 +140,7 @@ grub_set_datetime (struct grub_datetime *datetime)
> >  
> >    args.year = datetime->year;
> >    args.month = datetime->month;
> > -  args.day = datetime->day - 1;
> > +  args.day = datetime->day;
> >    args.hour = datetime->hour;
> >    args.minute = datetime->minute;
> >    args.second = datetime->second;
> > -- 
> > 2.27.0

