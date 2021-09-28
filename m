Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mVHLE-0003Tw-B8
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2021 13:56:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55408)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mVHLD-0003To-70
 for grub-devel@gnu.org; Tue, 28 Sep 2021 13:56:31 -0400
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830]:36660)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mVHLA-0005uz-5B
 for grub-devel@gnu.org; Tue, 28 Sep 2021 13:56:30 -0400
Received: by mail-qt1-x830.google.com with SMTP id l13so20731197qtv.3
 for <grub-devel@gnu.org>; Tue, 28 Sep 2021 10:56:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=FtwJMSuizbGdTSPt1QVa+Pd0WQMQzcu6+lQ+8ik9HA0=;
 b=m27svbKEKlzK637nTBxaIrZmrrM6WbqQ8svm326lH8//lDt0RS4UbPUtY4UxSHErHl
 waroj01ZxDDEawe2v6qHyydODMHGc0R7gM66odZt+bjJgZfzAOWZ/9rLQXx5gjKJNzed
 jl+x0AYSdjiMCrqF2h+8xZJxhSMRaS5DyIJKHk812sU+9BY64kqGw4YMRLgxdqfsJ47N
 xsnQ3FKLo5LAxi9G8GRb4oi9IgdnaF25kSbOZTkHW+e41kGtFQ704Coi6Ul8BPIh10Cw
 9Q6WVgLcJ3phaFmD9EaTKksYfia9n0pH/SL41hNhv1eos5+z4H88N63pktHbmc5bATLf
 fIdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=FtwJMSuizbGdTSPt1QVa+Pd0WQMQzcu6+lQ+8ik9HA0=;
 b=NkJasLl2FhfaicoYyQUQf+7T9gzayL1UbYO31/Zt40wQXl6oFjWQWwfx5jmvxVCMWO
 FP0zkRQT0eB+O0iYQRkizw3+K8fKAxNkFkcfeGpAcDdxn5CyDan/3GJPTzobKtuoMOrJ
 4jctqEH7HBE7AzIa9FCNzLZvuicN7JtRvIMYpYtDkJdrRwRogarSVCfwvzRJY/vcDVK4
 Ej35Z1ce8VkDAlu5KP4onTdZPRVirueHjyOQub8VF4fRJX2xtxWBs6oeDnRNa1zDA9aH
 N6NfZfL5Lupeynse4gH2MT7gG/UwRNwHs9yzageU/3ya9F3WrnvHg8KKZ7SBUeyjuyw+
 FD9Q==
X-Gm-Message-State: AOAM532URsNS+6jYrmKwlm0ajpeKRfW4G8gwguh1dpndTkYPsMqWCu7E
 i4iz2RRxPgGNXSiqCY2xWKtqicikMH3a7nMu
X-Google-Smtp-Source: ABdhPJwEivLMylonlo2Yk/6cXhZSiydc2J1a3T6H5vNqrEHlhsxuLXSU82DTh5RzRwKqxgI4kcNMKg==
X-Received: by 2002:ac8:4e8d:: with SMTP id 13mr7125867qtp.2.1632851786718;
 Tue, 28 Sep 2021 10:56:26 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id 139sm1524774qkd.130.2021.09.28.10.56.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 28 Sep 2021 10:56:26 -0700 (PDT)
Date: Tue, 28 Sep 2021 12:55:24 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Patrick Steinhardt <ps@pks.im>, grub-devel@gnu.org
Subject: Re: [PATCH] luks2: Fix decoding of digests and salts with escaped
 chars
Message-ID: <20210928125524.01ff264a@crass-HP-ZBook-15-G2>
In-Reply-To: <20210928151310.zundjcaeleek4o4t@tomti.i.net-space.pl>
References: <b3e53ade997e56fb7d611816d9d93bc0788d1e22.1628708038.git.ps@pks.im>
 <20210928151310.zundjcaeleek4o4t@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=development@efficientek.com; helo=mail-qt1-x830.google.com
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
X-List-Received-Date: Tue, 28 Sep 2021 17:56:31 -0000

On Tue, 28 Sep 2021 17:13:10 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> CC-ing Glenn...

Thanks, I missed this

> On Wed, Aug 11, 2021 at 08:55:32PM +0200, Patrick Steinhardt wrote:
> > It was reported in the #grub IRC channel that decryption of LUKS2
> 
> Which IRC network?
> 
> > partitions fails with errors about invalid digests and/or salts. In
> > all of these cases, what failed was decoding the Base64
> > representation of these, where the encoded data contained invalid
> > characters.
> >
> > As it turns out, the root cause is that json-c, which is used by
> > cryptsetup to read and write the JSON header, will escape some
> > characters by prepending a backslash when writing JSON strings. Most
> > importantly, this also includes the forward slash, which is part of
> > the
> 
> Wait, is not it jsmn lib bug? If it is should not we take updated
> version of jsmn? Or if it is not fixed there propose jsmn upstream
> patch?

I had this same thought. It looks like its not a bug in upstream, but
expected behaviour and a known and intentional limitation[1]. Based on
a cursory look, it seems that a goal of jsmn is to do no memory copying
(I suppose to be aimed at memory constrained environments). So the
parsed json strings returned are basically pointers into the original
json string passed to the parser.

There has been some work to add unescaping[2], but nothing that has
been accepted as far as I can tell.

> > Base64 alphabet and which may optionally be escaped. Because GRUB
> > doesn't know to unescape such characters, decoding this string will
> > rightfully fail.
> >
> > Fix the issue by stripping the escape character for forward slashes.
> > There is no need to do so for any other escaped character given that
> > valid Base64 does not contain anything else.
> >
> > Signed-off-by: Patrick Steinhardt <ps@pks.im>
> > Reported-by: Afdal
> 
> Reported-by should go before SOB. And it would be nice if you could
> get Afdal's email address...
> 
> > ---
> >  grub-core/disk/luks2.c | 34 ++++++++++++++++++++++++++++++----
> >  1 file changed, 30 insertions(+), 4 deletions(-)
> >
> > diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > index 371a53b83..7e596f90d 100644
> > --- a/grub-core/disk/luks2.c
> > +++ b/grub-core/disk/luks2.c
> > @@ -383,6 +383,32 @@ luks2_scan (grub_disk_t disk, const char
> > *check_uuid, int check_boot) return cryptodisk;
> >  }
> >
> > +static int luks2_base64_decode (const char *in, size_t inlen, char
> > *decoded, size_t *decodedlen)
> 
> static int
> luks2_base64_decode (...
> 
> > +{
> > +  char *unescaped = NULL;
> 
> I think you can drop this initialization.
> 
> > +  size_t i, j;
> > +  int err;
> > +
> > +  unescaped = grub_malloc (inlen);
> 
> The grub_malloc() may return NULL. Please do not ignore that...
> 
> > +  grub_memmove (unescaped, in, inlen);
> > +
> > +  /*
> > +   * JSON strings can escape some characters. Given that we expect
> > +   * Base64-encoded input here, the only character from the Base64
> > alphabet
> > +   * which may optionally be escaped is the forward slash. We thus
> > strip away
> > +   * the escape character if we see '\/' in the input.

Not technically true[3], "Any character may be escaped". This is only
true (I assume) when assuming that the current JSON lib that cryptsetup
uses is used to create the json header.

> > +   */
> > +  for (i = j = 0; i < inlen; i++) {
> > +    if (i + 1 < inlen && unescaped[i] == '\\' && unescaped[i + 1]
> > == '/')
> > +      continue;
> > +    unescaped[j++] = unescaped[i];
> > +  }

Another edge case would be to check for unicode escaped characters in
the base64 alphabet. This would allow us to parse all valid base64
encoded strings. Admittedly, it probably academic at this point because
there's probably no LUKS2 software encoding, for instance, "A" as
"\u0065". But I don't think it would be that hard to use a switch
checking for "\u" followed by 4 digits in the proper range and decoding
that.

> > +
> > +  err = base64_decode (unescaped, j, decoded, decodedlen);
> > +  grub_free (unescaped);
> > +  return err;
> > +}
> > +
> >  static grub_err_t
> >  luks2_verify_key (grub_luks2_digest_t *d, grub_uint8_t
> > *candidate_key, grub_size_t candidate_key_len)
> > @@ -394,9 +420,9 @@ luks2_verify_key (grub_luks2_digest_t *d,
> > grub_uint8_t *candidate_key, gcry_err_code_t gcry_ret;
> >
> >    /* Decode both digest and salt */
> > -  if (!base64_decode (d->digest, grub_strlen (d->digest), (char
> > *)digest, &digestlen))
> > +  if (!luks2_base64_decode (d->digest, grub_strlen (d->digest),
> > (char *)digest, &digestlen)) return grub_error
> > (GRUB_ERR_BAD_ARGUMENT, "Invalid digest");
> > -  if (!base64_decode (d->salt, grub_strlen (d->salt), (char
> > *)salt, &saltlen))
> > +  if (!luks2_base64_decode (d->salt, grub_strlen (d->salt), (char
> > *)salt, &saltlen)) return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > "Invalid digest salt");
> >
> >    /* Configure the hash used for the digest. */
> > @@ -434,8 +460,8 @@ luks2_decrypt_key (grub_uint8_t *out_key,
> >    gcry_err_code_t gcry_ret;
> >    grub_err_t ret;
> >
> > -  if (!base64_decode (k->kdf.salt, grub_strlen (k->kdf.salt),
> > -		     (char *)salt, &saltlen))
> > +  if (!luks2_base64_decode (k->kdf.salt, grub_strlen (k->kdf.salt),
> > +			    (char *)salt, &saltlen))
> >      {
> >        ret = grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid keyslot
> > salt"); goto err;
> 
> Daniel

I'm okay with the general approach of this patch after looking into
jsmn limitations.

Glenn

[1] https://github.com/zserge/jsmn/issues/189
[2] https://github.com/zserge/jsmn/issues/48
[3] https://datatracker.ietf.org/doc/html/rfc8259#section-7

