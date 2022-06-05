Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nxvZD-0002h2-5G
	for mharc-grub-devel@gnu.org; Sun, 05 Jun 2022 15:05:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37572)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nxvZ9-0002gt-RI
 for grub-devel@gnu.org; Sun, 05 Jun 2022 15:05:36 -0400
Received: from mail-vs1-xe33.google.com ([2607:f8b0:4864:20::e33]:33647)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nxvZ7-0006Kq-K0
 for grub-devel@gnu.org; Sun, 05 Jun 2022 15:05:35 -0400
Received: by mail-vs1-xe33.google.com with SMTP id x187so12038998vsb.0
 for <grub-devel@gnu.org>; Sun, 05 Jun 2022 12:05:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=g0UThmMbwUJOyQtHkenUP2CXtKCf53s8tzgJblz5pvY=;
 b=apdZ+d0kI3L55+bAguzm54+I+4RBs/4rRHb0n+Y4Rap2AgvVAE5yP3/sV6xQnEmQ2i
 djH9Fk2ah4BNb7b2j0WSpQIeE6oNw5GXx4iNq0XdDEUxnIq/z9WXNgAr8x+vrFchnHT0
 l0BUVvs9zXcQZo2X1nIrxNxsVECBRshkSX49wdqGwAN1FZazuxkfz5zA2yvVv2IEC+a9
 PQdZEQmv+yrIBNztTJQrOvdD/sJq4/NYgG5p7gZVEkcSBL6uKJ/OZ832K03yPy1W1O92
 NychC++UQMpFvtXIXC9oXUEAoST+bCn8+6xstM+QmjIdRJGVzyR7Sq+pc9Z8wAKiTupP
 u3iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=g0UThmMbwUJOyQtHkenUP2CXtKCf53s8tzgJblz5pvY=;
 b=BU+hJhIoHaL28lNvhKFkEzWtn9pqL8Gz+zfSttZsgWHFIMJSA24a959vz4F7DvRlFJ
 rDKC+eNCZGq+Y0HM4WEkmSdFT+8NfEI6rXo5/4oc6ZjmiyNWO21hNcNiMDcWu5lsw+Yl
 05PHunZw13VrJdCp4rmYqMqtNzfXUj39S3o6tkhaIgt5Xfp79lnxtetNOQFz7RSfztb7
 7mIbJjilFP7faCntYa9VCH+GucbzCZaptcyKxvIWq/pv46zadr1u4bQg2mJxbzn4bxYQ
 xmnBZz7zk1nys/1EGIV5VuP2AjiVNfD020IsqvVjandSErzlGHju08+eLfKiNCsJSD//
 UaoQ==
X-Gm-Message-State: AOAM532Sc2rPGOpq8GvMjvLzyNJUgVePvXX5T5yu+rfirhsPxwJUGRWR
 3jTC4LD0J2gqa1TBwKZb/gEqgg==
X-Google-Smtp-Source: ABdhPJwZfq6T5VI39lfdsQrEXbnXWRoJdMibE4jvnRxtQNiYltfRba5P193AQMVthFv2Y0msocWqcw==
X-Received: by 2002:a67:2246:0:b0:34a:46d:4f48 with SMTP id
 i67-20020a672246000000b0034a046d4f48mr8061982vsi.4.1654455926026; 
 Sun, 05 Jun 2022 12:05:26 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 n18-20020a67ee92000000b00349784de39dsm1369040vsp.3.2022.06.05.12.05.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jun 2022 12:05:25 -0700 (PDT)
Date: Sun, 5 Jun 2022 14:04:02 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 2/2] luks2: Fix decoding of digests and salts with
 escaped chars
Message-ID: <20220605135912.7367be4b@crass-HP-ZBook-15-G2>
In-Reply-To: <69424b2d168490f425e1931b81a73c6149110372.1653926123.git.ps@pks.im>
References: <cover.1653926123.git.ps@pks.im>
 <69424b2d168490f425e1931b81a73c6149110372.1653926123.git.ps@pks.im>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e33;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe33.google.com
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
X-List-Received-Date: Sun, 05 Jun 2022 19:05:36 -0000

On Mon, 30 May 2022 18:01:05 +0200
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
> ---
>  grub-core/disk/luks2.c | 28 ++++++++++++++++++++++++----
>  1 file changed, 24 insertions(+), 4 deletions(-)
> 
> diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> index bf741d70f..623607794 100644
> --- a/grub-core/disk/luks2.c
> +++ b/grub-core/disk/luks2.c
> @@ -384,6 +384,24 @@ luks2_scan (grub_disk_t disk, grub_cryptomount_args_t cargs)
>    return cryptodisk;
>  }
>  
> +static grub_err_t
> +luks2_base64_decode (const char *in, size_t inlen, grub_uint8_t *decoded, idx_t *decodedlen)

We should use grub_size_t instead of size_t here and below.

> +{
> +  size_t unescaped_len;
> +  char *unescaped;

I like initializing this to NULL so that its explicit to
grub_json_unescape() that it doesn't point to a valid buffer. But not
as important if grub_json_unescape() never tries to read from it.

> +  bool successful;
> +
> +  if (grub_json_unescape (&unescaped, &unescaped_len, in, inlen) != GRUB_ERR_NONE)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Could not unescape Base64 string");
> +
> +  successful = base64_decode (unescaped, unescaped_len, (char *)decoded, decodedlen);

Here we call outside of GRUB land and so unescaped_len will get coerced
to size_t. Would this cause any problems? (I suspect not, but we should
do an explicit cast)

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

grub_strlen() returns a grub_size_t, which is getting coerced to size_t
here. I would prefer to have the luks2_base64_decode() signature
changed.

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

Glenn

