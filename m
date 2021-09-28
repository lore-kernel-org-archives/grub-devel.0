Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mVEx0-0004RG-Rd
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2021 11:23:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49352)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mVEwy-0004PN-Tb
 for grub-devel@gnu.org; Tue, 28 Sep 2021 11:23:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58424)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mVEww-0004Z6-T0
 for grub-devel@gnu.org; Tue, 28 Sep 2021 11:23:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50134 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2116394AbhI1PNN (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 28 Sep 2021 17:13:13 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 28 Sep 2021 17:13:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, development@efficientek.com
Subject: Re: [PATCH] luks2: Fix decoding of digests and salts with escaped
 chars
Message-ID: <20210928151310.zundjcaeleek4o4t@tomti.i.net-space.pl>
References: <b3e53ade997e56fb7d611816d9d93bc0788d1e22.1628708038.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b3e53ade997e56fb7d611816d9d93bc0788d1e22.1628708038.git.ps@pks.im>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 28 Sep 2021 15:23:21 -0000

CC-ing Glenn...

On Wed, Aug 11, 2021 at 08:55:32PM +0200, Patrick Steinhardt wrote:
> It was reported in the #grub IRC channel that decryption of LUKS2

Which IRC network?

> partitions fails with errors about invalid digests and/or salts. In all
> of these cases, what failed was decoding the Base64 representation of
> these, where the encoded data contained invalid characters.
>
> As it turns out, the root cause is that json-c, which is used by
> cryptsetup to read and write the JSON header, will escape some
> characters by prepending a backslash when writing JSON strings. Most
> importantly, this also includes the forward slash, which is part of the

Wait, is not it jsmn lib bug? If it is should not we take updated version
of jsmn? Or if it is not fixed there propose jsmn upstream patch?

> Base64 alphabet and which may optionally be escaped. Because GRUB
> doesn't know to unescape such characters, decoding this string will
> rightfully fail.
>
> Fix the issue by stripping the escape character for forward slashes.
> There is no need to do so for any other escaped character given that
> valid Base64 does not contain anything else.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> Reported-by: Afdal

Reported-by should go before SOB. And it would be nice if you could get
Afdal's email address...

> ---
>  grub-core/disk/luks2.c | 34 ++++++++++++++++++++++++++++++----
>  1 file changed, 30 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> index 371a53b83..7e596f90d 100644
> --- a/grub-core/disk/luks2.c
> +++ b/grub-core/disk/luks2.c
> @@ -383,6 +383,32 @@ luks2_scan (grub_disk_t disk, const char *check_uuid, int check_boot)
>    return cryptodisk;
>  }
>
> +static int luks2_base64_decode (const char *in, size_t inlen, char *decoded, size_t *decodedlen)

static int
luks2_base64_decode (...

> +{
> +  char *unescaped = NULL;

I think you can drop this initialization.

> +  size_t i, j;
> +  int err;
> +
> +  unescaped = grub_malloc (inlen);

The grub_malloc() may return NULL. Please do not ignore that...

> +  grub_memmove (unescaped, in, inlen);
> +
> +  /*
> +   * JSON strings can escape some characters. Given that we expect
> +   * Base64-encoded input here, the only character from the Base64 alphabet
> +   * which may optionally be escaped is the forward slash. We thus strip away
> +   * the escape character if we see '\/' in the input.
> +   */
> +  for (i = j = 0; i < inlen; i++) {
> +    if (i + 1 < inlen && unescaped[i] == '\\' && unescaped[i + 1] == '/')
> +      continue;
> +    unescaped[j++] = unescaped[i];
> +  }
> +
> +  err = base64_decode (unescaped, j, decoded, decodedlen);
> +  grub_free (unescaped);
> +  return err;
> +}
> +
>  static grub_err_t
>  luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t *candidate_key,
>  		  grub_size_t candidate_key_len)
> @@ -394,9 +420,9 @@ luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t *candidate_key,
>    gcry_err_code_t gcry_ret;
>
>    /* Decode both digest and salt */
> -  if (!base64_decode (d->digest, grub_strlen (d->digest), (char *)digest, &digestlen))
> +  if (!luks2_base64_decode (d->digest, grub_strlen (d->digest), (char *)digest, &digestlen))
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid digest");
> -  if (!base64_decode (d->salt, grub_strlen (d->salt), (char *)salt, &saltlen))
> +  if (!luks2_base64_decode (d->salt, grub_strlen (d->salt), (char *)salt, &saltlen))
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid digest salt");
>
>    /* Configure the hash used for the digest. */
> @@ -434,8 +460,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
>    gcry_err_code_t gcry_ret;
>    grub_err_t ret;
>
> -  if (!base64_decode (k->kdf.salt, grub_strlen (k->kdf.salt),
> -		     (char *)salt, &saltlen))
> +  if (!luks2_base64_decode (k->kdf.salt, grub_strlen (k->kdf.salt),
> +			    (char *)salt, &saltlen))
>      {
>        ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid keyslot salt");
>        goto err;

Daniel

