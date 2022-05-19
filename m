Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nrnPH-0000ag-EF
	for mharc-grub-devel@gnu.org; Thu, 19 May 2022 17:10:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37860)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nrnPF-0000aK-OU
 for grub-devel@gnu.org; Thu, 19 May 2022 17:10:01 -0400
Received: from mail-ua1-x92b.google.com ([2607:f8b0:4864:20::92b]:39490)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nrnPB-00055a-Mu
 for grub-devel@gnu.org; Thu, 19 May 2022 17:10:01 -0400
Received: by mail-ua1-x92b.google.com with SMTP id j20so2412014uan.6
 for <grub-devel@gnu.org>; Thu, 19 May 2022 14:09:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=t5PDY37SUnjx8KVCvFBc8nLmEUAUZUH9VH8SkHa64oY=;
 b=ALhNeB8bh1cY4KUHCDMYiF0cWBfHiaynb5Bl94U3Ht5YNQ4J3Qbr52QxrKmOjF03dO
 e8U3T07pVI/2gnGAAAjAh+8xZveYsqXrsb28cdDYgkulQQToZJxYouulyjeeTLxQUDNY
 N+Mwo6ma2BTWjqQkpXuHQNa8dnjpxqOdXIWAK5fLoQ07DHkswqUeezGaPWcCnsS7KBSW
 sqiyfWGJP0PXZ/AAwus3U6FKu2ByOdTYH/pXeEunxG1KjvCvuLf/hiHky9DAm9XOpUw4
 UktpC/lHQqpPenXxD5OXo4JaG+IDM+R8/mm+bbBi4ICT6Ti/UTQQidsuH2iQCyrq1z90
 znYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=t5PDY37SUnjx8KVCvFBc8nLmEUAUZUH9VH8SkHa64oY=;
 b=tLYHqB2G72qlvNmFfQui4u3kpv4MmJQCS57BfKEwcRM9UikDQEge5VHNuYiLKSz2TT
 1gsF/udKGgAyMG7d8Kw/LpgkFljPXSPW6WKqV1AvANVVBe90OJ2wCziErPd7eUjcCN7x
 hnNPp34Ac2z96DAwqRaGxW+Fl3uaF95hjtEjwSQl6xxq4S6eeVfkVrfYOxIJaOpmYdVn
 vf10Ta1Il0H9Igpj7Ub7KoyhBjsFjz/apLkhPVScdJEii72k2g4dIXUHHoHhsPaQKiro
 8KcXrj/E4ehOweXZPPvIPb//8qJQW4+ZyF63a39GU8KkEe0kIFSfQiyn/JFsZx3HEpek
 2TXA==
X-Gm-Message-State: AOAM532q5dG6u0NL0N7rjPSEO5Y8ZsR6RlqwxxPhRom0LjHZG2NrPtiC
 M2YuEXfSwJ9a95dhX1Ksb1OoHA==
X-Google-Smtp-Source: ABdhPJytj0QSTt9OMVhBSJMDghz1QTRVNT8+UR2olvP+8eDqyzEYwUcB1Nm3o4SBvvfhjXZTy9zW4w==
X-Received: by 2002:ab0:28d8:0:b0:368:c19f:97c7 with SMTP id
 g24-20020ab028d8000000b00368c19f97c7mr2901371uaq.32.1652994591490; 
 Thu, 19 May 2022 14:09:51 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 n136-20020a1fbd8e000000b0034e6f1fd059sm365781vkf.35.2022.05.19.14.09.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 May 2022 14:09:51 -0700 (PDT)
Date: Thu, 19 May 2022 16:09:37 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH v2 3/5] cryptodisk: Add options to cryptomount to
 support keyfiles
Message-ID: <20220519160937.6a3ac3fa@crass-HP-ZBook-15-G2>
In-Reply-To: <20220519182312.6msrduuubx77hcur@tomti.i.net-space.pl>
References: <cover.1652461132.git.development@efficientek.com>
 <34816c2654236ea667ad7e6a29ff08c40050ce2e.1652461132.git.development@efficientek.com>
 <20220519182312.6msrduuubx77hcur@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::92b;
 envelope-from=development@efficientek.com; helo=mail-ua1-x92b.google.com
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
X-List-Received-Date: Thu, 19 May 2022 21:10:02 -0000

On Thu, 19 May 2022 20:23:12 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, May 13, 2022 at 12:00:49PM -0500, Glenn Washburn wrote:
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
> >  grub-core/disk/cryptodisk.c | 104 +++++++++++++++++++++++++++++++++++-
> >  include/grub/cryptodisk.h   |   2 +
> >  include/grub/file.h         |   2 +
> >  3 files changed, 107 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index 9f5dc7acb..94640b502 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -42,6 +42,9 @@ static const struct grub_arg_option options[] =
> >      {"all", 'a', 0, N_("Mount all."), 0, 0},
> >      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0},
> >      {"password", 'p', 0, N_("Password to open volumes."), 0, ARG_TYPE_STRING},
> > +    {"key-file", 'k', 0, N_("Key file"), 0, ARG_TYPE_STRING},
> > +    {"keyfile-offset", 'O', 0, N_("Key file offset (bytes)"), 0, ARG_TYPE_INT},
> > +    {"keyfile-size", 'S', 0, N_("Key file data size (bytes)"), 0, ARG_TYPE_INT},
> >      {0, 0, 0, 0, 0, 0}
> >    };
> >
> > @@ -1172,6 +1175,103 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >        cargs.key_len = grub_strlen (state[3].arg);
> >      }
> >
> > +  if (state[4].set) /* keyfile */
> > +    {
> > +      char tmp_errmsg[GRUB_MAX_ERRMSG];
> > +      const char *p = NULL;
> > +      grub_file_t keyfile;
> > +      unsigned long long keyfile_offset = 0, keyfile_size = 0;
> > +
> > +      if (state[5].set) /* keyfile-offset */
> > +	{
> > +	  grub_errno = GRUB_ERR_NONE;
> > +	  keyfile_offset = grub_strtoull (state[5].arg, &p, 0);
> > +
> > +	  if (state[5].arg[0] == '\0' || *p != '\0')
> > +	    {
> > +	      if (grub_errno != GRUB_ERR_NONE)
> > +		{
> > +		  grub_strncpy (tmp_errmsg, grub_errmsg, GRUB_MAX_ERRMSG);
> > +		  return grub_error (grub_errno,
> > +				     N_("non-numeric or invalid keyfile offset `%s': %s"),
> > +				     state[5].arg, tmp_errmsg);
> > +		}
> > +	      else
> > +		return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +				   N_("invalid keyfile offset `%s': non-numeric"
> > +				      " characters at end of number"),
> > +				   state[5].arg);
> 
> I think this does not give us a lot of value. I would just do
> 
>    if (state[5].arg[0] == '\0' || *p != '\0')
>      return grub_error (GRUB_ERR_BAD_NUMBER, ...

Even low value error information can be quite valuable to those that
need it. Despite that, I'll make the suggested change.

> 
> > +	    }
> > +	}
> > +
> > +      if (state[6].set) /* keyfile-size */
> > +	{
> > +	  grub_errno = GRUB_ERR_NONE;
> > +	  keyfile_size = grub_strtoull (state[6].arg, &p, 0);
> > +
> > +	  if (state[6].arg[0] == '\0' || *p != '\0')
> > +	    {
> > +	      if (grub_errno != GRUB_ERR_NONE)
> > +		{
> > +		  grub_strncpy (tmp_errmsg, grub_errmsg, GRUB_MAX_ERRMSG);
> > +		  return grub_error (grub_errno,
> > +				     N_("non-numeric or invalid keyfile offset `%s': %s"),
> > +				     state[5].arg, tmp_errmsg);
> > +		}
> > +	      else
> > +		return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +				   N_("invalid keyfile offset `%s': non-numeric"
> > +				      " characters at end of number"),
> > +				   state[6].arg);
> 
> Ditto.
> 
> > +	    }
> > +
> > +	  if (keyfile_size > GRUB_CRYPTODISK_MAX_KEYFILE_SIZE)
> > +	    return grub_error (GRUB_ERR_OUT_OF_RANGE,
> > +			       N_("key file size exceeds maximum (%d)"),
> > +			       GRUB_CRYPTODISK_MAX_KEYFILE_SIZE);
> > +
> > +	  if (keyfile_size == 0)
> > +	    return grub_error (GRUB_ERR_OUT_OF_RANGE, N_("key file size is 0"));
> 
> Nit, I would move this before the "if (keyfile_size > ...". This would
> be more natural.

Sure thing.

Glenn

> 
> Daniel

