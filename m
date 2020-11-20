Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kg1y1-0007u2-OE
	for mharc-grub-devel@gnu.org; Fri, 20 Nov 2020 03:40:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50808)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kg1y0-0007sf-Gv
 for grub-devel@gnu.org; Fri, 20 Nov 2020 03:40:28 -0500
Received: from mail-lf1-x142.google.com ([2a00:1450:4864:20::142]:38411)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kg1xy-0004vM-Ht
 for grub-devel@gnu.org; Fri, 20 Nov 2020 03:40:28 -0500
Received: by mail-lf1-x142.google.com with SMTP id 74so12309940lfo.5
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 00:40:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=J5LLwSuI2VBSu1xmSqNGavItXLOxddwLtTRo4SDQCis=;
 b=OE3L9dRPgWEybxuL4cXAyF3nemnQYx1/0WhQ/6UjZ6qnst34nH5vdVIH6xPojGNars
 ClpAS7v0rG1+QyiQdmsKERmL0PhJx2O8ZYeoz72PkttISUp39i+nYltADKQIN2TwDSjR
 JFE1gox1juxIXimCnUIwcMeH8bSdewhuCwDVkfH9unJsS0M6XEFTnrV0TGqxSu09BjoJ
 yfoU4LoAIuqnErmUWicgWTFOb0ZD/dIQahWRVanbu7uWn6KKd0uquAFrsfbLkN/IQD2P
 TVS0EY6qvhtNV4lYjgvPkbjXufpOVZCmLM3vr95+GKLTE5CV9giUMYpSoNiW4vMQS58K
 InEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=J5LLwSuI2VBSu1xmSqNGavItXLOxddwLtTRo4SDQCis=;
 b=ffvLtdvgPQqWjGuYvkK8Eg8uiymgLKuujo7GEYywwLCcT8fTV5LWcJEXfS1Lw2dOjM
 iYetMSthQp9IFzlENn9eO5PWo/D9OFu3fhas+UYZQIUA1Bm7ukyxdu5w7oyzsSyApFZP
 UXPcwFvJVjpV/C5xJ+PpimrpJiuMk49EeAIpVxLB6nmWh2fAMl7qSBWMnynpaEaCckwv
 F6k+0aPI1kGgxgHUVhuH97H7X14ZM5wF6F2VDQVy5oeGqjzhzW37Sg+Cp2ewZpaWCqKx
 TzgNvFDUecSnWNEqMbT0oUGXBHePvC3+a42O2/pAM673yEEnpHiLasE2wtuwbLdpNkD4
 VZ9Q==
X-Gm-Message-State: AOAM531fFIOLKaujcG+Ln3uISMP0nXjD9KhwNpXpxqRnHiariILfsg8X
 6B1+B0ArMQp+ZwgD5AuKbcWVhw==
X-Google-Smtp-Source: ABdhPJxuLMq+QRPd9E1clLsntgOXi16gwYiTwg3StLH6TrhljHFzAjHQbqHRRCnz0nzEKADMGZHFsA==
X-Received: by 2002:ac2:490f:: with SMTP id n15mr7925286lfi.158.1605861624809; 
 Fri, 20 Nov 2020 00:40:24 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id c19sm266717lfr.182.2020.11.20.00.40.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 20 Nov 2020 00:40:24 -0800 (PST)
Date: Fri, 20 Nov 2020 02:40:14 -0600
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 10/15] luks2: Use more intuitive keyslot key instead
 of index when naming keyslot.
Message-ID: <20201120024014.65c3254d@crass-HP-ZBook-15-G2>
In-Reply-To: <X7D7CdbG+cIrdvi8@ncase>
References: <cover.1603148098.git.development@efficientek.com>
 <cover.1604723348.git.development@efficientek.com>
 <31b9f0b832994d1128fffc4614d332fc34c44d8a.1604723348.git.development@efficientek.com>
 <X7D7CdbG+cIrdvi8@ncase>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::142;
 envelope-from=development@efficientek.com; helo=mail-lf1-x142.google.com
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
X-List-Received-Date: Fri, 20 Nov 2020 08:40:28 -0000

On Sun, 15 Nov 2020 10:55:21 +0100
Patrick Steinhardt <ps@pks.im> wrote:

> On Fri, Nov 06, 2020 at 10:44:30PM -0600, Glenn Washburn wrote:
> > Use the keyslot key value in the keyslot json array rather than the
> > index of the keyslot in the json array. This is less confusing for
> > the end user. For example, say you have a LUKS2 device with a key
> > in slot 1 and slot 4. When using the password for slot 4 to unlock
> > the device, the messages using the index of the keyslot will
> > mention keyslot 1 (its a zero-based index). Furthermore, with this
> > change the keyslot number will align with the number used to
> > reference the keyslot when using the --key-slot argument to
> > cryptsetup.
> > 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/luks2.c | 27 ++++++++++++++++-----------
> >  1 file changed, 16 insertions(+), 11 deletions(-)
> > 
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index 9b171bf9d..ca830d73b 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -65,6 +65,7 @@ typedef struct grub_luks2_header
> > grub_luks2_header_t; 
> >  struct grub_luks2_keyslot
> >  {
> > +  grub_uint64_t slot_key;
> >    grub_int64_t key_size;
> >    grub_int64_t priority;
> >    struct
> > @@ -103,6 +104,7 @@ typedef struct grub_luks2_keyslot
> > grub_luks2_keyslot_t; 
> >  struct grub_luks2_segment
> >  {
> > +  grub_uint64_t slot_key;
> >    grub_uint64_t offset;
> >    const char	*size;
> >    const char	*encryption;
> > @@ -112,6 +114,7 @@ typedef struct grub_luks2_segment
> > grub_luks2_segment_t; 
> >  struct grub_luks2_digest
> >  {
> > +  grub_uint64_t slot_key;
> >    /* Both keyslots and segments are interpreted as bitfields here
> > */ grub_uint64_t	keyslots;
> >    grub_uint64_t	segments;
> > @@ -259,12 +262,12 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,
> > grub_luks2_digest_t *d, grub_luks2_s {
> >    grub_json_t keyslots, keyslot, digests, digest, segments,
> > segment; grub_size_t i, size;
> > -  grub_uint64_t keyslot_key, digest_key, segment_key;
> > +  grub_uint64_t digest_key, segment_key;
> >  
> >    /* Get nth keyslot */
> >    if (grub_json_getvalue (&keyslots, root, "keyslots") ||
> >        grub_json_getchild (&keyslot, &keyslots, keyslot_idx) ||
> > -      grub_json_getuint64 (&keyslot_key, &keyslot, NULL) ||
> > +      grub_json_getuint64 (&k->slot_key, &keyslot, NULL) ||
> >        grub_json_getchild (&keyslot, &keyslot, 0) ||
> >        luks2_parse_keyslot (k, &keyslot))
> >      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > keyslot index %"PRIuGRUB_SIZE, keyslot_idx); @@ -281,11 +284,12 @@
> > luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t *d,
> > grub_luks2_s luks2_parse_digest (d, &digest)) return grub_error
> > (GRUB_ERR_BAD_ARGUMENT, "Could not parse digest index
> > %"PRIuGRUB_SIZE, i); 
> > -      if ((d->keyslots & (1 << keyslot_key)))
> > +      d->slot_key = digest_key;
> > +      if ((d->keyslots & (1 << k->slot_key)))
> 
> For my own understanding: why don't you directly parse the digest key
> into the structure as you do for the keyslot? That'd also allow us to
> get rid of the `digest_key` and `segment_key` variables.
> 
> Patrick

Thanks for pointing that out.  I was only thinking about the keyslot
key because that's what was needed in luks2_recover_key.  I'll fix that.

> 
> >  	break;
> >      }
> >    if (i == size)
> > -      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for
> > keyslot \"%"PRIuGRUB_UINT64_T"\"", keyslot_key);
> > +      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for
> > keyslot \"%"PRIuGRUB_UINT64_T"\"", k->slot_key); 
> >    /* Get segment that matches the digest. */
> >    if (grub_json_getvalue (&segments, root, "segments") ||
> > @@ -299,6 +303,7 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,
> > grub_luks2_digest_t *d, grub_luks2_s luks2_parse_segment (s,
> > &segment)) return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not
> > parse segment index %"PRIuGRUB_SIZE, i); 
> > +      s->slot_key = segment_key;
> >        if ((d->segments & (1 << segment_key)))
> >  	break;
> >      }
> > @@ -599,11 +604,11 @@ luks2_recover_key (grub_disk_t source,
> >  
> >        if (keyslot.priority == 0)
> >  	{
> > -	  grub_dprintf ("luks2", "Ignoring keyslot
> > %"PRIuGRUB_SIZE" due to priority\n", i);
> > +	  grub_dprintf ("luks2", "Ignoring keyslot
> > %"PRIuGRUB_UINT64_T" due to priority\n", keyslot.slot_key);
> > continue; }
> >  
> > -      grub_dprintf ("luks2", "Trying keyslot %"PRIuGRUB_SIZE"\n",
> > i);
> > +      grub_dprintf ("luks2", "Trying keyslot
> > %"PRIuGRUB_UINT64_T"\n", keyslot.slot_key); 
> >        /* Set up disk according to keyslot's segment. */
> >        crypt->offset_sectors = grub_divmod64 (segment.offset,
> > segment.sector_size, NULL); @@ -618,16 +623,16 @@ luks2_recover_key
> > (grub_disk_t source, (const grub_uint8_t *) passphrase, grub_strlen
> > (passphrase)); if (ret)
> >  	{
> > -	  grub_dprintf ("luks2", "Decryption with keyslot
> > %"PRIuGRUB_SIZE" failed: %s\n",
> > -			i, grub_errmsg);
> > +	  grub_dprintf ("luks2", "Decryption with keyslot
> > %"PRIuGRUB_UINT64_T" failed: %s\n",
> > +			keyslot.slot_key, grub_errmsg);
> >  	  continue;
> >  	}
> >  
> >        ret = luks2_verify_key (&digest, candidate_key,
> > keyslot.key_size); if (ret)
> >  	{
> > -	  grub_dprintf ("luks2", "Could not open keyslot
> > %"PRIuGRUB_SIZE": %s\n",
> > -			i, grub_errmsg);
> > +	  grub_dprintf ("luks2", "Could not open keyslot
> > %"PRIuGRUB_UINT64_T": %s\n",
> > +			keyslot.slot_key, grub_errmsg);
> >  	  continue;
> >  	}
> >  
> > @@ -635,7 +640,7 @@ luks2_recover_key (grub_disk_t source,
> >         * TRANSLATORS: It's a cryptographic key slot: one element
> > of an array
> >         * where each element is either empty or holds a key.
> >         */
> > -      grub_printf_ (N_("Slot %"PRIuGRUB_SIZE" opened\n"), i);
> > +      grub_printf_ (N_("Slot %"PRIuGRUB_UINT64_T" opened\n"),
> > keyslot.slot_key); 
> >        candidate_key_len = keyslot.key_size;
> >        break;
> > -- 
> > 2.27.0
> > 

