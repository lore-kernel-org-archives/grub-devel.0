Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kg22X-0002H4-D5
	for mharc-grub-devel@gnu.org; Fri, 20 Nov 2020 03:45:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:52964)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kg22U-0002Fx-AM
 for grub-devel@gnu.org; Fri, 20 Nov 2020 03:45:07 -0500
Received: from mail-lf1-x142.google.com ([2a00:1450:4864:20::142]:40169)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kg22R-0006fW-UV
 for grub-devel@gnu.org; Fri, 20 Nov 2020 03:45:05 -0500
Received: by mail-lf1-x142.google.com with SMTP id u19so12329122lfr.7
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 00:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=ZH2uZ91fj21Fhn08CNJSjo6Fg+3761a61gEsknC3cto=;
 b=u7fViaQnLrd3t3FJkieoIAGagivuZJEFcTW76zSF2d6Ag1wGxNn61kLsEJDgwU7kaX
 EnRn7URp5zoyryOxJ7BUCWN02GnUnS9XXiCS9TWa6aH7S1t932nXrg1dO2YBnonuHFWN
 Q2i/l3PYJs84aztJhUZiZ5JMoVNJFcCy8yBopzHo/z4KxFC7N5kUuUWpLFzJSGuc3JM6
 RhUsm5Z8/BUHid6SCQD+MaEbBSH4eyFkjToE+3OvwfZOJj4zPCwXRepWePZhdUslSXRR
 /Tulapx/FDJhl/Me46Fg57l8sDn8PxrdW5L0p1/TfBaDbU4EETlWEmVO2nrUi4tHO9xG
 gEYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=ZH2uZ91fj21Fhn08CNJSjo6Fg+3761a61gEsknC3cto=;
 b=a+MvP62Ut7sfSESOmtPhdsXHUAXYe61tMYCyMXPPB7TfbRdC27tS+WkskJc7WaF1gb
 3lT0AmQ5sZGTuoeZIN8XhGr2XUaz9ILRJQn2IPTKR3bUbfSElDH9EAN9fhqxMSlRDutG
 igdMDYc4dP9Mlr5mvwEDi1lXI9PcMGf98WPzAyYt/x3qC1bIfw6f2szziaDDTEA1mK2y
 iZE5QoWni/AlbWqMfjnw0RtjYM7Il+IbBrA811Dc0TIphu9ddMiNjxm+kbHE4M+w7fFv
 HLZxAr1HJ4jxECDs6VjIa9E5W983GMR88Wu1ZO1UsxrLzP9aWfHTzNan3275UGnSeVQG
 xIAw==
X-Gm-Message-State: AOAM532Otb+CJhtGGLeQ0xwzL68OnF0etiE9h5n1sFEsJ1eAoBtyceJS
 HGENBfO7p1/KQvT5qvG3z9i7qw==
X-Google-Smtp-Source: ABdhPJwkIA39clWLDKhXnP2FiH1egPFY3mnZ9OGs65HppgLhiCvJ5rSI3nhnNWYqSN+w+M9uM9mQDA==
X-Received: by 2002:a19:d02:: with SMTP id 2mr7487006lfn.294.1605861901904;
 Fri, 20 Nov 2020 00:45:01 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id t17sm270587lfk.61.2020.11.20.00.44.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 20 Nov 2020 00:45:01 -0800 (PST)
Date: Fri, 20 Nov 2020 02:44:53 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 14/15] luks2: Better error handling when setting up
 the cryptodisk.
Message-ID: <20201120024453.795fde23@crass-HP-ZBook-15-G2>
In-Reply-To: <20201117142608.56ubfsgrfxlkkekg@tomti.i.net-space.pl>
References: <cover.1603148098.git.development@efficientek.com>
 <cover.1604723348.git.development@efficientek.com>
 <f0758a06f033a49e19ecc0d862b668f1c748576b.1604723348.git.development@efficientek.com>
 <20201117142608.56ubfsgrfxlkkekg@tomti.i.net-space.pl>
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
X-List-Received-Date: Fri, 20 Nov 2020 08:45:07 -0000

On Tue, 17 Nov 2020 15:26:08 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Nov 06, 2020 at 10:44:34PM -0600, Glenn Washburn wrote:
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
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
> 
> This change does not belong to this patch.

I'll put it in a new patch.

> >        if (grub_strcmp (segment.size, "dynamic") == 0)
> > -	crypt->total_sectors = (grub_disk_get_size (source) >>
> > (crypt->log_sector_size - source->log_sector_size))
> > -			       - crypt->offset_sectors;
> > +	{
> > +	  /* Convert source sized number of sectors to cryptodisk
> > sized sectors */
> > +	  crypt->total_sectors = source->total_sectors >>
> > (crypt->log_sector_size - source->log_sector_size);
> 
> If you add the other checks could you also add the following check:
>   crypt->log_sector_size >= source->log_sector_size ?

Why should this be a constraint? I could add it, but I don't see the
problem when crypt->log_sector_size < source->log_sector_size.

> > +	  if (crypt->total_sectors < crypt->offset_sectors)
> > +	    {
> > +	      grub_dprintf ("luks2", "Segment
> > \"%"PRIuGRUB_UINT64_T"\" offset"
> > +				     " is greater than disk size.",
> 
> Please replace "." at the end of the message with "\n" here and
> below...

Good catch.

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
> 
> Please format this comment properly.

Will do.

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
> >
> >  #define grub_max(a, b) (((a) > (b)) ? (a) : (b))
> >  #define grub_min(a, b) (((a) < (b)) ? (a) : (b))
> 
> Please add empty line here.

Ok.

> > +#define grub_log2ull(n) (GRUB_TYPE_BITS (grub_uint64_t) \
> > +                         - __builtin_clzll (n) - 1)
> 
> This change does not belong to this patch too. Additionally, please
> double check that misc.h includes all headers which define
> GRUB_TYPE_BITS(), grub_uint64_t and __builtin_clzll().

I'll add to a new patch.

> By the way, may I ask you to stop adding full stop to the end of
> email subject?

If I understand correctly, you dislike periods ('.') at the end of the
email subject line.  I can not add them.  What do you dislike about
them there? (extra superfluous character?)

Glenn

