Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kg221-0001qn-8h
	for mharc-grub-devel@gnu.org; Fri, 20 Nov 2020 03:44:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:52820)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kg21y-0001q2-Ie
 for grub-devel@gnu.org; Fri, 20 Nov 2020 03:44:34 -0500
Received: from mail-lf1-x141.google.com ([2a00:1450:4864:20::141]:33998)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kg21v-0006UH-Gi
 for grub-devel@gnu.org; Fri, 20 Nov 2020 03:44:34 -0500
Received: by mail-lf1-x141.google.com with SMTP id e139so12350738lfd.1
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 00:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=/bNkeEKy9JLIvz3+NEalhpE8LXoHYFo+afNsNEzsvOM=;
 b=AIPjm91D8KQ4fm8E0XH7C0/dIWB+ccEtznO547bzgc2fqbak2G5I3Rkr/+AujYPqUH
 8i5KVW0Uv6cYFCEcM9yirkjz5WAjagOSXE1MKfuBoQ715HNAbPC3ptR67exhAxFlW3df
 wUWNLQiyIStr3H8Vhgp3TMGPnm9CLKA1ntlfGbE7uqyPwZ5gqFWIvwrduYcE31vmGzYQ
 0Aw66Dwm2a4whw9y6LTXM66SbYQsIXW2UYrIV+5DCbL9xDHrIh/7EE1datYibYpohCLT
 xyuh35qAIbBZBmuNs5d2zsqeNfpppgia5oK/OK9eDF6VD0tiubVMcDffAP/pOPY3YxTn
 fkZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=/bNkeEKy9JLIvz3+NEalhpE8LXoHYFo+afNsNEzsvOM=;
 b=oIu29QHxt7ciG2egyrqsMklAzaGQW5P7wg21LIJHm2RKBl0gjsaaaXhYsP/YljQtdR
 FvogS4LZYrRjOVwKIlqDzMQDdFjEgzhsxXT7fqPUyIk/7Fq/VgdoPLVtFC1zsWGMaqXD
 6jdx861CApHWtyGRjH1n5HUxdhpTp6Q/GTAKBu6ODwWUhRsWoErssYKzczZ6EFCrcOJa
 0HnbjazaIDYnU2vdxBfU/xVO2PqN3o7nryAmIPgZJBO8y4XQzI/l5LkVeU+BIfpr/JAC
 k8/lZmQ7tD2weoScW6Ux6pKuAaZAVXnhu0drejByKM6KuW31Am/mMCNGp63cHhB2mkVN
 LM4w==
X-Gm-Message-State: AOAM531hrRXsam56BVg00yZOvlI/zSHJ2prbBAwhVZz3dHaKo144oQJj
 zaOCJSDRvlSPeOIFmklAV9P7olNV3qNR5Q==
X-Google-Smtp-Source: ABdhPJzGnbs61DqE44GY2Kxlqz8c62G6y1KzophgoLrCRnn2W3DOA9WAK0CyuKAaUY5Ij9aOqrw6yQ==
X-Received: by 2002:a19:54f:: with SMTP id 76mr7997655lff.202.1605861869854;
 Fri, 20 Nov 2020 00:44:29 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id h6sm267425lfj.108.2020.11.20.00.44.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 20 Nov 2020 00:44:29 -0800 (PST)
Date: Fri, 20 Nov 2020 02:44:19 -0600
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 14/15] luks2: Better error handling when setting up
 the cryptodisk.
Message-ID: <20201120024419.06726c8f@crass-HP-ZBook-15-G2>
In-Reply-To: <X7D/MGFT9qkYAt7s@ncase>
References: <cover.1603148098.git.development@efficientek.com>
 <cover.1604723348.git.development@efficientek.com>
 <f0758a06f033a49e19ecc0d862b668f1c748576b.1604723348.git.development@efficientek.com>
 <X7D/MGFT9qkYAt7s@ncase>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::141;
 envelope-from=development@efficientek.com; helo=mail-lf1-x141.google.com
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
X-List-Received-Date: Fri, 20 Nov 2020 08:44:34 -0000

On Sun, 15 Nov 2020 11:13:04 +0100
Patrick Steinhardt <ps@pks.im> wrote:

> On Fri, Nov 06, 2020 at 10:44:34PM -0600, Glenn Washburn wrote:
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> A commit message would help to set the stage for your changes here,
> especially so as they're non-trivial.

That's reasonable.  I'll add some commentary.

> > ---
> >  grub-core/disk/luks2.c | 70
> > +++++++++++++++++++++++++++++++++++++++--- include/grub/misc.h    |
> >  2 ++ 2 files changed, 67 insertions(+), 5 deletions(-)
> > 
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index 4a4a0dec4..751b48d6a 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -600,9 +600,16 @@ luks2_recover_key (grub_disk_t source,
> >        goto err;
> >      }
> >  
> > +  if (source->total_sectors == GRUB_DISK_SIZE_UNKNOWN)
> > +    {
> > +      ret = grub_error (GRUB_ERR_BUG, "not a luks2 device");
> > +      goto err;
> > +    }
> > +
> >    /* Try all keyslot */
> >    for (i = 0; i < size; i++)
> >      {
> > +      grub_errno = GRUB_ERR_NONE;
> >        ret = luks2_get_keyslot (&keyslot, &digest, &segment, json,
> > i); if (ret)
> >  	goto err;
> > @@ -617,13 +624,66 @@ luks2_recover_key (grub_disk_t source,
> >  
> >        /* Set up disk according to keyslot's segment. */
> >        crypt->offset_sectors = grub_divmod64 (segment.offset,
> > segment.sector_size, NULL);
> > -      crypt->log_sector_size = sizeof (unsigned int) * 8
> > -		- __builtin_clz ((unsigned int)
> > segment.sector_size) - 1;
> > +      crypt->log_sector_size = grub_log2ull (segment.sector_size);
> >        if (grub_strcmp (segment.size, "dynamic") == 0)
> > -	crypt->total_sectors = (grub_disk_get_size (source) >>
> > (crypt->log_sector_size - source->log_sector_size))
> > -			       - crypt->offset_sectors;
> > +	{
> > +	  /* Convert source sized number of sectors to cryptodisk
> > sized sectors */
> > +	  crypt->total_sectors = source->total_sectors >>
> > (crypt->log_sector_size - source->log_sector_size);
> > +	  if (crypt->total_sectors < crypt->offset_sectors)
> > +	    {
> > +	      grub_dprintf ("luks2", "Segment
> > \"%"PRIuGRUB_UINT64_T"\" offset"
> > +				     " is greater than disk size.",
> > +				      segment.slot_key);
> > +	      continue;
> > +	    }
> > +
> > +	  crypt->total_sectors -= crypt->offset_sectors;
> > +	}
> >        else
> > -	crypt->total_sectors = grub_strtoull (segment.size, NULL,
> > 10) >> crypt->log_sector_size;
> > +	{
> > +	  crypt->total_sectors = grub_strtoull (segment.size,
> > NULL, 10) >> crypt->log_sector_size;
> > +	  if (grub_errno == GRUB_ERR_NONE)
> > +	    ;
> 
> If any other code previously ran which set `grub_errno`, then it would
> still carry the old error value here as `grub_strtoull` doesn't unset
> it if no error occurred. We'd thus have to first set `grub_errno =
> GRUB_ERR_NONE` before the call to `grub_strtoull`.
> 
> Patrick

I intentionally set "grub_errno = GRUB_ERR_NONE" higher up at the start
of the for block.  I was wanting to not clobber any uncaught errors
coming out of luks2_get_keyslot.  But now that I think about it, the
error codes tested for here could come out of luks2_get_keyslot.  So
I'll reset grub_errno here and check for uncaught errors after
luks2_get_keyslot.

Glenn

> > +	  else if(grub_errno == GRUB_ERR_BAD_NUMBER)
> > +	    {
> > +	      /* TODO: Unparsable number-string, try to use the
> > whole disk */
> > +	      grub_dprintf ("luks2", "Segment
> > \"%"PRIuGRUB_UINT64_T"\" size"
> > +				     " is not a parsable number.",
> > +				     segment.slot_key);
> > +	      continue;
> > +	    }
> > +	  else if(grub_errno == GRUB_ERR_OUT_OF_RANGE)
> > +	    {
> > +	      /* There was an overflow in parsing segment.size, so
> > disk must
> > +	       * be very large or the string is incorrect. */
> > +	      if ((source->total_sectors
> > +		    >> (crypt->log_sector_size -
> > source->log_sector_size))
> > +		  > crypt->total_sectors)
> > +		{
> > +		  grub_dprintf ("luks2", "Segment
> > \"%"PRIuGRUB_UINT64_T"\""
> > +				         " size is very large. The
> > end may be"
> > +				         " inaccessible.",
> > +				         segment.slot_key);
> > +		}
> > +	      else
> > +		{
> > +		  /* FIXME: Set total_sectors as in "dynamic"
> > case. */
> > +		  grub_dprintf ("luks2", "Segment
> > \"%"PRIuGRUB_UINT64_T"\""
> > +				         " size greater than the
> > source"
> > +					 " device.",
> > +				         segment.slot_key);
> > +		  continue;
> > +		}
> > +	    }
> > +	}
> > +
> > +      if (crypt->total_sectors == 0)
> > +	{
> > +	  grub_dprintf ("luks2", "Segment \"%"PRIuGRUB_UINT64_T"\"
> > has"
> > +				 " zero sectors, skipping.",
> > +				 segment.slot_key);
> > +	  continue;
> > +	}
> >  
> >        ret = luks2_decrypt_key (candidate_key, source, crypt,
> > &keyslot, (const grub_uint8_t *) passphrase, grub_strlen
> > (passphrase)); diff --git a/include/grub/misc.h
> > b/include/grub/misc.h index b7ca6dd58..ec25131ba 100644
> > --- a/include/grub/misc.h
> > +++ b/include/grub/misc.h
> > @@ -481,5 +481,7 @@ void EXPORT_FUNC(grub_real_boot_time) (const
> > char *file, 
> >  #define grub_max(a, b) (((a) > (b)) ? (a) : (b))
> >  #define grub_min(a, b) (((a) < (b)) ? (a) : (b))
> > +#define grub_log2ull(n) (GRUB_TYPE_BITS (grub_uint64_t) \
> > +                         - __builtin_clzll (n) - 1)
> >  
> >  #endif /* ! GRUB_MISC_HEADER */
> > -- 
> > 2.27.0
> > 

