Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klCRE-0007vp-HI
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2020 09:52:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59884)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1klCRB-0007uT-Hb
 for grub-devel@gnu.org; Fri, 04 Dec 2020 09:51:57 -0500
Received: from mail-qv1-xf41.google.com ([2607:f8b0:4864:20::f41]:45790)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1klCR7-00050x-GH
 for grub-devel@gnu.org; Fri, 04 Dec 2020 09:51:57 -0500
Received: by mail-qv1-xf41.google.com with SMTP id q7so2834676qvt.12
 for <grub-devel@gnu.org>; Fri, 04 Dec 2020 06:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=s9ysnbPK6xJG8LOwre3V3jIO7WrBkIyWFROhTwPWAwE=;
 b=Tmy9dNA5hYwLQSoaC851KWSEBYQtXXsn4TdbJCCHyhnsfisApQLWbg55QyNMy0iCpJ
 pGZllvIq3d77/dylaYhTp9+ITWB4hPma5EpmgClOkJviSFcNJAQYOnXkKNSrxER3uZv2
 Pw3Rw5DoVFBZJUOV0o1DsB/X1z6nbisy//Jv05kInDXZ/S+YE5uovAvzCJbZ976MQNu9
 Wb8e2Gi2p8z2eaGs+u9qXAo588sxuNmynQZdfAvu88t0pvJgvH3iE5dLUlnxXS3u3D2t
 HWKQxpgxvM62EpR9AKsXhlk93BnRExEjXTz0gQpn0lGhaAzmaRuBfqPlfDQK30SJ+IYK
 2EUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=s9ysnbPK6xJG8LOwre3V3jIO7WrBkIyWFROhTwPWAwE=;
 b=jkr+nitgk9rV3K7DNNZ3K4Ku1WnlNFUH5Sq8sdquS+PfWDm+k/tzjIhL3is3D70xuq
 dBzJiiZZQ8YSZfgSxvPp0V8l0MuBPPBhqA+goT7qIBycShITJai/LMZ282/RDYBxPBGc
 CgP3JWf0IWxzQPz+UTNpeRTg9LuQUWUmv/pjSkph0B+/XY6Q94oV0167+h5xYPWT7UOB
 BaZNYWIktSBlz5uziA01Z25i0DaK583PN/OoYfrD5qUYBjSb0n55notxBOwTADZxoeg5
 6H5fZ0aPVVLhychywpQ9yNAsBYk3jee/yTgNpO0asU5vrOQgBliXdnM8I4RkPkmLO/uv
 lGEQ==
X-Gm-Message-State: AOAM533mNuwDXb2a1imFluIkGXb0hSNYpVi6I7yHk8hEMlHZNyIaSmc2
 Wx+9L5HXnORPEJxNaOd+6cEXHxejV2vB/Q==
X-Google-Smtp-Source: ABdhPJzNUueOGoeiOgrizrJagJjiz4cVLcuVS0HJDmmTV7LTFe4VZ3rXo2zALFHta4y/TsrvPOM2yA==
X-Received: by 2002:a0c:b5a6:: with SMTP id g38mr5581970qve.31.1607093511180; 
 Fri, 04 Dec 2020 06:51:51 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id y35sm5726759qty.58.2020.12.04.06.51.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2020 06:51:51 -0800 (PST)
Date: Fri, 4 Dec 2020 08:51:38 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v6 07/12] luks2: Better error handling when setting up
 the cryptodisk
Message-ID: <20201204085138.187855da@crass-HP-ZBook-15-G2>
In-Reply-To: <20201204131929.mrh25wggvtnjbpka@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1606467382.git.development@efficientek.com>
 <d8927c6bc4117c8316306c3c8a709d79ff5592e2.1606467382.git.development@efficientek.com>
 <20201203133149.2y75rrzc5yw4fqhj@tomti.i.net-space.pl>
 <20201203102446.3b7270e9@crass-HP-ZBook-15-G2>
 <20201204131929.mrh25wggvtnjbpka@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f41;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf41.google.com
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
X-List-Received-Date: Fri, 04 Dec 2020 14:51:58 -0000

On Fri, 4 Dec 2020 14:19:29 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, Dec 03, 2020 at 10:24:46AM -0600, Glenn Washburn wrote:
> > On Thu, 3 Dec 2020 14:31:49 +0100
> > Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > > On Fri, Nov 27, 2020 at 03:03:39AM -0600, Glenn Washburn wrote:
> > > > First, check to make sure that source disk has a known size. If
> > > > not, print debug message and return error. There are 4 cases
> > > > where GRUB_DISK_SIZE_UNKNOWN is set (biosdisk, obdisk, ofdisk,
> > > > and uboot), and in all those cases processing continues. So
> > > > this is probably a bit conservative. However, 3 of the cases
> > > > seem pathological, and the other, biosdisk, happens when
> > > > booting from a cd. Since I doubt booting from a LUKS2 volume on
> > > > a cd is a big use case, we'll error until someone complains.
> > > >
> > > > Do some sanity checking on data coming from the luks header. If
> > > > segment.size is "dynamic",
> > > >
> > > > Check for errors from grub_strtoull when converting segment size
> > > > from string. If a GRUB_ERR_BAD_NUMBER error was returned, then
> > > > the string was not a valid parsable number, so skip the key. If
> > > > GRUB_ERR_OUT_OF_RANGE was returned, then there was an overflow
> > > > in converting to a 64-bit unsigned integer. So this could be a
> > > > very large disk (perhaps large raid array). In this case, we
> > > > want to continue to try to use this key so long as the source
> > > > disk's size is greater than this segment size. Otherwise, this
> > > > is an invalid segment, and continue on to the next key.
> > > >
> > > > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > > ---
> > > >  grub-core/disk/luks2.c | 80
> > > > ++++++++++++++++++++++++++++++++++++++++-- include/grub/disk.h
> > > >   | 16 +++++++++ 2 files changed, 93 insertions(+), 3
> > > > deletions(-)
> > > >
> > > > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > > > index b7ed0642e..01f9608e5 100644
> > > > --- a/grub-core/disk/luks2.c
> > > > +++ b/grub-core/disk/luks2.c
> > > > @@ -597,12 +597,26 @@ luks2_recover_key (grub_disk_t source,
> > > >        goto err;
> > > >      }
> > > >
> > > > +  if (source->total_sectors == GRUB_DISK_SIZE_UNKNOWN)
> > > > +    {
> > > > +      /* FIXME: Allow use of source disk, and maybe cause
> > > > errors in read. */
> > > > +      grub_dprintf ("luks2", "Source disk %s has an unknown
> > > > size, "
> > > > +			     "conservatively returning
> > > > error\n", source->name);
> > > > +      ret = grub_error (GRUB_ERR_BUG, "Unknown size of luks2
> > > > source device");
> > > > +      goto err;
> > > > +    }
> > > > +
> > > >    /* Try all keyslot */
> > > >    for (i = 0; i < size; i++)
> > > >      {
> > > > +      typeof(source->total_sectors) max_crypt_sectors = 0;
> > > > +
> > > > +      grub_errno = GRUB_ERR_NONE;
> > > >        ret = luks2_get_keyslot (&keyslot, &digest, &segment,
> > > > json, i); if (ret)
> > > >  	goto err;
> > > > +      if (grub_errno != GRUB_ERR_NONE)
> > > > +	  grub_dprintf ("luks2", "Ignoring unhandled error %d
> > > > from luks2_get_keyslot\n", grub_errno);
> > > >
> > > >        if (keyslot.priority == 0)
> > > >  	{
> > > > @@ -616,11 +630,71 @@ luks2_recover_key (grub_disk_t source,
> > > >        crypt->offset_sectors = grub_divmod64 (segment.offset,
> > > > segment.sector_size, NULL); crypt->log_sector_size = sizeof
> > > > (unsigned int) * 8
> > > >  		- __builtin_clz ((unsigned int)
> > > > segment.sector_size) - 1;
> > > > +      /* Set to the source disk size, which is the maximum we
> > > > allow. */
> > > > +      max_crypt_sectors = grub_disk_convert_sector(source,
> > > > +
> > > > source->total_sectors,
> > > > +
> > > > crypt->log_sector_size); +
> > > > +      if (max_crypt_sectors < crypt->offset_sectors)
> > > > +	{
> > > > +	  grub_dprintf ("luks2", "Segment
> > > > \"%"PRIuGRUB_UINT64_T"\" has offset"
> > > > +				 " %"PRIuGRUB_UINT64_T" which
> > > > is greater than"
> > > > +				 " source disk size
> > > > %"PRIuGRUB_UINT64_T","
> > > > +				 " skipping\n",
> > > > +				 segment.slot_key,
> > > > crypt->offset_sectors,
> > > > +				 max_crypt_sectors);
> > > > +	  continue;
> > > > +	}
> > > > +
> > > >        if (grub_strcmp (segment.size, "dynamic") == 0)
> > > > -	crypt->total_sectors = (grub_disk_get_size (source) >>
> > > > (crypt->log_sector_size - source->log_sector_size))
> > > > -			       - crypt->offset_sectors;
> > > > +	crypt->total_sectors = max_crypt_sectors -
> > > > crypt->offset_sectors; else
> > > > -	crypt->total_sectors = grub_strtoull (segment.size,
> > > > NULL, 10) >> crypt->log_sector_size;
> > > > +	{
> > > > +	  grub_errno = GRUB_ERR_NONE;
> > > > +	  crypt->total_sectors = grub_strtoull (segment.size,
> > > > NULL, 10) >> crypt->log_sector_size;
> > >
> > > I think ">>" should not happen here...
> >
> > Do you think this because ">>" should not operate on a value
> > returned by a call to grub_strtoull that has errored?  I don't
> > think there's any problem because the return value is a number, so
> > there's no harm in using ">>" on a garbage number to get another
> > garbage number, as long as we don't use the value. (Its also not
> > technically a garbage number, just one of two values in the error
> > case)
> >
> > Also I didn't want to set total_sectors to grub_strtoull because it
> > could be a little confusing since the return value of grub_strtoull
> > is bytes not sectors.  And yet storing in total_sectors.  I could
> > use a local variable, but was wanting to avoid that.  But I'm fine
> > with this suggestion.
> 
> OK, let's leave it as it is...
> 
> > > > +	  if (grub_errno == GRUB_ERR_NONE)
> > > > +	    ;
> > >
> > > It should happen here... Or to be exact...
> > >   crypt->total_sectors = ALIGN_UP (crypt->total_sectors, 1 <<
> > > crypt->log_sector_size); // Am I right? crypt->total_sectors >>=
> > > crypt->log_sector_size;
> >
> > I don't think we need to decrypt partial blocks at the end.
> > Cryptsetup/dm-crypt enforces disk sizes that are multiples of the
> > sector size.  So if the size is not a multiple of blocksize,
> > there's a bug somewhere in cryptsetup/dm-crypt, and we don't need
> > to deal with the partial block.  At worse the use loses access to a
> > partial block at the end that they should never have had access to
> > in the first place.
> 
> Does GRUB fail safely in such cases?

I think the question boils down to the filesystem driver code. On
second thought, I'll take the suggestion to round up to nearest sector.

> > > > +	  else if(grub_errno == GRUB_ERR_BAD_NUMBER)
> > >
> > > Missing space before "("...
> >
> > Ack.
> >
> > > > +	    {
> > > > +	      /* TODO: Unparsable number-string, try to use the
> > > > whole disk */
> > > > +	      grub_dprintf ("luks2", "Segment
> > > > \"%"PRIuGRUB_UINT64_T"\" size"
> > > > +				     " \"%s\" is not a parsable
> > > > number\n",
> > > > +				     segment.slot_key,
> > > > segment.size);
> > >
> > >   crypt->total_sectors = max_crypt_sectors; ?
> >
> > Sure, I didn't think you'd want this since it potentially entails
> > trying to read past the end of the luks data, and thus getting
> > random data, which might crash (buggy) filesystem read code.
> 
> OK but then I would drop "TODO" comment because we do not want to
> make this case work...

Ideally I think we do want to make this case work, which would entail
being confident enough that the file system code won't horribly break.
We may actually be at that point, I just don't know the various
filesystem drivers well enough to know either way.  If we had a setup to
run a filesystem fuzzer over it that might help confidence levels.

Since I think its pretty improbable that there's an unparsable
segment.size but we can get all other needed params to unlock the
drive, I'll drop the todo.

Glenn

