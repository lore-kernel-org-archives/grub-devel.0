Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kg1xk-0007k7-2m
	for mharc-grub-devel@gnu.org; Fri, 20 Nov 2020 03:40:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50672)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kg1xh-0007jr-Mr
 for grub-devel@gnu.org; Fri, 20 Nov 2020 03:40:10 -0500
Received: from mail-lf1-x144.google.com ([2a00:1450:4864:20::144]:36139)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kg1xZ-0004hZ-W6
 for grub-devel@gnu.org; Fri, 20 Nov 2020 03:40:08 -0500
Received: by mail-lf1-x144.google.com with SMTP id f11so12328111lfs.3
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 00:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=SSulXwoS4SuWC3mdm1e1cDotbmnJ7BJaQCbtlt1pjRM=;
 b=trjedOSspesS5F4ND9uD39HMuCbVO2m1+zsU9Hild17zBRCE1QS/n6Js5Pj5qxIzP1
 HNgHZbgfOqgPVOyaga38mmYMhPeSJhqNs7ctZ46yaM5cybc/he2tZfyOsd2TPFf0nNWc
 jTa4n/vf0rkjGKbAVXy5jg0iEU/RalGBx1prGk7+L4fvM/i1DGecvH7GJVqhdoDaS5FD
 gBuDPi4UEg2giQYcOV9yw4/Mc1jZLALz/kvO/cWeoZ4/nNvSXhRWLezd0EnPIG0hzPdU
 QWoVhfcmnjB/Hsk1X9+hN1FkP8Vp7PrQcRG970NsWirpgWS6jOapkXNT5EV6nJggfpWj
 vIbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=SSulXwoS4SuWC3mdm1e1cDotbmnJ7BJaQCbtlt1pjRM=;
 b=ACtpivUDlmNw/4zLlD6kqfGiHVibBEKGMXUXqXHhD5zSkI6uF3szj8XCCspuDXp4NK
 TWx3mzn4qixbLa546uTtoVa56oQOZDqmy5WIgzxF/g1iJDOKn0sGDxR33POh83lzAYPi
 IjcMD5pIuE8QVTcEQFx61xfb6TZPJBs7Ukoe5hdXmw/ZqSu7Q3clke3k7FNbQ4nUdeeo
 w0dsByf6MY/LVssLLYYx37ZUtosYzWVfjEIHCHNYsZjdz2ndc6qbRlSAHIQyIjXT1KsV
 mozCacmRiP3NfBZ6AEBYiMnQk6L8FyY3kYL+LRJR6inw49Ozuq0wUaYjDJEx5zM2Y6DS
 G/bQ==
X-Gm-Message-State: AOAM531+rrOAQZNtdVoPUOm/IlI9FcDCeY1b/pxEcjh961BcrIRvqM6S
 EQE7+bvuob3JVJeYJenbhGT1Dw==
X-Google-Smtp-Source: ABdhPJzuWRR8nrpxKihcTPyJ0u5ovnkxT4zOvE895qEfKwTnPWveziWCdRQcTCPR3zN658/4wLB5Ew==
X-Received: by 2002:a05:6512:3118:: with SMTP id
 n24mr7140493lfb.292.1605861599820; 
 Fri, 20 Nov 2020 00:39:59 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id v28sm268769lfo.43.2020.11.20.00.39.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 20 Nov 2020 00:39:59 -0800 (PST)
Date: Fri, 20 Nov 2020 02:39:45 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Patrick Steinhardt <ps@pks.im>, grub-devel@gnu.org
Subject: Re: [PATCH v4 08/15] luks2: Split idx into three variables:
 keyslot_key, digest_key, segment_key.
Message-ID: <20201120023945.2ac1088e@crass-HP-ZBook-15-G2>
In-Reply-To: <20201117134739.zhgowbuw4rf7g6xf@tomti.i.net-space.pl>
References: <cover.1603148098.git.development@efficientek.com>
 <cover.1604723348.git.development@efficientek.com>
 <b3b361c49aa781c11cf6e9580080ba1be8e7f2ed.1604723348.git.development@efficientek.com>
 <X7D5dUJ9cr9CjXo/@ncase>
 <20201117134739.zhgowbuw4rf7g6xf@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::144;
 envelope-from=development@efficientek.com; helo=mail-lf1-x144.google.com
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
X-List-Received-Date: Fri, 20 Nov 2020 08:40:10 -0000

On Tue, 17 Nov 2020 14:47:39 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Sun, Nov 15, 2020 at 10:48:37AM +0100, Patrick Steinhardt wrote:
> > On Fri, Nov 06, 2020 at 10:44:28PM -0600, Glenn Washburn wrote:
> > > Introduce new variables keyslot_key, digest_key, and segment_key
> > > which represent the integer key of the item in the respective
> > > associative array when looping over the array items. This
> > > replaces using a generically named variable named "idx" used for
> > > all three values.
> > >
> > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > ---
> > >  grub-core/disk/luks2.c | 11 ++++++-----
> > >  1 file changed, 6 insertions(+), 5 deletions(-)
> > >
> > > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > > index d96764a02..1a4034f28 100644
> > > --- a/grub-core/disk/luks2.c
> > > +++ b/grub-core/disk/luks2.c
> > > @@ -259,12 +259,12 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,
> > > grub_luks2_digest_t *d, grub_luks2_s {
> > >    grub_json_t keyslots, keyslot, digests, digest, segments,
> > > segment; grub_size_t i, size;
> > > -  grub_uint64_t idx;
> > > +  grub_uint64_t keyslot_key, digest_key, segment_key;
> > >
> > >    /* Get nth keyslot */
> > >    if (grub_json_getvalue (&keyslots, root, "keyslots") ||
> > >        grub_json_getchild (&keyslot, &keyslots, keyslot_idx) ||
> > > -      grub_json_getuint64 (&idx, &keyslot, NULL) ||
> > > +      grub_json_getuint64 (&keyslot_key, &keyslot, NULL) ||
> > >        grub_json_getchild (&keyslot, &keyslot, 0) ||
> > >        luks2_parse_keyslot (k, &keyslot))
> > >      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > > keyslot %"PRIuGRUB_SIZE, keyslot_idx); @@ -276,11 +276,12 @@
> > > luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t
> > > *d, grub_luks2_s for (i = 0; i < size; i++) {
> > >        if (grub_json_getchild (&digest, &digests, i) ||
> > > +	  grub_json_getuint64 (&digest_key, &digest, NULL) ||
> > >            grub_json_getchild (&digest, &digest, 0) ||
> > >            luks2_parse_digest (d, &digest))
> > >  	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not
> > > parse digest %"PRIuGRUB_SIZE, i);
> > >
> > > -      if ((d->keyslots & (1 << idx)))
> > > +      if ((d->keyslots & (1 << keyslot_key)))
> >
> > It's a bit confusing that this commit introduces `digest_key`, which
> > isn't used at all right now. It makes sense considering its being
> > used in the subsequent commit, but it would've helped if this was
> > pointed out in the commit message.
> 
> Yeah, I think the digest_key change should be dropped from this patch.
> 
> Daniel

Ok, I'll add it to the following, 09, patch in this series.

Glenn


