Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nCEdj-0002mi-BU
	for mharc-grub-devel@gnu.org; Tue, 25 Jan 2022 00:45:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44448)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nCEdc-0002m6-Sy
 for grub-devel@gnu.org; Tue, 25 Jan 2022 00:45:05 -0500
Received: from [2607:f8b0:4864:20::1031] (port=33548
 helo=mail-pj1-x1031.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nCEda-0004l6-LN
 for grub-devel@gnu.org; Tue, 25 Jan 2022 00:45:04 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 g11-20020a17090a7d0b00b001b2c12c7273so946215pjl.0
 for <grub-devel@gnu.org>; Mon, 24 Jan 2022 21:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=jdGhnqaT239AG98GOFdB9ufRYGYzcDspnFzEGXcJtME=;
 b=LG53ojjY2jzQmJfqQ0bDWdUU+R19TjSXFThA2QUwREZYd83HRh6rXwjEL+aa3mbtsf
 W5RbpxMhKUb7WFcDMN8mVyeDGRJft15Q9oOmdNSjNsFDDh8ab3l6AxMI3bL92VeN7tN0
 JQcnWpG+galFmNKMzWvkACHn5iX5cAq4AWaJ4YsWP6/rvLqQFD3o4awWkrq1yAyjvDju
 nGVvDYztSxhQ99vhuf18P4yFu3hY+9EmLrDGEvZStpbbpqSbgdHyeLSjHfxtWl217tqg
 CWC3Hv4uEPQri3KZSMlEJG6Wmwmmi5GQ+MNBkfqq5k6MbnEUrsQewcAT/We1mBBSxJbN
 Pwlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=jdGhnqaT239AG98GOFdB9ufRYGYzcDspnFzEGXcJtME=;
 b=kaih6wQDoe30XFstvexaRYuZtMeInztMy2iU2jZlwATTkDLVmm54+sPlQ9FUEWH98p
 C8qMc5zXcmJaKFOoEK2WvS4oB5QFr4HoIhnmh91ioTXscy6dReVNcrxfQiXuY8M4aMbC
 xC5oiONbS9gOPWjWF10XE4Hgp/zV8mwCw5jN1h0O2/w/25Wvr4LdYm95ENgicRH/qmqP
 pbykY9bULWUD17uHldy3GT87tW8OpAgtIRq53H3F6Hm7N25WD4touBeDIEPWDoTsqKiS
 GAU5uipsS3SUgBkEfx9cfkaFT92qvdEQ2dD2Adr8IbCZpJjdk1tXRa2fh2fB5FBI+yXx
 sZzA==
X-Gm-Message-State: AOAM530Di4bHxKinaxhdv30bjaXpQL6X+261ekBxh4QdO6dukn5tic2e
 bA9FJ+Ui7KWx8YQ0cry94tijog==
X-Google-Smtp-Source: ABdhPJxWLC7llJ5q06oWbU34ZhnL2hOPL8a5zCReXQLTlgP8OqWGxd0ZZpzAfLUSShie5Qi9UxXYcw==
X-Received: by 2002:a17:90a:d584:: with SMTP id
 v4mr1813102pju.139.1643089501014; 
 Mon, 24 Jan 2022 21:45:01 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (yal.riseup.net. [199.58.83.9])
 by smtp.gmail.com with ESMTPSA id z14sm13580909pgr.34.2022.01.24.21.44.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Jan 2022 21:45:00 -0800 (PST)
Date: Mon, 24 Jan 2022 23:42:37 -0600
From: Glenn Washburn <development@efficientek.com>
To: Hernan Gatta <hegatta@linux.microsoft.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, James Bottomley
 <jejb@linux.ibm.com>, James Bottomley
 <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH 4/5] cryptodisk: Support key protectors
Message-ID: <20220124234237.2b961106@crass-HP-ZBook-15-G2>
In-Reply-To: <1643033538-19024-5-git-send-email-hegatta@linux.microsoft.com>
References: <1643033538-19024-1-git-send-email-hegatta@linux.microsoft.com>
 <1643033538-19024-5-git-send-email-hegatta@linux.microsoft.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::1031
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=development@efficientek.com; helo=mail-pj1-x1031.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 25 Jan 2022 05:45:09 -0000

On Mon, 24 Jan 2022 06:12:17 -0800
Hernan Gatta <hegatta@linux.microsoft.com> wrote:

> From: Hernan Gatta <hegatta@microsoft.com>
> 
> Add a new parameter to cryptomount to support the key protectors framework: -k.
> This parameter is accepted whenever the cryptomount command is used to mount a
> specific disk either via a disk specification (e.g., (hd0,gpt1)) or by UUID, but
> not when disks are mounted in bulk (i.e., via -a or -b). The parameter is used
> to automatically retrieve a key from the specified key protector.

Why shouldn't key protectors be used to try to unlock all devices that
a backend identified as being able to unlock? Specifically, can a key
stored via the TPM be used for multiple devices? With respect to a
future unencrypted keyfile protector, it is certainly the case that it
can be applied to multiple devices.

> 
> Signed-off-by: <Hernan Gatta hegatta@linux.microsoft.com>
> ---
>  Makefile.util.def           |  1 +
>  grub-core/disk/cryptodisk.c | 21 ++++++++++++++++++++-
>  2 files changed, 21 insertions(+), 1 deletion(-)
> 
> diff --git a/Makefile.util.def b/Makefile.util.def
> index f8b356c..39b53b3 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -35,6 +35,7 @@ library = {
>    common = grub-core/kern/list.c;
>    common = grub-core/kern/misc.c;
>    common = grub-core/kern/partition.c;
> +  common = grub-core/kern/protectors.c;
>    common = grub-core/lib/crypto.c;
>    common = grub-core/lib/json/json.c;
>    common = grub-core/disk/luks.c;
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index 4970973..176dd56 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -26,6 +26,7 @@
>  #include <grub/file.h>
>  #include <grub/procfs.h>
>  #include <grub/partition.h>
> +#include <grub/protector.h>
>  
>  #ifdef GRUB_UTIL
>  #include <grub/emu/hostdisk.h>
> @@ -42,6 +43,7 @@ static const struct grub_arg_option options[] =
>      {"all", 'a', 0, N_("Mount all."), 0, 0},
>      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0},
>      {"password", 'p', 0, N_("Password to open volumes."), 0, ARG_TYPE_STRING},
> +    {"protector", 'k', 0, N_("Unlock disk using the specified key protector."), 0, ARG_TYPE_STRING},

This conflicts with the keyfile and detached header patch series as is.
Ultimately, this is probably the right way to go and there will be an
protector for using unencrypted keyfiles.

Another option is to use -P for protectors and -k for keyfiles and have
two separate methods of using unencrypted keyfiles. I generally don't
like having two methods, the only benefit is that I believe the
--keyfile method is more intuitive. To use the keyfile protector the
user unfamiliar with these features will likely need to consult the
documentation.

>      {0, 0, 0, 0, 0, 0}
>    };
>  
> @@ -1160,6 +1162,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>  {
>    struct grub_arg_list *state = ctxt->state;
>    struct grub_cryptomount_args cargs = {0};
> +  grub_err_t err;
>  
>    if (argc < 1 && !state[1].set && !state[2].set)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
> @@ -1167,12 +1170,28 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>    if (grub_cryptodisk_list == NULL)
>      return grub_error (GRUB_ERR_BAD_MODULE, "no cryptodisk modules loaded");
>  
> +  if (state[3].set && state[4].set) /* password and key protector */
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                       "a password and a key protector cannot both be set");
> +
> +  if (state[4].set && argc < 1) /* key protector */
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                       "key protectors require a device name or UUID");

Referring to the my first comment, I think we can get rid of this if
block.

> +
>    if (state[3].set) /* password */
>      {
>        cargs.key_data = (grub_uint8_t *) state[3].arg;
>        cargs.key_len = grub_strlen (state[3].arg);
>      }
>  
> +  if (state[4].set) /* key protector */
> +    {
> +      err = grub_key_protector_recover_key (state[4].arg, &cargs.key_data,
> +                                                          &cargs.key_len);
> +      if (err)
> +        grub_printf_ (N_("Could not recover key from key protector.\n"));

Why is this not returning with an error here? Is it believed that
perhaps the device can be unlocked without recovering a key (even
though the user explicitly specified that a key should be used?)?

> +    }
> +
>    if (state[0].set) /* uuid */
>      {
>        int found_uuid;
> @@ -1385,7 +1404,7 @@ GRUB_MOD_INIT (cryptodisk)
>  {
>    grub_disk_dev_register (&grub_cryptodisk_dev);
>    cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
> -			      N_("[-p password] <SOURCE|-u UUID|-a|-b>"),
> +			      N_("[-p password] [-k protector[:args]] <SOURCE|-u UUID|-a|-b>"),

This looks eerily similiar to what I proposed to James in response to
his SEV patches[1]. As such, I am in favor of this syntax and it looks
to me like a framework that James can use for his SEV series.

Glenn

>  			      N_("Mount a crypto device."), options);
>    grub_procfs_register ("luks_script", &luks_script);
>  }

[1] https://lists.gnu.org/archive/html/grub-devel/2020-11/msg00105.html

