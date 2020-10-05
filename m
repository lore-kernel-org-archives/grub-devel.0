Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kPJ5E-0005mI-3h
	for mharc-grub-devel@gnu.org; Mon, 05 Oct 2020 01:30:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59398)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kPJ5C-0005mA-0y
 for grub-devel@gnu.org; Mon, 05 Oct 2020 01:30:46 -0400
Received: from mail-pg1-x544.google.com ([2607:f8b0:4864:20::544]:36611)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kPJ59-0003Go-LW
 for grub-devel@gnu.org; Mon, 05 Oct 2020 01:30:45 -0400
Received: by mail-pg1-x544.google.com with SMTP id x16so5281421pgj.3
 for <grub-devel@gnu.org>; Sun, 04 Oct 2020 22:30:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=rfCmyo5+XjoTxoGU3AGAFG1kWQB4/+DkwGC1cgUOWi4=;
 b=bkSza24GMmNop8FvjA97ft9gN/Ife+ngYsVZmXglkoMHtr0UXNl/nn6HMEvdPL9uoY
 pznMgbx271Z1nXun3r716M8ky3292HRttXU3ufL2unc9nKhbSik7TB7dURl5/1Lu6NDZ
 d9hMNg6912MiJyzqHhjopvUkEWUuwc0uNfoYLlo8FmSwVjCeLxhklepbvPE6NENawGqh
 PXbodphu8s2J8hqdrrCT9XgdVYgq7D+muOafMVnMVsB+ZoZ7BaANTnhkBo8AeIEKJgeC
 +dLoqhGQPpK+ajM/CmoSSKfqO4vJQ1c1I2uyX4wJ0ZVJRCPqY/cPPcZ+bsm9BdJgyGvh
 Bh5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=rfCmyo5+XjoTxoGU3AGAFG1kWQB4/+DkwGC1cgUOWi4=;
 b=fFd5S5MKOnlNkoqaFzIjAYwV5JsS/bT43UMsoWe8dPB+OiXf6R/vYTAjnsdXVbaW0P
 eXwCsvkGzbyp2bOFEyu2vnMOJ4laou0tYla8n4jAUhlGXDCWltZUrgzgINAXYzpTeBxZ
 Fyf8nBsyUq9iJT4GlEYQ9MzOMLZ0qczmKVPlIHpEWV6/n9Tl4ng9rs51mc2/+I+Uknvk
 HFn45S7aEMa95QDVD2fsGXWlzBVUVP8+3DQdDdve4343ebSu4D/KQ2N4OjOvu4v8F78A
 aQeH2tNNG6TdUztCk6NSxPXMjbea+zWMB+uPbqHuU0CzROQcz1k1QHvHyJibhYPNqmFE
 F8Iw==
X-Gm-Message-State: AOAM5323r5eHR73bgrn0eNLz0fk8dUNfuNi48LSUoL5UVgrVBwaXZhiw
 KhLJqIIEjQCOVQ8ZMs60PMSllA==
X-Google-Smtp-Source: ABdhPJxP7rdA/Avh0vaUNFgyNRolUm1NOxD5Pfeyx8sCvYXuLuA2P9VtdL1TTLQLQmg2hXVS665FUA==
X-Received: by 2002:a65:538e:: with SMTP id x14mr12534081pgq.136.1601875841382; 
 Sun, 04 Oct 2020 22:30:41 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id x16sm395938pff.14.2020.10.04.22.30.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 Oct 2020 22:30:41 -0700 (PDT)
Date: Mon, 5 Oct 2020 00:30:32 -0500
From: Glenn Washburn <development@efficientek.com>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GNU GRUB <grub-devel@gnu.org>, John Lane
 <john@lane.uk.net>
Subject: Re: [PATCH v6 5/6] cryptodisk: enable the backends to implement key
 files
Message-ID: <20201005003032.3af8ab94@crass-HP-ZBook-15-G2>
In-Reply-To: <20200819150914.13673-6-GNUtoo@cyberdimension.org>
References: <20200819150914.13673-1-GNUtoo@cyberdimension.org>
 <20200819150914.13673-6-GNUtoo@cyberdimension.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::544;
 envelope-from=development@efficientek.com; helo=mail-pg1-x544.google.com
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
X-List-Received-Date: Mon, 05 Oct 2020 05:30:46 -0000

There are a couple issues with format string conversions that do not
currently cause building to fail.  However, they will when/if my strict
format string checking for grub_error is accepted.  Its best to fix
them anyway.

On Wed, 19 Aug 2020 17:09:13 +0200
Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org> wrote:

> From: John Lane <john@lane.uk.net>
> 
> Signed-off-by: John Lane <john@lane.uk.net>
> GNUtoo@cyberdimension.org: rebase, patch split, small fixes, commit
> message Signed-off-by: Denis 'GNUtoo' Carikli
> <GNUtoo@cyberdimension.org> Reviewed-by: Patrick Steinhardt
> <ps@pks.im> ---
> Changelog since v3:
> -------------------
> - Fixed the size formating with PRIuGRUB_SIZE
> - Added Reviewed-by
> 
> ChangeLog since v4:
> -------------------
> - Style fixes:
>   - Added missing space between function and '('
>   - Removed trailing backslashes in split strings
> 
> ChangeLog since v5:
> -------------------
> - No changes
> ---
>  grub-core/disk/cryptodisk.c | 87
> ++++++++++++++++++++++++++++++++++++- grub-core/disk/geli.c       |
> 7 +-- grub-core/disk/luks.c       |  7 ++-
>  grub-core/disk/luks2.c      |  7 +--
>  include/grub/cryptodisk.h   |  5 ++-
>  include/grub/file.h         |  2 +
>  6 files changed, 106 insertions(+), 9 deletions(-)
> 
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index 6ad2e486e..dd94736d3 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -42,6 +42,9 @@ static const struct grub_arg_option options[] =
>      {"all", 'a', 0, N_("Mount all."), 0, 0},
>      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."),
> 0, 0}, {"header", 'H', 0, N_("Read header from file"), 0,
> ARG_TYPE_STRING},
> +    {"keyfile", 'k', 0, N_("Key file"), 0, ARG_TYPE_STRING},
> +    {"keyfile-offset", 'O', 0, N_("Key file offset (bytes)"), 0,
> ARG_TYPE_INT},
> +    {"keyfile-size", 'S', 0, N_("Key file data size (bytes)"), 0,
> ARG_TYPE_INT}, {0, 0, 0, 0, 0, 0}
>    };
>  
> @@ -972,6 +975,8 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
>  static int check_boot, have_it;
>  static char *search_uuid;
>  static grub_file_t hdr;
> +static grub_uint8_t *key,
> keyfile_buffer[GRUB_CRYPTODISK_MAX_KEYFILE_SIZE]; +static
> grub_ssize_t key_size; 
>  static void
>  cryptodisk_close (grub_cryptodisk_t dev)
> @@ -1002,7 +1007,7 @@ grub_cryptodisk_scan_device_real (const char
> *name, grub_disk_t source) if (!dev)
>        continue;
>      
> -    err = cr->recover_key (source, dev, hdr);
> +    err = cr->recover_key (source, dev, hdr, key, key_size);
>      if (err)
>      {
>        cryptodisk_close (dev);
> @@ -1112,6 +1117,86 @@ grub_cmd_cryptomount (grub_extcmd_context_t
> ctxt, int argc, char **args) hdr = NULL;
>  
>    have_it = 0;
> +  key = NULL;
> +
> +  if (state[4].set) /* keyfile */
> +    {
> +      const char *p = NULL;
> +      grub_file_t keyfile;
> +      int keyfile_offset;
> +      grub_size_t requested_keyfile_size = 0;
> +
> +
> +      if (state[5].set) /* keyfile-offset */
> +	{
> +	  keyfile_offset = grub_strtoul (state[5].arg, &p, 0);
> +
> +	  if (grub_errno != GRUB_ERR_NONE)
> +	    return grub_errno;
> +
> +	  if (*p != '\0')
> +	    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +			       N_("unrecognized number"));
> +	}
> +      else
> +	{
> +	  keyfile_offset = 0;
> +	}
> +
> +      if (state[6].set) /* keyfile-size */
> +	{
> +	  requested_keyfile_size = grub_strtoul (state[6].arg, &p,
> 0); +
> +	  if (*p != '\0')
> +	    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +			       N_("unrecognized number"));
> +
> +	  if (grub_errno != GRUB_ERR_NONE)
> +	    return grub_errno;
> +
> +	  if (requested_keyfile_size >
> GRUB_CRYPTODISK_MAX_KEYFILE_SIZE)
> +	    return grub_error (GRUB_ERR_OUT_OF_RANGE,
> +			      N_("Key file size exceeds maximum (%"
> +				 PRIuGRUB_SIZE ")\n"),
> +			      GRUB_CRYPTODISK_MAX_KEYFILE_SIZE);

The macro GRUB_CRYPTODISK_MAX_KEYFILE_SIZE gets expanded to an integer
literal which gets type cast as an int, but PRIuGRUB_SIZE expects long
or long long.  I'd say use "%d" instead of PRIuGRUB_SIZE because
GRUB_CRYPTODISK_MAX_KEYFILE_SIZE is a literal and won't change with
architecture.

> +	  if (requested_keyfile_size == 0)
> +	    return grub_error (GRUB_ERR_OUT_OF_RANGE,
> +			      N_("Key file size is 0\n"));
> +	}
> +
> +      keyfile = grub_file_open (state[4].arg,
> +
> GRUB_FILE_TYPE_CRYPTODISK_ENCRYPTION_KEY);
> +      if (!keyfile)
> +	return grub_errno;
> +
> +      if (grub_file_seek (keyfile, keyfile_offset) == (grub_off_t)-1)
> +	return grub_errno;
> +
> +      if (requested_keyfile_size)
> +	{
> +	  if (requested_keyfile_size > (keyfile->size -
> keyfile_offset))
> +	    return grub_error (GRUB_ERR_FILE_READ_ERROR,
> +			       N_("Keyfile is too small: "
> +				  "requested %" PRIuGRUB_SIZE "
> bytes, "
> +				  "but the file only has %"
> PRIuGRUB_SIZE
> +				  " bytes.\n"),
> +			       requested_keyfile_size,
> +			       keyfile->size);

The type of keyfile->size is grub_off_t which is typedef'd from
grub_uint64_t.  There is no problem when building for x86_64 because
PRIuGRUB_SIZE expands to %llu, which accepts a 64-bit uint.  But when
compiling for i386, PRIuGRUB_SIZE expands to %lu, which accepts a
32-bit uint.  This will cause the strict format string checking to fail
the build.  I recommend changing the second PRIuGRUB_SIZE to
PRIuGRUB_UINT64_T.

> +
> +	  key_size = requested_keyfile_size;
> +	}
> +      else
> +	{
> +	  key_size = keyfile->size - keyfile_offset;
> +	}
> +
> +      if (grub_file_read (keyfile, keyfile_buffer, key_size) !=
> key_size)
> +	return grub_error (GRUB_ERR_FILE_READ_ERROR,
> +			   (N_("Error reading key file\n")));
> +      key = keyfile_buffer;
> +    }
> +
>    if (state[0].set)
>      {
>        grub_cryptodisk_t dev;


