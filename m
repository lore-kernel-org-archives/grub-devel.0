Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kUDzv-0002Ux-7H
	for mharc-grub-devel@gnu.org; Sun, 18 Oct 2020 15:05:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54738)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kUDzs-0002U7-Ti
 for grub-devel@gnu.org; Sun, 18 Oct 2020 15:05:36 -0400
Received: from mail-ot1-x343.google.com ([2607:f8b0:4864:20::343]:38668)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kUDzq-00006S-Lg
 for grub-devel@gnu.org; Sun, 18 Oct 2020 15:05:36 -0400
Received: by mail-ot1-x343.google.com with SMTP id i12so8387552ota.5
 for <grub-devel@gnu.org>; Sun, 18 Oct 2020 12:05:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=bCsrbzIRYkt+Cl1s/6SuF9EvDaOmZOuxkxvH5TPk74s=;
 b=BiGlZq7SRroZdjUjR3mR09EQDE4sieVUrjVIcmCjs20qPMpsSBlumq2vnjVNJqhvbK
 iCbmSq5Fe+Q0xkJ9jn4C5W1D8aXVmsfP+sadicJuu3XX7gjW1BBtjLwLQIS28Ue/+80V
 +HX5KCmkj56xTddWle3Q56gTpfS3hMjLHTivdLUUIvF4GJNKP9g0WR0fiRcZ4kSHyfZO
 jDgh3jgCWG3xSUnXVi9i4VPPrSoBEi4kY9j6Xx8mLjkxjS+j6VtWsgRuMNHiFmguTNsi
 XjQKRh0CMryCA9b4TJ8i9HTmOF3D4KFPPjBKCr9uYvEivgY1fUZnC4GVuKMFz/2Qsuu1
 ggJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=bCsrbzIRYkt+Cl1s/6SuF9EvDaOmZOuxkxvH5TPk74s=;
 b=iApht8h5c1bZSkoNhB9qbbcrX4q3eR7n0GcFRSCfE8U2ybpXsfd9CFsabVYz2f4u8t
 UqxiKhAe+euPXefYM973CS+6UCmv1EDNpCkFwVLcdUE7H9zEQWrds8Gr8aCbVQTGTnuh
 D06+ruTpjNIKeZ1mW4MLjxkIm+jd3EITEMu/a+N4d/GHlHbTb8q9KcDJMg2yfyk4V1rG
 qUaRZmDIbn2+Bo2aeMMITDPHNuCZX/IyuGKaElB9b17aUH2jJEix2emb/UrUESJTgnVQ
 3d+E+R3GHqeUSKr5fko1XKh/dDaHm7P21ZPcJlLcXQEo3GnWrJOoc7PXo4ARWqi6ntg5
 Pvcw==
X-Gm-Message-State: AOAM530tYUaW7D1zWx95xfbrKW1xiF9ERiUL53+CEwiEfzv5dN9Spuof
 lO+qhc02qfXTyQNI9OQ0ZIqRV+BFG6eGCWY4
X-Google-Smtp-Source: ABdhPJyudUgdlRyGZ48ksP4hDMWe7gYSYceabKCIOb3zsz2vV9PcX9UTc6gp2hUTjNoJotPlNJMm4g==
X-Received: by 2002:a9d:7a46:: with SMTP id z6mr2111734otm.170.1603047933048; 
 Sun, 18 Oct 2020 12:05:33 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2
 (47-218-232-180.bcstcmtk03.res.dyn.suddenlink.net. [47.218.232.180])
 by smtp.gmail.com with ESMTPSA id f124sm2957359oia.27.2020.10.18.12.05.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 18 Oct 2020 12:05:32 -0700 (PDT)
Date: Sun, 18 Oct 2020 14:05:29 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 03/10] luks2: Use more intuitive keyslot key instead
 of index when naming keyslot.
Message-ID: <20201018140529.22758da5@crass-HP-ZBook-15-G2>
In-Reply-To: <20201009094415.GB2088@tanuki>
References: <cover.1601765266.git.development@efficientek.com>
 <e2433b8ab23c7d085e1ad53762dfc9f230b201f7.1601765266.git.development@efficientek.com>
 <20201009094415.GB2088@tanuki>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::343;
 envelope-from=development@efficientek.com; helo=mail-ot1-x343.google.com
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
X-List-Received-Date: Sun, 18 Oct 2020 19:05:37 -0000

On Fri, 9 Oct 2020 11:44:15 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Sat, Oct 03, 2020 at 05:55:27PM -0500, Glenn Washburn wrote:
> > Use the keyslot key value in the keyslot json array rather than the
> > index of the keyslot in the json array. This is less confusing for
> > the end user. For example, say you have a LUKS2 device with a key
> > in slot 1 and slot 4. When using the password for slot 4 to unlock
> > the device, the messages using the index of the keyslot will
> > mention keyslot 1 (its a zero-based index). Furthermore,with this
> > change the keyslot number will align with the number used to
> > reference the keyslot when using the --key-slot argument to
> > cryptsetup.
> 
> The rationale does make sense to me, but I'm not sure I like cramming
> this information into another out-parameter. The result feels a bit
> hard to read to me and is not immediately obvious. How about we
> instead add another member "index" or similar to `struct
> grub_luks2_keyslot`?
> 
> Patrick

That's a great idea. I'll add it in the next version of the patch.

> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/luks2.c | 27 ++++++++++++++-------------
> >  1 file changed, 14 insertions(+), 13 deletions(-)
> > 
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index c3cd63606..db251cce0 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -255,16 +255,16 @@ luks2_parse_digest (grub_luks2_digest_t *out,
> > const grub_json_t *digest) 
> >  static grub_err_t
> >  luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t
> > *d, grub_luks2_segment_t *s,
> > -		   const grub_json_t *root, grub_size_t
> > keyslot_idx)
> > +		   grub_uint64_t *keyslot_key, const grub_json_t
> > *root, grub_size_t keyslot_idx) {
> >    grub_json_t keyslots, keyslot, digests, digest, segments,
> > segment; grub_size_t i, size;
> > -  grub_uint64_t keyslot_key, digest_key, segment_key;
> > +  grub_uint64_t digest_key, segment_key;
> >  
> >    /* Get nth keyslot */
> >    if (grub_json_getvalue (&keyslots, root, "keyslots") ||
> >        grub_json_getchild (&keyslot, &keyslots, keyslot_idx) ||
> > -      grub_json_getuint64 (&keyslot_key, &keyslot, NULL) ||
> > +      grub_json_getuint64 (keyslot_key, &keyslot, NULL) ||
> >        grub_json_getchild (&keyslot, &keyslot, 0) ||
> >        luks2_parse_keyslot (k, &keyslot))
> >      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > keyslot index %"PRIuGRUB_SIZE, keyslot_idx); @@ -281,11 +281,11 @@
> > luks2_get_keyslot (grub_luks2_keyslot_t *k, grub_luks2_digest_t *d,
> > grub_luks2_s luks2_parse_digest (d, &digest)) return grub_error
> > (GRUB_ERR_BAD_ARGUMENT, "Could not parse digest index
> > %"PRIuGRUB_SIZE, i); 
> > -      if ((d->keyslots & (1 << keyslot_key)))
> > +      if ((d->keyslots & (1 << *keyslot_key)))
> >  	break;
> >      }
> >    if (i == size)
> > -      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for
> > keyslot \"%"PRIuGRUB_UINT64_T"\"", keyslot_key);
> > +      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for
> > keyslot \"%"PRIuGRUB_UINT64_T"\"", *keyslot_key); 
> >    /* Get segment that matches the digest. */
> >    if (grub_json_getvalue (&segments, root, "segments") ||
> > @@ -593,17 +593,18 @@ luks2_recover_key (grub_disk_t disk,
> >    /* Try all keyslot */
> >    for (i = 0; i < size; i++)
> >      {
> > -      ret = luks2_get_keyslot (&keyslot, &digest, &segment, json,
> > i);
> > +      grub_uint64_t keyslot_key;
> > +      ret = luks2_get_keyslot (&keyslot, &digest, &segment,
> > &keyslot_key, json, i); if (ret)
> >  	goto err;
> >  
> >        if (keyslot.priority == 0)
> >  	{
> > -	  grub_dprintf ("luks2", "Ignoring keyslot
> > %"PRIuGRUB_SIZE" due to priority\n", i);
> > +	  grub_dprintf ("luks2", "Ignoring keyslot
> > %"PRIuGRUB_UINT64_T" due to priority\n", keyslot_key); continue;
> >          }
> >  
> > -      grub_dprintf ("luks2", "Trying keyslot %"PRIuGRUB_SIZE"\n",
> > i);
> > +      grub_dprintf ("luks2", "Trying keyslot
> > %"PRIuGRUB_UINT64_T"\n", keyslot_key); 
> >        /* Set up disk according to keyslot's segment. */
> >        crypt->offset = grub_divmod64 (segment.offset,
> > segment.sector_size, NULL); @@ -618,16 +619,16 @@ luks2_recover_key
> > (grub_disk_t disk, (const grub_uint8_t *) passphrase, grub_strlen
> > (passphrase)); if (ret)
> >  	{
> > -	  grub_dprintf ("luks2", "Decryption with keyslot
> > %"PRIuGRUB_SIZE" failed: %s\n",
> > -			i, grub_errmsg);
> > +	  grub_dprintf ("luks2", "Decryption with keyslot
> > %"PRIuGRUB_UINT64_T" failed: %s\n",
> > +			keyslot_key, grub_errmsg);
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
> > +			keyslot_key, grub_errmsg);
> >  	  continue;
> >  	}
> >  
> > @@ -635,7 +636,7 @@ luks2_recover_key (grub_disk_t disk,
> >         * TRANSLATORS: It's a cryptographic key slot: one element
> > of an array
> >         * where each element is either empty or holds a key.
> >         */
> > -      grub_printf_ (N_("Slot %"PRIuGRUB_SIZE" opened\n"), i);
> > +      grub_printf_ (N_("Slot %"PRIuGRUB_UINT64_T" opened\n"),
> > keyslot_key); 
> >        candidate_key_len = keyslot.key_size;
> >        break;
> > -- 
> > 2.27.0
> > 

