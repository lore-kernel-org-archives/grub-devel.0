Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nyGMG-000328-Oz
	for mharc-grub-devel@gnu.org; Mon, 06 Jun 2022 13:17:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34290)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nyGMA-00031Q-4J
 for grub-devel@gnu.org; Mon, 06 Jun 2022 13:17:34 -0400
Received: from mail-vs1-xe2a.google.com ([2607:f8b0:4864:20::e2a]:43819)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nyGM8-0002RL-4d
 for grub-devel@gnu.org; Mon, 06 Jun 2022 13:17:33 -0400
Received: by mail-vs1-xe2a.google.com with SMTP id c62so14338336vsc.10
 for <grub-devel@gnu.org>; Mon, 06 Jun 2022 10:17:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=7JBeSQtfuEKN1oyvKek+n891oIkfyCOtT+KinbJVYCw=;
 b=BfwURDTd7lRTzCkQ9PjnDDFi7xC9fetJ3tIobYomLSBkY/wzhlaapiqVT1BQK+eHZM
 OeCoz1t1/dkh/v7VHPXrroaCYj34oFjIPHQF4K6vPsx62A0GL8FL7OwnoecMgwr/F824
 Ei9xYiQMNZYTJq9xR3xxZnCsmk9JSUIlEJ1KGuSfO9GKvSXcDptPfLuCdnnGb6aojBAC
 XMcFUbdToexkLlpQgeId6E/X/js+ogeL0CdjTxrpZzYi6oBjnCkoFUSuzWissBGGFVuM
 Spkm/zHS5ZmNvUrcVvSUumMs3bL2A5Lx4VsXKa42n/hxJnRtkyN8/ntMjYuE1pJqZcBo
 7wzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=7JBeSQtfuEKN1oyvKek+n891oIkfyCOtT+KinbJVYCw=;
 b=w5oPYCFvpX3kaTkgC6yKpQh9f7pornBt0wU0YKC1xJBxTpaLpFftSSLZqKiG2ikxXb
 aGPRMuN1yX6G8vjtKfKO8w0VzKC6A4vw/EcE7HpueeZNty+JyzsQxUvlqev4eDw7e8FM
 EtDRcr78SqWeIYRW+Qshm5sYMJUS+vAVhK5YZmhAszC6dVzjs/H8yFkpfMOWxNMg7aNS
 zQPhYszRsWVwkNb3MaVLq6YBiamHu+5nbflIaoVSELPfIf61tZJ2f2TUKi0Lu02z1eqw
 s7xd0jkZL6xDW/47aMMghAtEBUhn4pWJWlS41DNcqOUSpzPedaOV5RuQghr/POl+DoAB
 0Y9Q==
X-Gm-Message-State: AOAM532d7zjlI3DR2wlSdg2DzrmXTOAISNqP6f7zoOX2Afl3x6Y772I0
 MM83PRRhz3gO1OHW0mUzfAkwekpaATUP5Q==
X-Google-Smtp-Source: ABdhPJzD0SmbR95hEjxMoBvAfFDRQQQIuiKN8oUFy7YehThqmd9W13rB3Qrxsa7TbX6aCfyXRJ8mVg==
X-Received: by 2002:a67:eb06:0:b0:34b:babf:fff9 with SMTP id
 a6-20020a67eb06000000b0034bbabffff9mr2809561vso.85.1654535851296; 
 Mon, 06 Jun 2022 10:17:31 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 q130-20020a1f5c88000000b00351bcf78967sm2622903vkb.9.2022.06.06.10.17.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 06 Jun 2022 10:17:31 -0700 (PDT)
Date: Mon, 6 Jun 2022 12:17:21 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v4 2/2] luks2: Fix decoding of digests and salts with
 escaped chars
Message-ID: <20220606121721.19d0f8cf@crass-HP-ZBook-15-G2>
In-Reply-To: <84370adbaf018be5f3a0b34acef783f78e3500bb.1654493022.git.ps@pks.im>
References: <cover.1654493022.git.ps@pks.im>
 <84370adbaf018be5f3a0b34acef783f78e3500bb.1654493022.git.ps@pks.im>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2a;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2a.google.com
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
X-List-Received-Date: Mon, 06 Jun 2022 17:17:38 -0000

On Mon, 6 Jun 2022 07:29:00 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> It was reported in the #grub IRC channel on Libera that decryption of
> LUKS2 partitions fails with errors about invalid digests and/or salts.
> In all of these cases, what failed was decoding the Base64
> representation of these, where the encoded data contained invalid
> characters.
> 
> As it turns out, the root cause is that json-c, which is used by
> cryptsetup to read and write the JSON header, will escape some
> characters by prepending a backslash when writing JSON strings by
> default. Most importantly, json-c also escapes the forward slash, which
> is part of the Base64 alphabet. Because GRUB doesn't know to unescape
> such characters, decoding this string will rightfully fail.
> 
> Interestingly, this issue has until now only been reported by users of
> Ubuntu 18.04. And a bit of digging in fact reveals that cryptsetup has
> changed the logic in a054206d (Suppress useless slash escaping in json
> lib, 2018-04-20), which has been released with cryptsetup v2.0.3. Ubuntu
> 18.04 is still shipping with cryptsetup v2.0.2 though, which explains
> why this is not a more frequent issue.
> 
> Fix the issue by using our new `grub_json_unescape ()` helper function
> that handles unescaping for us.
> 
> Reported-by: Afdal
> Signed-off-by: Patrick Steinhardt <ps@pks.im>

Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

> ---
>  grub-core/disk/luks2.c | 28 ++++++++++++++++++++++++----
>  1 file changed, 24 insertions(+), 4 deletions(-)
> 
> diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> index bf741d70f..728f93a8c 100644
> --- a/grub-core/disk/luks2.c
> +++ b/grub-core/disk/luks2.c
> @@ -384,6 +384,24 @@ luks2_scan (grub_disk_t disk, grub_cryptomount_args_t cargs)
>    return cryptodisk;
>  }
>  
> +static grub_err_t
> +luks2_base64_decode (const char *in, grub_size_t inlen, grub_uint8_t *decoded, idx_t *decodedlen)
> +{
> +  grub_size_t unescaped_len = 0;
> +  char *unescaped = NULL;
> +  bool successful;
> +
> +  if (grub_json_unescape (&unescaped, &unescaped_len, in, inlen) != GRUB_ERR_NONE)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not unescape Base64 string");
> +
> +  successful = base64_decode (unescaped, (size_t)unescaped_len, (char *)decoded, decodedlen);
> +  grub_free (unescaped);
> +  if (!successful)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not decode Base64 string");
> +
> +  return GRUB_ERR_NONE;
> +}
> +
>  static grub_err_t
>  luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t *candidate_key,
>  		  grub_size_t candidate_key_len)
> @@ -395,9 +413,11 @@ luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t *candidate_key,
>    gcry_err_code_t gcry_ret;
>  
>    /* Decode both digest and salt */
> -  if (!base64_decode (d->digest, grub_strlen (d->digest), (char *)digest, &digestlen))
> +  if (luks2_base64_decode (d->digest, grub_strlen (d->digest),
> +			   digest, &digestlen) != GRUB_ERR_NONE)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid digest");
> -  if (!base64_decode (d->salt, grub_strlen (d->salt), (char *)salt, &saltlen))
> +  if (luks2_base64_decode (d->salt, grub_strlen (d->salt),
> +			   salt, &saltlen) != GRUB_ERR_NONE)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid digest salt");
>  
>    /* Configure the hash used for the digest. */
> @@ -435,8 +455,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
>    gcry_err_code_t gcry_ret;
>    grub_err_t ret;
>  
> -  if (!base64_decode (k->kdf.salt, grub_strlen (k->kdf.salt),
> -		     (char *)salt, &saltlen))
> +  if (luks2_base64_decode (k->kdf.salt, grub_strlen (k->kdf.salt),
> +			   salt, &saltlen) != GRUB_ERR_NONE)
>      {
>        ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid keyslot salt");
>        goto err;

