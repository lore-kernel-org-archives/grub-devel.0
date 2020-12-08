Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmhDy-0004s9-1Z
	for mharc-grub-devel@gnu.org; Tue, 08 Dec 2020 12:56:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55634)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmhDw-0004qE-Mt
 for grub-devel@gnu.org; Tue, 08 Dec 2020 12:56:28 -0500
Received: from mail-qk1-x744.google.com ([2607:f8b0:4864:20::744]:46289)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kmhDu-0005kE-OS
 for grub-devel@gnu.org; Tue, 08 Dec 2020 12:56:28 -0500
Received: by mail-qk1-x744.google.com with SMTP id b144so16678983qkc.13
 for <grub-devel@gnu.org>; Tue, 08 Dec 2020 09:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=QfjWY0W+PADBI4ylBcg8VjjWo6w1nL/Plc6uHVHEtxo=;
 b=xOt2XYtHLsUi/u1LfsbEmVDUm0jg2ZR+SBiCzOseD1Hd//TP4CjfX81iFbUaj5XP7P
 Qw+arXW7lSgZxukh0ab+1Nzho4Sxb03kEJpP1cQffUn7C30saWXXkuc6okV046st+HVG
 JLOSRaLukbFaH4lI2xdyQrPvdGiv41q1oeooll94IJrMYZj72F3Oh5Qigq2CATC+Jgvf
 7/eL+11dutSDwut2SLg9HKiJ1wtP9FFVXz3IQ3lsVcr7rNBMHnAxOwkCE5nnRNEQw1rc
 K4dgSFq9qahqJzdZxLoFyfdc9vSZxxrdB2CI/gwmPRvK/Ul80Aq/OxMZtA2ldcXXksDU
 V1VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=QfjWY0W+PADBI4ylBcg8VjjWo6w1nL/Plc6uHVHEtxo=;
 b=ARfdm1DvvzXOUvudJAYbPD0o1e3Ba2a5kNWSSUi6Q7Mm0gji6dc/aqKQ+v19Ockhlq
 EUb6jF0Jp4eBQXtjsQgT2zb69TYP61x3ftLz9+5Hr3M0oGA+ShzLN0I29G8YFE6GCZSy
 Nu3/5yE85Q5id9y3zOCJ68UkmJ8M6/+3yOWEM2kjvPOOE8Vwim0TzxO5+i6uA13/lXX+
 K84Dn9nxmDekYFAITxQBCpJE6LLSfj3diQ73JjEiWuiSO6UpPtpBkUxlOOsbpow0ds5D
 sMA7u7iCl28UQqchuDv337IHqDTwbQU985Lg+kZQIV87LYaCUeV0ISX2BJbgLrwDpKTM
 RcDg==
X-Gm-Message-State: AOAM532SkgvJlPXHuiMsjaR/Far496TDYNVcocBVA26xGMY/yX2tjVcs
 18BBWk09TGrApWFiHwTT41UN54PNak0jAw==
X-Google-Smtp-Source: ABdhPJw2eeX7lwyExVK5xINuw8ID6ujf4TTiZ8AH9tpONgblPM9HeMy5jx3D0S9sKEhbuobQ9mBfsA==
X-Received: by 2002:a05:620a:1441:: with SMTP id
 i1mr30913033qkl.454.1607450185449; 
 Tue, 08 Dec 2020 09:56:25 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id a20sm9938905qko.2.2020.12.08.09.56.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2020 09:56:25 -0800 (PST)
Date: Tue, 8 Dec 2020 11:56:23 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v7 06/17] luks2: Use more intuitive slot key instead of
 index in user messages
Message-ID: <20201208115623.41102f6a@crass-HP-ZBook-15-G2>
In-Reply-To: <20201207201533.rfufh7czho7nq6yb@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1607098915.git.development@efficientek.com>
 <e52887944edce19be9f6b042aba7a208ac3a0458.1607098915.git.development@efficientek.com>
 <20201207201533.rfufh7czho7nq6yb@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::744;
 envelope-from=development@efficientek.com; helo=mail-qk1-x744.google.com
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
X-List-Received-Date: Tue, 08 Dec 2020 17:56:29 -0000

On Mon, 7 Dec 2020 21:15:33 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Dec 04, 2020 at 10:43:35AM -0600, Glenn Washburn wrote:
> > Use the slot key name in the json array rather than the 0 based
> > index in the json array for keyslots, segments, and digests. This
> > is less confusing for the end user. For example, say you have a
> > LUKS2 device with a key in slot 1 and slot 4. When using the
> > password for slot 4 to unlock the device, the messages using the
> > index of the keyslot will mention keyslot 1 (its a zero-based
> > index). Furthermore, with this change the keyslot number will align
> > with the number used to reference the keyslot when using the
> > --key-slot argument to cryptsetup.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/luks2.c | 20 ++++++++++----------
> >  1 file changed, 10 insertions(+), 10 deletions(-)
> >
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index 437c1da07..ea1065bcf 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -284,13 +284,13 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,
> > grub_luks2_digest_t *d, grub_luks2_s grub_json_getuint64
> > (&d->json_slot_key, &digest, NULL) || grub_json_getchild (&digest,
> > &digest, 0) || luks2_parse_digest (d, &digest))
> > -	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > digest %"PRIuGRUB_SIZE, i);
> > +	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not parse
> > digest index %"PRIuGRUB_SIZE, i);
> 
> Does not this change belong to next patch?

Ugh, yes.

> >        if ((d->keyslots & (1 << k->json_slot_key)))
> >  	break;
> >      }
> >    if (i == size)
> > -      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for
> > keyslot %"PRIuGRUB_SIZE, keyslot_idx);
> > +      return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No digest for
> > keyslot \"%"PRIuGRUB_UINT64_T"\"", k->slot_key);
> 
> I am afraid this does not build. The slot_key seems a remnant from v6.

Hmm, yes, I'm fairly certain the whole patch series builds, which is
why I didn't catch this.  Some changes got applied to the wrong
patches, which is why this happened, I think.

> >    /* Get segment that matches the digest. */
> >    if (grub_json_getvalue (&segments, root, "segments") ||
> > @@ -308,7 +308,7 @@ luks2_get_keyslot (grub_luks2_keyslot_t *k,
> > grub_luks2_digest_t *d, grub_luks2_s break;
> >      }
> >    if (i == size)
> > -    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for
> > digest %"PRIuGRUB_SIZE);
> > +    return grub_error (GRUB_ERR_FILE_NOT_FOUND, "No segment for
> > digest \"%"PRIuGRUB_UINT64_T"\"", d->slot_key);
> 
> Ditto and below...
>
> >    return GRUB_ERR_NONE;
> >  }
> > @@ -604,11 +604,11 @@ luks2_recover_key (grub_disk_t source,
> >
> >        if (keyslot.priority == 0)
> >  	{
> > -	  grub_dprintf ("luks2", "Ignoring keyslot
> > %"PRIuGRUB_SIZE" due to priority\n", i);
> > +	  grub_dprintf ("luks2", "Ignoring keyslot
> > \"%"PRIuGRUB_UINT64_T"\" due to priority\n", keyslot.slot_key);
> > continue; }
> >
> > -      grub_dprintf ("luks2", "Trying keyslot %"PRIuGRUB_SIZE"\n",
> > i);
> > +      grub_dprintf ("luks2", "Trying keyslot
> > \"%"PRIuGRUB_UINT64_T"\"\n", keyslot.slot_key);
> >
> >        /* Set up disk according to keyslot's segment. */
> >        crypt->offset_sectors = grub_divmod64 (segment.offset,
> > segment.sector_size, NULL); @@ -623,16 +623,16 @@ luks2_recover_key
> > (grub_disk_t source, (const grub_uint8_t *) passphrase, grub_strlen
> > (passphrase)); if (ret)
> >  	{
> > -	  grub_dprintf ("luks2", "Decryption with keyslot
> > %"PRIuGRUB_SIZE" failed: %s\n",
> > -			i, grub_errmsg);
> > +	  grub_dprintf ("luks2", "Decryption with keyslot
> > \"%"PRIuGRUB_UINT64_T"\" failed: %s\n",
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
> > \"%"PRIuGRUB_UINT64_T"\": %s\n",
> > +			keyslot.slot_key, grub_errmsg);
> >  	  continue;
> >  	}
> >
> > @@ -640,7 +640,7 @@ luks2_recover_key (grub_disk_t source,
> >         * TRANSLATORS: It's a cryptographic key slot: one element
> > of an array
> >         * where each element is either empty or holds a key.
> >         */
> > -      grub_printf_ (N_("Slot %"PRIuGRUB_SIZE" opened\n"), i);
> > +      grub_printf_ (N_("Slot \"%"PRIuGRUB_UINT64_T"\" opened\n"),
> > keyslot.slot_key);
> >
> >        candidate_key_len = keyslot.key_size;
> >        break;
> 
> Daniel

Glenn

