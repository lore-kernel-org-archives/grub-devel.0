Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n4rhF-0003Dw-Bq
	for mharc-grub-devel@gnu.org; Tue, 04 Jan 2022 16:50:21 -0500
Received: from eggs.gnu.org ([209.51.188.92]:32798)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n4rh6-0003Cf-QJ
 for grub-devel@gnu.org; Tue, 04 Jan 2022 16:50:14 -0500
Received: from [2607:f8b0:4864:20::72e] (port=37861
 helo=mail-qk1-x72e.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n4rh3-0004J8-Fa
 for grub-devel@gnu.org; Tue, 04 Jan 2022 16:50:11 -0500
Received: by mail-qk1-x72e.google.com with SMTP id t66so24850894qkb.4
 for <grub-devel@gnu.org>; Tue, 04 Jan 2022 13:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=T2dEW4i7CKiZhWj+UDliJ7uD5JPYHG0E52NzPH4ls9I=;
 b=4KhW3gjE21H8TlsB1sIYT+WxR+if/rb/ONeOtrzlYqqTQdT/72TzulIiAlXcwNglDf
 K8sm4VL2aXmCDXDm2/Ny1zCoqghlPbiCQflQgD5mR3+JeVxbhw5ZPg8JxV0xwPyXo2ff
 ZJYhfq6R2aDhUMSN4onVMki+Xidinc+SBsdrYRiwb61vmgcpuBY+qtIX1thvR4eSF5uU
 QlGzhRyZvQ/VdYSC/VadqFRQbudgBve5o/1m9lhYGr+CiDjFy0x33RWJ5mVSVY61aUUG
 35zlB0s+E6a6P0iRJH00T4KfVPb1kDB1GPoyuwaob8P0hf9mJE+d/F62+zEk2XIPyIYA
 zaKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=T2dEW4i7CKiZhWj+UDliJ7uD5JPYHG0E52NzPH4ls9I=;
 b=O7HWV7hthl6Ah5Uj4kuteVS5qNTkmBKq3x4+/XIC5yiH6GObfEBxldqAR/L+Lzah1k
 PxJJKlBLRkRNB4mbzqsR1+jEM8ihb+Gb2ovTRN4MUdm1/K/nU4Uc7Z87yGLDi3eNQ7Bk
 U29sk1cfZqn+XPH81ASTTZDnFHR6FHpmOcT4/ODBjnHAlLxdYOHRjHOOedWMHaZonop8
 oMKzaAlspDeYGxsdk16KbxSXAnCAZFoO6MywCUQKCPQG5OdbMQtEdtVBpJex8drWxuAv
 57juWpvo6OKsUrXQMTNrbuaaoZ3Fk54DKHdjroIm1ISSPft+skiQ2C9klwLYsSZSqSVA
 TRGg==
X-Gm-Message-State: AOAM531cr7xDi8RycPglF7Ve/QlrQkJy9gv/54sRw+vZif9VPDZCAm2x
 OavUjjdsyrOiEYcf1bgOU8N2Eg==
X-Google-Smtp-Source: ABdhPJxXtFJRrSU4gGvdSar/35Tr2kCzCk9VWctwGCfhht4sGFnuHpqysAArHXK4z+UfKw5NECS/Iw==
X-Received: by 2002:a05:620a:20c5:: with SMTP id
 f5mr35754024qka.415.1641333006901; 
 Tue, 04 Jan 2022 13:50:06 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id h16sm35859092qtx.20.2022.01.04.13.50.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 04 Jan 2022 13:50:06 -0800 (PST)
Date: Tue, 4 Jan 2022 15:49:58 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Cc: Dmitry <reagentoo@gmail.com>, Denis 'GNUtoo' Carikli
 <GNUtoo@cyberdimension.org>, Patrick Steinhardt <ps@pks.im>, John Lane
 <john@lane.uk.net>
Subject: Re: [PATCH v8 5/7] cryptodisk: enable the backends to implement key
 files
Message-ID: <20220104154958.27ab72b7@crass-HP-ZBook-15-G2>
In-Reply-To: <20220104154619.2aa0a4bb@crass-HP-ZBook-15-G2>
References: <cover.1641092534.git.development@efficientek.com>
 <ded97bfa385a301d51978a78f50f5846cc096d01.1641092534.git.development@efficientek.com>
 <20220104154619.2aa0a4bb@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72e
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
X-Spam_score_int: 8
X-Spam_score: 0.8
X-Spam_bar: /
X-Spam_report: (0.8 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 04 Jan 2022 21:50:15 -0000

On Tue, 4 Jan 2022 15:46:19 -0600
Glenn Washburn <development@efficientek.com> wrote:

> Also from Dmitry.
> 
> On Tue, 4 Jan 2022 21:25:14 +0300
> Dmitry <reagentoo@gmail.com> wrote:
> 
> > From: John Lane <john@lane.uk.net>
> > 
> > Signed-off-by: John Lane <john@lane.uk.net>
> > GNUtoo@cyberdimension.org: rebase, patch split, small fixes, commit message
> > Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
> > development@efficientek.com: rebase and rework to use cryptomount arg passing
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 83 +++++++++++++++++++++++++++++++++++++
> >  include/grub/cryptodisk.h   |  2 +
> >  include/grub/file.h         |  2 +
> >  3 files changed, 87 insertions(+)
> > 
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index e90f680f0..ea8ed20e2 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -43,6 +43,9 @@ static const struct grub_arg_option options[] =
> >      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0},
> >      {"password", 'p', 0, N_("Password to open volumes."), 0, ARG_TYPE_STRING},
> >      {"header", 'H', 0, N_("Read header from file"), 0, ARG_TYPE_STRING},
> > +    {"keyfile", 'k', 0, N_("Key file"), 0, ARG_TYPE_STRING},
> 
> You have custom options --header, --keyfile. I suggest renaming in a
> similar 
> way as in cryptsetup(8) - --header, --key-file, (--master-key-file)

I think sounds reasonable. I'll change this in the next version unless
I hear a good reason not too.

Glenn

