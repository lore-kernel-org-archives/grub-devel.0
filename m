Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1Gf4-0006Bf-Ua
	for mharc-grub-devel@gnu.org; Thu, 30 Jul 2020 18:04:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37422)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1Gf0-0006BO-Dg
 for grub-devel@gnu.org; Thu, 30 Jul 2020 18:04:23 -0400
Received: from mail-pj1-x1041.google.com ([2607:f8b0:4864:20::1041]:39442)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k1Gey-0000CM-Bw
 for grub-devel@gnu.org; Thu, 30 Jul 2020 18:04:22 -0400
Received: by mail-pj1-x1041.google.com with SMTP id f9so5844754pju.4
 for <grub-devel@gnu.org>; Thu, 30 Jul 2020 15:04:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=r2Zew1tOK/UrNM6pZaaLgieC9OWxr8eVk5Zpldz3sUg=;
 b=wr7yxyv8kliUsV8GgPjj9I4JjBrXqRMBZlz6S6f0suXApU8ImeyadhqddcLmfIucbT
 BmDvoG/Biw/xvyY6d/IHUOkH/WDHpXw836aMCebJoKcT4M5ULRxTFujgN3OLJPhEbuaX
 9RRKjqekPsJ+OIi9YZwcwDgOcnLtnyLpTQQSw6pcEXoZc/EHlDKgQ+8C6SqmEpyWHycP
 UE//dUoFtY7GgHGoev1kurzPn2daoCUiKS0EBWk64Bei577PVYgUv0uK7rast+oJWeW7
 kjN8YWIRdMS9AEi4Rt0VDRdht/Io7DWAib3JM84G09BSGNScwriPUtzKYTfGUjYP713N
 d3VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=r2Zew1tOK/UrNM6pZaaLgieC9OWxr8eVk5Zpldz3sUg=;
 b=S7E45laETGLzrDMMT0R7DnyPD8FGKYJsmL874ZQf7srcax5jfyAuihCGGhaikFR+YD
 57VCGPWGaBn3688+9oOAHWeJUa2TGSTJIDZagOVpt/XBGOmMGkwaE7bBye3IwWYwWsbU
 9j4supZOEl/BVHN9seHUcpEHFHv5t31WVN9kmx0b0ODkG0OTLbahNhS5Tj99cg5hzfZe
 znORcW5O5tiYAmNwffiMAh8sFWpOsOmkpD+VSC0274jr3rXnMoYDTYxmL2tbpQB7x3se
 ucPH1qnsSI7JDgPD59X+xUl2o/Np8P8iAECpKsuR/yc9uTx8MwWpFuGT4xhV+DvlCzRE
 271A==
X-Gm-Message-State: AOAM533eisV4csD9rM2NHbtRb3teSPvmhqmzNtXF9mZhggEJ5WtVYScY
 XXKGkK/o/a6UNqYT8gjvwUW1cA==
X-Google-Smtp-Source: ABdhPJy2Jw1hyxIXJxorzkrLPX75l8rjcGYjNSIqi7fC46NiZUgS4TkN2YY1GK+kABcylqofpzM1mQ==
X-Received: by 2002:a17:90a:3044:: with SMTP id
 q4mr1022298pjl.81.1596146658280; 
 Thu, 30 Jul 2020 15:04:18 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id y23sm7248685pfb.66.2020.07.30.15.04.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 30 Jul 2020 15:04:18 -0700 (PDT)
Date: Thu, 30 Jul 2020 17:04:06 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH 17/17] luks2: Fix use of incorrect index and some error
 messages.
Message-ID: <20200730170406.16edd572@crass-HP-ZBook-15-G2>
In-Reply-To: <20200730202241.GA1169@xps.pks.im>
References: <cover.1596056714.git.development@efficientek.com>
 <ec23ef4b5fd6c17e0ead60cf2496cc5cdeb1b3a2.1596056714.git.development@efficientek.com>
 <20200730202241.GA1169@xps.pks.im>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1041;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1041.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Thu, 30 Jul 2020 22:04:24 -0000

On Thu, 30 Jul 2020 22:22:41 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Wed, Jul 29, 2020 at 04:50:22PM -0500, development@efficientek.com
> wrote:
> > From: Glenn Washburn <development@efficientek.com>
> > 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/luks2.c | 14 +++++++-------
> >  1 file changed, 7 insertions(+), 7 deletions(-)
> > 
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index 44a73d2b8..48600db68 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -277,34 +277,34 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,
> > grub_luks2_digest_t *d, grub_luks2_s return grub_error
> > (GRUB_ERR_BAD_ARGUMENT, "Could not get digests"); for (j = 0; j <
> > size; j++) {
> > -      if (grub_json_getchild (&digest, &digests, i) ||
> > +      if (grub_json_getchild (&digest, &digests, j) ||
> >            grub_json_getchild (&digest, &digest, 0) ||
> >            luks2_parse_digest (d, &digest))
> > -	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > digest %"PRIuGRUB_SIZE, i);
> > +	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > digest %"PRIuGRUB_SIZE, j); 
> >        if ((d->keyslots & (1 << idx)))
> >  	break;
> >      }
> >    if (j == size)
> > -      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for
> > keyslot %"PRIuGRUB_SIZE);
> > +      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for
> > keyslot %"PRIuGRUB_SIZE, i);
> 
> These look correct to me.

Are you saying that the original code or my changes look correct here?

> >    /* Get segment that matches the digest. */
> >    if (grub_json_getvalue (&segments, root, "segments") ||
> >        grub_json_getsize (&size, &segments))
> >      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not get
> > segments");
> > -  for (j = 0; j < size; j++)
> > +  for (i = j, j = 0; j < size; j++)
> 
> Why do we reassign `i = j` here? I think it's to fix the "No segment
> for digest" message below which previously referred to the wrong
> digest, right? I think we should just stop using `i` and `j` here. If
> we renamed them `keyslot_index` and `digest_index`, respectively, and
> only use `i` as a loop variable, then the code would be much easier
> to read.

Yep, I was just trying to make minimal changes. I'll update the patch
set with these suggestions.

> >      {
> > -      if (grub_json_getchild (&segment, &segments, i) ||
> > +      if (grub_json_getchild (&segment, &segments, j) ||
> >  	  grub_json_getuint64 (&idx, &segment, NULL) ||
> >  	  grub_json_getchild (&segment, &segment, 0) ||
> >            luks2_parse_segment (s, &segment))
> > -	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > segment %"PRIuGRUB_SIZE, i);
> > +	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > segment %"PRIuGRUB_SIZE, j); 
> >        if ((d->segments & (1 << idx)))
> >  	break;
> >      }
> >    if (j == size)
> > -    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for
> > digest %"PRIuGRUB_SIZE);
> > +    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for
> > digest %"PRIuGRUB_SIZE, i); 
> >    return GRUB_ERR_NONE;
> >  }
> > -- 
> > 2.25.1
> > 

