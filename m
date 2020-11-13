Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kdSB8-0002eE-BF
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2020 01:03:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38214)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kdSB5-0002db-Jf
 for grub-devel@gnu.org; Fri, 13 Nov 2020 01:03:21 -0500
Received: from mail-oi1-x241.google.com ([2607:f8b0:4864:20::241]:43291)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kdSB2-00066L-8H
 for grub-devel@gnu.org; Fri, 13 Nov 2020 01:03:19 -0500
Received: by mail-oi1-x241.google.com with SMTP id t143so9239401oif.10
 for <grub-devel@gnu.org>; Thu, 12 Nov 2020 22:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=RUNMQCxfL5KaUtVoKCkv3yKihtVBsVhDsKIPM5lTATE=;
 b=RGY2N/afLFHn55iCa5cpLj9weVxVpeJq/+YZ2NhwpcPSgI7ROqXTHCveMKWaw6Pauu
 FxWx1p1D9Ms2fDm/bO/3wnFSm/oNVfxYBnqvqYHLzAam8IeuhV7DthKXJgAldq5/IogW
 Oh8Tt+xS1zvaF61PIeXPCHDK5Kz4GsAPH9+2iENaBTWyw9Yhvr2gQskGmHAw3asxyf6r
 e2Z56pbdtz03vLFXaLJKC/vGUdmRCJOh2bHqtnYinwSCcnYE9+3tzpGxkLiXvKf4TcEh
 ns2+otzfB7L3UHOf0PCEvj2WMTClFQI02Td13xRG0Zo96g5PLRGAjLp5Uw3FXcv3sPLF
 pI5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=RUNMQCxfL5KaUtVoKCkv3yKihtVBsVhDsKIPM5lTATE=;
 b=Dx2Zad/laGVG5fnoxgbNi1HXtHUfb/lmYo1gh172i0PMuza1b9o3oJeZtpkpenAOco
 9iRa+8Rf2vYd3dB7rUBPli4KsJ2a6bHyRji0nHDu4dgc4PK1nBofxv3RYIGDVP8VmQbN
 U8SMRtnxdprGaouzxIO7L0sR+nmzzoyKm3dVPHmShln334rYYNlmZ0OTF0sPlOsmPzOR
 ztoCp++zwjlNueXZeWUirCpKf4T7WNHuy4XnboOD0AOjxM/h/Jd2xgjXJAFxiiufHi30
 IsPGaEzfMMnDBE8ysKuO0aZL1LyjVrhVFFJFYFtCZRG9wk+cNdxjCLBJ/TvLI6AU4LPq
 bJOQ==
X-Gm-Message-State: AOAM5337yzdfDMT0DMo6MHYQHf+TgbLd6aDIXR4XNzOFRs3ea/x+OTpN
 iti1NUn0Fk8BPnO3jBNJbq9b5g==
X-Google-Smtp-Source: ABdhPJyrTp0aMqZZbhlam6GS6bUaH2Pa1W8ol0TnHWxZPSiERrGeQAoy/3dbUEzuptACpX7PKk7/7g==
X-Received: by 2002:aca:bd06:: with SMTP id n6mr402640oif.116.1605247393204;
 Thu, 12 Nov 2020 22:03:13 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id 33sm1768918otr.25.2020.11.12.22.03.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 12 Nov 2020 22:03:13 -0800 (PST)
Date: Fri, 13 Nov 2020 00:02:56 -0600
From: Glenn Washburn <development@efficientek.com>
To: James Bottomley <jejb@linux.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 dovmurik@linux.vnet.ibm.com, Dov.Murik1@il.ibm.com, ashish.kalra@amd.com,
 brijesh.singh@amd.com, tobin@ibm.com, david.kaplan@amd.com,
 jon.grimm@amd.com, thomas.lendacky@amd.com, frankeh@us.ibm.com, "Dr . David
 Alan Gilbert" <dgilbert@redhat.com>
Subject: Re: [PATCH 1/3] cryptodisk: make the password getter and additional
 argument to recover_key
Message-ID: <20201113000256.47578926@crass-HP-ZBook-15-G2>
In-Reply-To: <20201113012206.24246-2-jejb@linux.ibm.com>
References: <20201113012206.24246-1-jejb@linux.ibm.com>
 <20201113012206.24246-2-jejb@linux.ibm.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::241;
 envelope-from=development@efficientek.com; helo=mail-oi1-x241.google.com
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
X-List-Received-Date: Fri, 13 Nov 2020 06:03:21 -0000

On Thu, 12 Nov 2020 17:22:04 -0800
James Bottomley <jejb@linux.ibm.com> wrote:

> For AMD SEV environments, the grub boot password has to be retrieved
> from a given memory location rather than prompted for.  This means
> that the standard password getter needs to be replaced with one that
> gets the passphrase from the SEV area and uses that instead.  Adding
> the password getter as a passed in argument to recover_key() makes
> this possible.
> 
> Signed-off-by: James Bottomley <jejb@linux.ibm.com>
> ---
>  grub-core/disk/cryptodisk.c |  2 +-
>  grub-core/disk/geli.c       |  5 +++--
>  grub-core/disk/luks.c       | 12 +++++++-----
>  grub-core/disk/luks2.c      | 12 +++++++-----
>  include/grub/cryptodisk.h   |  6 +++++-
>  5 files changed, 23 insertions(+), 14 deletions(-)
> 
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index a3d672f68..682f5a55d 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -997,7 +997,7 @@ grub_cryptodisk_scan_device_real (const char
> *name, grub_disk_t source) if (!dev)
>        continue;
>      
> -    err = cr->recover_key (source, dev);
> +    err = cr->recover_key (source, dev, grub_password_get);
>      if (err)
>      {
>        cryptodisk_close (dev);
> diff --git a/grub-core/disk/geli.c b/grub-core/disk/geli.c
> index e9d23299a..5514c16a3 100644
> --- a/grub-core/disk/geli.c
> +++ b/grub-core/disk/geli.c
> @@ -398,7 +398,8 @@ configure_ciphers (grub_disk_t disk, const char
> *check_uuid, }
>  
>  static grub_err_t
> -recover_key (grub_disk_t source, grub_cryptodisk_t dev)
> +recover_key (grub_disk_t source, grub_cryptodisk_t dev,
> +	     grub_passwd_cb *password_get)
>  {
>    grub_size_t keysize;
>    grub_uint8_t digest[GRUB_CRYPTO_MAX_MDLEN];
> @@ -442,7 +443,7 @@ recover_key (grub_disk_t source,
> grub_cryptodisk_t dev) source->partition ? "," : "", tmp ? : "",
>  		dev->uuid);
>    grub_free (tmp);

In luks.c and luks2.c below, grub_printf_ is made conditional, but not
here. It probably should be.

> -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> +  if (!password_get (passphrase, MAX_PASSPHRASE))
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not
> supplied"); 
>    /* Calculate the PBKDF2 of the user supplied passphrase.  */
> diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
> index 59702067a..165f4a6bd 100644
> --- a/grub-core/disk/luks.c
> +++ b/grub-core/disk/luks.c
> @@ -152,7 +152,8 @@ configure_ciphers (grub_disk_t disk, const char
> *check_uuid, 
>  static grub_err_t
>  luks_recover_key (grub_disk_t source,
> -		  grub_cryptodisk_t dev)
> +		  grub_cryptodisk_t dev,
> +		  grub_passwd_cb *password_get)
>  {
>    struct grub_luks_phdr header;
>    grub_size_t keysize;
> @@ -187,11 +188,12 @@ luks_recover_key (grub_disk_t source,
>    tmp = NULL;
>    if (source->partition)
>      tmp = grub_partition_get_name (source->partition);
> -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> source->name,
> -	       source->partition ? "," : "", tmp ? : "",
> -	       dev->uuid);
> +  if (password_get == grub_password_get)
> +	  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> source->name,
> +			source->partition ? "," : "", tmp ? : "",
> +			dev->uuid);
>    grub_free (tmp);
> -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> +  if (!password_get (passphrase, MAX_PASSPHRASE))
>      {
>        grub_free (split_key);
>        return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not
> supplied"); diff --git a/grub-core/disk/luks2.c
> b/grub-core/disk/luks2.c index 31d7166fc..984182aa9 100644
> --- a/grub-core/disk/luks2.c
> +++ b/grub-core/disk/luks2.c
> @@ -531,7 +531,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
>  
>  static grub_err_t
>  luks2_recover_key (grub_disk_t disk,
> -		   grub_cryptodisk_t crypt)
> +		   grub_cryptodisk_t crypt,
> +		   grub_passwd_cb *password_get)
>  {
>    grub_uint8_t candidate_key[GRUB_CRYPTODISK_MAX_KEYLEN];
>    char passphrase[MAX_PASSPHRASE], cipher[32];
> @@ -573,10 +574,11 @@ luks2_recover_key (grub_disk_t disk,
>    /* Get the passphrase from the user. */
>    if (disk->partition)
>      part = grub_partition_get_name (disk->partition);
> -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), disk->name,
> -		disk->partition ? "," : "", part ? : "",
> -		crypt->uuid);
> -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> +  if (password_get == grub_password_get)
> +    grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "),
> disk->name,
> +		  disk->partition ? "," : "", part ? : "",
> +		  crypt->uuid);
> +  if (!password_get (passphrase, MAX_PASSPHRASE))
>      {
>        ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not
> supplied"); goto err;
> diff --git a/include/grub/cryptodisk.h b/include/grub/cryptodisk.h
> index e1b21e785..45dae5483 100644
> --- a/include/grub/cryptodisk.h
> +++ b/include/grub/cryptodisk.h
> @@ -101,6 +101,9 @@ struct grub_cryptodisk
>  };
>  typedef struct grub_cryptodisk *grub_cryptodisk_t;
>  
> +/* must match prototype for grub_password_get */
> +typedef int (grub_passwd_cb)(char buf[], unsigned buf_size);
> +
>  struct grub_cryptodisk_dev
>  {
>    struct grub_cryptodisk_dev *next;
> @@ -108,7 +111,8 @@ struct grub_cryptodisk_dev
>  
>    grub_cryptodisk_t (*scan) (grub_disk_t disk, const char
> *check_uuid, int boot_only);
> -  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t
> dev);
> +  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t dev,
> +			     grub_passwd_cb *get_password);
>  };
>  typedef struct grub_cryptodisk_dev *grub_cryptodisk_dev_t;
>  

