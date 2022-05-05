Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmkW4-0001Pe-MQ
	for mharc-grub-devel@gnu.org; Thu, 05 May 2022 19:04:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40050)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmkVy-0001Oz-P6
 for grub-devel@gnu.org; Thu, 05 May 2022 19:04:08 -0400
Received: from mail-vk1-xa35.google.com ([2607:f8b0:4864:20::a35]:46694)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmkVv-00042Q-Ar
 for grub-devel@gnu.org; Thu, 05 May 2022 19:04:05 -0400
Received: by mail-vk1-xa35.google.com with SMTP id m203so2791051vke.13
 for <grub-devel@gnu.org>; Thu, 05 May 2022 16:03:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=9JNJZC/hv5wo69C9V+9wHQUmm1LqRPLKFk9RS+gkLyI=;
 b=crbZSiKY22bYXWpCqsJwlhbNFj01vxGKfwZ6M4Zrm9q5vicLg7gvpJA4rBlNpzBCm8
 ysw6PobXT7VrS0pvAS9g85BNe5HjcqXzxBb91+lnMjnRe+ukPI/z59J90QQSlqSts/Rn
 1NFOk5HpWeNQTGZRxMQqpcZZGdo9Qv3qqVveV4mTRJSGVwFXks7/MDPYOvAhI6Wj3GXc
 dVPvjowU7WHiX5+HCEB/DUP6gS/Y5Y5ISk2lCKTcXg87gctpp2cg3AqSqWlKXlV1VyXm
 dkm1eRVJIV9uYKxkZLp15bi2Mv15o5ZK9GwDQLr9Aq2GtC/2PGUBEZDH4UBTz0x4pXvb
 mJ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=9JNJZC/hv5wo69C9V+9wHQUmm1LqRPLKFk9RS+gkLyI=;
 b=t4E2k6e1H9OYOgqVFZW3VIdKfG72QF6yo9x5VKTEmOqdarUsT4ohx/y4ub0AdsTmyN
 FEz5uxi210yYEd4NSS2DDLqwsI6YcA9OtChRvTA1Johz+F9IJm1J2YIa+U+xW53Ezp2A
 cu4ntaQKW5nd3p9yIGx+8RcEWfIKKcQYQs6LoQIa9uN/UegNu8UC4+zRmMRBWn6kNTpv
 /sM2H5ypfkEBgqjvWSlQUSZUmZsyEWfWys3nsxo22M2GR/tWW69KQ6Yq0PKrLz2dbmDw
 9a73510sXbo8l/o7wDy4JqT0FsDpm9mZTai9Fb6gViZxbPq/hshUz/SxSwBocTQlefrD
 iV8Q==
X-Gm-Message-State: AOAM533cbL0n90NVcEYWS2YJ7PrGrQHC6fEaqx1xV7FWPuWzXLFSuuic
 N2ZghaGugQkmqGQZJVmfla1ewQ==
X-Google-Smtp-Source: ABdhPJx+2XXyDX5t1G+orqSVVvQit25fMj7mbj3eNyAVkbMt0temeecjWtssabbGRS5MtFPRlRBeUg==
X-Received: by 2002:a05:6122:29:b0:34e:3ac0:31da with SMTP id
 q9-20020a056122002900b0034e3ac031damr216696vkd.34.1651791833179; 
 Thu, 05 May 2022 16:03:53 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 m145-20020a1f2697000000b0034e6f1fd043sm351489vkm.13.2022.05.05.16.03.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 05 May 2022 16:03:52 -0700 (PDT)
Date: Thu, 5 May 2022 18:03:12 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH v9 5/7] cryptodisk: Add options to cryptomount to
 support keyfiles
Message-ID: <20220505180312.192e322a@crass-HP-ZBook-15-G2>
In-Reply-To: <20220429130301.clxh2dsothiv43h2@tomti.i.net-space.pl>
References: <cover.1649658484.git.development@efficientek.com>
 <fb33d6810d0e7a7529d3b950e96e2175e31514b1.1649658484.git.development@efficientek.com>
 <20220429130301.clxh2dsothiv43h2@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a35;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa35.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 05 May 2022 23:04:10 -0000

On Fri, 29 Apr 2022 15:03:01 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Apr 11, 2022 at 06:40:26AM +0000, Glenn Washburn wrote:
> > From: John Lane <john@lane.uk.net>
> >
> > Add the options --key-file, --keyfile-offset, and --keyfile-size to
> > cryptomount and code to put read the requested key file data and pass
> > via the cargs struct. Note, key file data is for all intents and purposes
> > equivalent to a password given to cryptomount. So there is no need to
> > enable support for key files in the various crypto backends (eg. LUKS1)
> > because the key data is passed just as if it were a password.
> >
> > Signed-off-by: John Lane <john@lane.uk.net>
> > GNUtoo@cyberdimension.org: rebase, patch split, small fixes, commit message
> > Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
> > development@efficientek.com: rebase and rework to use cryptomount arg passing,
> >   minor fixes, improve commit message
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 85 ++++++++++++++++++++++++++++++++++++-
> >  include/grub/cryptodisk.h   |  2 +
> >  include/grub/file.h         |  2 +
> >  3 files changed, 88 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index 063997d2f0..155cc7f0b4 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -43,6 +43,9 @@ static const struct grub_arg_option options[] =
> >      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0},
> >      {"password", 'p', 0, N_("Password to open volumes."), 0, ARG_TYPE_STRING},
> >      {"header", 'H', 0, N_("Read header from file"), 0, ARG_TYPE_STRING},
> > +    {"key-file", 'k', 0, N_("Key file"), 0, ARG_TYPE_STRING},
> > +    {"keyfile-offset", 'O', 0, N_("Key file offset (bytes)"), 0, ARG_TYPE_INT},
> > +    {"keyfile-size", 'S', 0, N_("Key file data size (bytes)"), 0, ARG_TYPE_INT},
> >      {0, 0, 0, 0, 0, 0}
> >    };
> >
> > @@ -1185,6 +1188,84 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >  	return grub_errno;
> >      }
> >
> > +  if (state[5].set) /* keyfile */
> > +    {
> > +      const char *p = NULL;
> > +      grub_file_t keyfile;
> > +      int keyfile_offset;
> 
> I think this should be unsigned long if you do grub_strtoul() below.
> 
> > +      grub_size_t keyfile_size = 0;
> 
> I think this should be unsigned long too.

Ok.

> > +
> > +
> 
> Please drop this extra line.
> 
> > +      if (state[6].set) /* keyfile-offset */
> > +	{
> > +	  keyfile_offset = grub_strtoul (state[6].arg, &p, 0);
> 
> Are you sure you want 0 base?

Having base 0 tells grub_strtoull that it should guess the base, which
means base 16 if a "0x" prefix, base 8 if "0" prefix, and base 10
otherwise. This is conventient for the user.

> > +	  if (grub_errno != GRUB_ERR_NONE)
> > +	    return grub_errno;
> > +
> > +	  if (*p != '\0')
> > +	    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +			       N_("unrecognized number"));
> 
> This error check is unreliable. Please take a look at the commit
> ac8a37dda (net/http: Allow use of non-standard TCP/IP ports) how it
> should be done.

Ok.

> > +	}
> > +      else
> > +	{
> > +	  keyfile_offset = 0;
> > +	}
> 
> Why do not initialize it in definition above? If not please drop {}.

I guess it was to avoid an unnecessary write if the if is true. But
yeah, I don't think it gets you much.

> > +      if (state[7].set) /* keyfile-size */
> > +	{
> > +	  keyfile_size = grub_strtoul (state[7].arg, &p, 0);
> > +
> > +	  if (*p != '\0')
> > +	    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +			       N_("unrecognized number"));
> > +
> > +	  if (grub_errno != GRUB_ERR_NONE)
> > +	    return grub_errno;
> 
> Again, these checks are not reliable...

Are you also saying grub_errno shouldn't be checked here? That doesn't
seem correct to me.

> > +	  if (keyfile_size > GRUB_CRYPTODISK_MAX_KEYFILE_SIZE)

This is where the macro at the end of the patch is used.

> > +	    return grub_error (GRUB_ERR_OUT_OF_RANGE,
> > +			       N_("key file size exceeds maximum (%d)"),
> > +			       GRUB_CRYPTODISK_MAX_KEYFILE_SIZE);
> > +
> > +	  if (keyfile_size == 0)
> > +	    return grub_error (GRUB_ERR_OUT_OF_RANGE, N_("key file size is 0"));
> > +	}
> > +
> > +      keyfile = grub_file_open (state[5].arg,
> > +				GRUB_FILE_TYPE_CRYPTODISK_ENCRYPTION_KEY);
> > +      if (keyfile == NULL)
> 
> Yeah, I like compare with NULL... :-)
> 
> > +	return grub_errno;
> > +
> > +      if (grub_file_seek (keyfile, keyfile_offset) == (grub_off_t)-1)
> 
> Space before -1 please...

Ok.

> > +	return grub_errno;
> > +
> > +      if (keyfile_size > 0)
> > +	{
> > +	  if (keyfile_size > (keyfile->size - keyfile_offset))
> 
> What if somebody passes keyfile_offset larger than keyfile->size?
> I would use grub_sub() here and check for underflow.

Good point, I'll clamp it down to keyfile->size above.

> > +	    return grub_error (GRUB_ERR_FILE_READ_ERROR,
> > +			       N_("keyfile is too small: "
> > +				  "requested %" PRIuGRUB_SIZE " bytes, "
> > +				  "but the file only has %" PRIuGRUB_UINT64_T
> > +				  " bytes"),
> > +			       keyfile_size,
> > +			       keyfile->size);
> > +
> > +	  cargs.key_len = keyfile_size;
> > +	}
> > +      else
> > +	{
> > +	  cargs.key_len = keyfile->size - keyfile_offset;
> 
> grub_sub() again?

With keyfile_offset <= keyfile->size, this shouldn't be a problem.

> > +	}
> 
> Please drop {} here...

Yep.

> > +      cargs.key_data = grub_malloc (cargs.key_len);
> > +      if (cargs.key_data == NULL)
> > +	return GRUB_ERR_OUT_OF_MEMORY;
> > +
> > +      if (grub_file_read (keyfile, cargs.key_data, cargs.key_len) != (grub_ssize_t) cargs.key_len)
> > +	return grub_error (GRUB_ERR_FILE_READ_ERROR, (N_("reading key file")));
> > +    }
> > +
> >    if (state[0].set) /* uuid */
> >      {
> >        int found_uuid;
> > @@ -1397,7 +1478,9 @@ GRUB_MOD_INIT (cryptodisk)
> >  {
> >    grub_disk_dev_register (&grub_cryptodisk_dev);
> >    cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
> > -			      N_("[-p password] [-H file] <SOURCE|-u UUID|-a|-b>"),
> > +			      N_("[ [-p password] | [-k keyfile"
> > +				 " [-O keyoffset] [-S keysize] ] ] [-H file]"
> > +				 " <SOURCE|-u UUID|-a|-b>"),
> >  			      N_("Mount a crypto device."), options);
> >    grub_procfs_register ("luks_script", &luks_script);
> >  }
> > diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> > index 9fe451de92..d94df68b65 100644
> > --- a/include/grub/cryptodisk.h
> > +++ b/include/grub/cryptodisk.h
> > @@ -62,6 +62,8 @@ typedef enum
> >  #define GRUB_CRYPTODISK_MAX_KEYLEN 128
> >  #define GRUB_CRYPTODISK_MAX_PASSPHRASE 256
> >
> > +#define GRUB_CRYPTODISK_MAX_KEYFILE_SIZE 8192
> 
> This constant is not used here. I think it should be used in this patch
> to check limits. Probably somewhere around proposed grub_sub(). Than
> maybe we do not need grub_sub().

Yep, its used, see above.

Glenn

