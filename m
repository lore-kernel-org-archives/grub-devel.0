Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nuIgT-0000Om-R3
	for mharc-grub-devel@gnu.org; Thu, 26 May 2022 14:58:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51590)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nuIgS-0000O5-M4
 for grub-devel@gnu.org; Thu, 26 May 2022 14:58:08 -0400
Received: from mail-vk1-xa2e.google.com ([2607:f8b0:4864:20::a2e]:37814)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nuIgQ-0007xU-CF
 for grub-devel@gnu.org; Thu, 26 May 2022 14:58:08 -0400
Received: by mail-vk1-xa2e.google.com with SMTP id bs5so1101955vkb.4
 for <grub-devel@gnu.org>; Thu, 26 May 2022 11:58:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=9HBRlerYzPvQNqK9XNRrZrht9i7pIJ81LMJAQ/85LIM=;
 b=WhDvkJAKpDXfhEeFkBDEiqxUzbUDZPH6FWDOLUYlcdKfoM9XDPRDvctxDW2os8QH6d
 PpQVS2hRLOuxMM6LS4h0bsnSSI+acWmMo7ZGjbmtbNsVl9VqxRNeRva3Dlk+3l01Zq0E
 WCU28LVj9EahO/yg7tsctvUI/P4iL3FJ3i5eDsJfhahXPSLA0itJY1GGcOqjBJv58bi7
 7XHq0t+4CR97GcX6FVImXBP2Z+SORy+0FxdDoFUwtzutQb4KPZuPCElhQEbQQwj00w+P
 39CXqKCiNn+8b+bOvgvEwLSnyWpo/JOzq+nt+wj/EDuzjB9qfgagOKU/luDup2RkVvb9
 uYHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=9HBRlerYzPvQNqK9XNRrZrht9i7pIJ81LMJAQ/85LIM=;
 b=UADKqDxQCicjXMCbtanxJc/khwatIJJCvaQFdxzFEgcrrAK3VQJBIciI8YvC4ZVt0J
 MKyaCuglN0fDLWXz1BuJX0RvMtz5BKn+wR1OIUGYDdeS2uzcgCa998foH6iHiDFIBFVD
 m04n3NWigOZAIRvHoU30X5oP9KwiJ1rS5+pBv53bEjlgHH9fynTjSwLYfhz2cWJcPpZM
 ZD2PGpnQdYT1oOVPkqyfEMTmIkPyBOext77n9yRLGKv0IQJGoEUAwmj9F3K0HT2JcDJ9
 o4Xib7JNyhT3+IaHAe5iWq6niyh19Xt+rR4CkzAHAOzgI0m3cW/nBb/AnxIL68QmeNnK
 b6dw==
X-Gm-Message-State: AOAM533gEdhEtWMSQggELv1nLzMrDB79qmy13IfTY+aUOV/Uawq3uxQG
 F+0gQ2QwX2Cuanv41ja2NfQyovlDKb+hWg==
X-Google-Smtp-Source: ABdhPJyc9h7lyvDDW0b3CBlEvCApHyDtDO/2N9zFP19r/nvxNRpRtmDuDZTRUuNCbkBrjhAIhqW/zQ==
X-Received: by 2002:a1f:cd86:0:b0:356:fe6e:787c with SMTP id
 d128-20020a1fcd86000000b00356fe6e787cmr14251505vkg.33.1653591484705; 
 Thu, 26 May 2022 11:58:04 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 u25-20020ab02999000000b003626f894df5sm231675uap.35.2022.05.26.11.58.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 May 2022 11:58:04 -0700 (PDT)
Date: Thu, 26 May 2022 13:57:56 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH v3 3/5] cryptodisk: Add options to cryptomount to
 support keyfiles
Message-ID: <20220526135756.26f377d9@crass-HP-ZBook-15-G2>
In-Reply-To: <20220526142413.izh7uh5etqcqzhzz@tomti.i.net-space.pl>
References: <cover.1653074546.git.development@efficientek.com>
 <bc6e02ab0bbbebce265c42cbf9867597d4d37844.1653074546.git.development@efficientek.com>
 <20220526142413.izh7uh5etqcqzhzz@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2e;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2e.google.com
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
X-List-Received-Date: Thu, 26 May 2022 18:58:08 -0000

On Thu, 26 May 2022 16:24:13 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, May 20, 2022 at 02:32:17PM -0500, Glenn Washburn wrote:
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
> >  grub-core/disk/cryptodisk.c | 81 ++++++++++++++++++++++++++++++++++++-
> >  include/grub/cryptodisk.h   |  2 +
> >  include/grub/file.h         |  2 +
> >  3 files changed, 84 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index 9f5dc7acb..1198cb0e6 100644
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
> > @@ -1172,6 +1175,80 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >        cargs.key_len = grub_strlen (state[3].arg);
> >      }
> >
> > +  if (state[4].set) /* keyfile */
> > +    {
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
> > +	    return grub_error (grub_errno,
> > +			       N_("non-numeric or invalid keyfile offset `%s'"),
> > +			       state[5].arg);
> > +	}
> > +
> > +      if (state[6].set) /* keyfile-size */
> > +	{
> > +	  grub_errno = GRUB_ERR_NONE;
> > +	  keyfile_size = grub_strtoull (state[6].arg, &p, 0);
> > +
> > +	  if (state[6].arg[0] == '\0' || *p != '\0')
> > +	    return grub_error (grub_errno,
> > +			       N_("non-numeric or invalid keyfile size `%s'"),
> > +			       state[6].arg);
> > +
> > +	  if (keyfile_size == 0)
> > +	    return grub_error (GRUB_ERR_OUT_OF_RANGE, N_("key file size is 0"));
> > +
> > +	  if (keyfile_size > GRUB_CRYPTODISK_MAX_KEYFILE_SIZE)
> > +	    return grub_error (GRUB_ERR_OUT_OF_RANGE,
> > +			       N_("key file size exceeds maximum (%d)"),
> > +			       GRUB_CRYPTODISK_MAX_KEYFILE_SIZE);
> > +	}
> > +
> > +      keyfile = grub_file_open (state[4].arg,
> > +				GRUB_FILE_TYPE_CRYPTODISK_ENCRYPTION_KEY);
> > +      if (keyfile == NULL)
> > +	return grub_errno;
> > +
> > +      if (keyfile_offset > keyfile->size)
> > +	return grub_error (GRUB_ERR_OUT_OF_RANGE,
> > +			   N_("Keyfile offset, %llu, is greater than"
> > +			      "keyfile size, %" PRIuGRUB_UINT64_T),
> > +			   keyfile_offset, keyfile->size);
> > +
> > +      if (grub_file_seek (keyfile, (grub_off_t) keyfile_offset) == (grub_off_t) -1)
> > +	return grub_errno;
> > +
> > +      if (keyfile_size != 0)
> > +	{
> > +	  if (keyfile_size > (keyfile->size - keyfile_offset))
> > +	    return grub_error (GRUB_ERR_FILE_READ_ERROR,
> > +			       N_("keyfile is too small: requested %llu bytes,"
> > +				  " but the file only has %" PRIuGRUB_UINT64_T
> 
> If you cast subtraction result to grub_size_t below then PRIuGRUB_UINT64_T
> should be replaced with PRIuGRUB_SIZE. Or maybe it would be safer if we
> do s/grub_size_t/grub_off_t/ instead of changing format string. This does
> not matter today but...
> 
> Otherwise all patches LGTM -> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> So, I can fix the issue mentioned above for you before push.

Sounds great. Glad to finally get this series off my plate.

Glenn

