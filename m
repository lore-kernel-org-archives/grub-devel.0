Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mktT7-0005nS-Gg
	for mharc-grub-devel@gnu.org; Wed, 10 Nov 2021 14:41:13 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46432)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mktT5-0005n0-GA
 for grub-devel@gnu.org; Wed, 10 Nov 2021 14:41:11 -0500
Received: from [2607:f8b0:4864:20::d34] (port=39894
 helo=mail-io1-xd34.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mktT0-0007ar-RZ
 for grub-devel@gnu.org; Wed, 10 Nov 2021 14:41:11 -0500
Received: by mail-io1-xd34.google.com with SMTP id c3so4157285iob.6
 for <grub-devel@gnu.org>; Wed, 10 Nov 2021 11:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=kftROyy8jcnpCCHSbiCblQpIvM2yFN1sIn0FYd6vFGg=;
 b=BzrXO6WEbZSIelYIJM4cshx7to+ER8H0OVnafFl3ik0DR2O6xTOCp0VHJdN4q8mM64
 c5XaR+IGjnnUz4fKaRH8REvMBQsZZEmyks14vn/Lu3sy504440jeC7/sWxFYkfoNnmNh
 b5kpSY9k4xIwvM1VPffM3CHQ/WsChBwhMiG7KvRG3ZjmaeFcQbjJbHxsbZDmTfpyEhSS
 PAgaSyZyc/41ZbHZ6ymHaCCfwlOyaEYgfcaXDF2qFMdwgucJ7Bv6LsWjBnn0hB94dD/S
 18M0ts7QQKt24AScNHi48az+eNg70V1OVLrbVpkXKzn9AZRKn1a6nwZ5vZxsWqfI3oPa
 dY5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=kftROyy8jcnpCCHSbiCblQpIvM2yFN1sIn0FYd6vFGg=;
 b=o4iFWa3XkOydSQM9h+AH33d/RBpPpEolZrFNBPw1B0eHtKuijGXIOwjnu/s41kyp7g
 OyF2Ex8uNGZTeIZxZTyDe4CEerZes8fSRGMIn9c8qL9knK6QFb2t+TiLgES7iW0CNxHs
 NLca3/NWDQFjJEnUoCfP2iKHypvBCxqyDdozOiTEz9CDuwreQypa+zfgJIUJqz3wDCWh
 u/NgFj/8VLBVzfJUGUk7wuyV9/WKdbs2tG/ATFTxpSVom+9AU1iugwTV2gePl8OGy8e2
 5TlVy1N+4s7w+tC67GOvsyqPIW6JZsyQIGiedRdKUOngEHe9ILIFkG+UufbKZGjAahpc
 fxYg==
X-Gm-Message-State: AOAM5339Wtt9QCB5JXApqDVDr8jauc/sWENiWU6394yIlTSaGRi/9x8m
 GKh5m7h8odsQ3PJFal8dNlhhiIUaCo35gA==
X-Google-Smtp-Source: ABdhPJxVUdXqUsqzrKb1oo7gETQ72LjCfgYw20ZubW10/03SxuP1hA96U2/+STv0LBUl1WlvF+v+/w==
X-Received: by 2002:a37:3d6:: with SMTP id 205mr1574664qkd.250.1636572921578; 
 Wed, 10 Nov 2021 11:35:21 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id l1sm364746qkp.65.2021.11.10.11.35.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 10 Nov 2021 11:35:21 -0800 (PST)
Date: Wed, 10 Nov 2021 13:35:12 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org, leif@nuviainc.com,
 stefanb@linux.ibm.com, ps@pks.im
Subject: Re: [PATCH 17/19] [not for merge] print more debug info in mm
Message-ID: <20211110133512.03537798@crass-HP-ZBook-15-G2>
In-Reply-To: <20211110134707.knufmmegnfnq3h2y@tomti.i.net-space.pl>
References: <20211012073008.4059133-1-dja@axtens.net>
 <20211012073008.4059133-18-dja@axtens.net>
 <20211110134707.knufmmegnfnq3h2y@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::d34
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::d34;
 envelope-from=development@efficientek.com; helo=mail-io1-xd34.google.com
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
X-List-Received-Date: Wed, 10 Nov 2021 19:41:11 -0000

On Wed, 10 Nov 2021 14:47:07 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> CC-ing Glenn...
> 
> On Tue, Oct 12, 2021 at 06:30:06PM +1100, Daniel Axtens wrote:
> > This is handy for debugging - I'm including it in case anyone else hacking
> > on this area finds it helpful.
> >
> > Signed-off-by: Daniel Axtens <dja@axtens.net>
> > ---
> >  grub-core/kern/mm.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> > index 58d5b89e8860..811df1ab5ebb 100644
> > --- a/grub-core/kern/mm.c
> > +++ b/grub-core/kern/mm.c
> > @@ -135,6 +135,9 @@ grub_mm_init_region (void *addr, grub_size_t size)
> >    for (p = &grub_mm_base, q = *p; q; p = &(q->next), q = *p)
> >      {
> >        /* Does this region come _before_ an existing region? */
> > +      grub_printf ("Extending w/ before %p + %" PRIxGRUB_SIZE " + %" PRIxGRUB_SIZE " = %p ? %s\n",
> > +		 (grub_uint8_t *)addr, size, q->pre_size, (grub_uint8_t *)q,
> > +		 (grub_uint8_t *)addr + size + q->pre_size == (grub_uint8_t *) q ? "yes" : "no");
> 
> I think this kind of messages can be useful. Same applies to patch #18.
> Though I would use grub_dprintf() instead which should be wrapped with
> #ifdef MM_DEBUG. However, we have to be very careful with printing any
> messages from mm and do not exeecec 255 chars message length. If we go
> above that limit then we will trigger dynamic allocation in grub_dprintf()
> from mm which may lead to a recursion...
> 
> Additionally, I think Glenn's patch allowing us to disable logging from
> certain subsystem would be useful here. Glenn, could you take a look at
> it once again?

Yes, I'm planning on it. Its been low priority for me and this month is
very busy fo me IRL. I don't think my patches should hold this up
though (or would this cause way to much logs if one didn't want them?)

Glenn

