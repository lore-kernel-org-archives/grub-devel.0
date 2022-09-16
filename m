Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oZIMs-0007b3-P4
	for mharc-grub-devel@gnu.org; Fri, 16 Sep 2022 16:55:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33870)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oZIMq-0007av-V0
 for grub-devel@gnu.org; Fri, 16 Sep 2022 16:55:20 -0400
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731]:43786)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oZIMo-00073e-NJ
 for grub-devel@gnu.org; Fri, 16 Sep 2022 16:55:20 -0400
Received: by mail-qk1-x731.google.com with SMTP id o7so13001584qkj.10
 for <grub-devel@gnu.org>; Fri, 16 Sep 2022 13:55:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date; bh=q0ow/THP7vmX+q7bnwMx1nH1ekwgk/CEkt83jETbroE=;
 b=k8dfghT7uesdFP/lWSaovm5dZtHFjpSedSZ47jylpH0UNUPQpFCIMp6F/lj44bHnWn
 lUa4oarzZ60hDsXli7NWwsm+P8qB1OgqsFPYh2beWz32hUrdoIBB+cN2TROJMEO5aibq
 ElPfi8sshnsMo29mSn13p+FXzKISDxilvrXGZ6/XsInh7Aw9l0G4lGsed2qU/gehidSe
 WGHVTIEWiWWlKACmWTvlKWftZwKXCGTf93EcCfWcks9z88E3sRWJVRuvrB9gAUoxzTtf
 mZDW15WhA2dVoDRtWdUFNK2CF202F91l+a/oO0NAbdPhOkEItLD/BfPob+sGUt66NVQP
 CCFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date;
 bh=q0ow/THP7vmX+q7bnwMx1nH1ekwgk/CEkt83jETbroE=;
 b=F7FsD9jNhTW/bhGsgAjkde/H1/34oSZLitC3HVKSfQcHtgToERAQyEYlyTtP4mHNIU
 +0mBEV2Wt37f3cYQZnNgVjf+ghwm+hnbnvlykGybYR/kJTSbt8RG2JPIDXTjNZdVRdZu
 bXhMqLbefymAD9joSMY4j+jcksS7cZFmbLHhIeWE9CSX9pomyiC86sIbvlAeaBRbu/zT
 p68hAq+rs5NygVjJryGPS3rOyCNSkQB1QRqKdLsg3vO/btqugjCuFqWGAvjkV74Q3iJ3
 7z9osvI/SjHQQBZYNZhuaaIbmbAIQjEoHvcTRJl7YX859Wf677HE2hGWnV3F/a6Y9QV7
 XPRQ==
X-Gm-Message-State: ACrzQf1JhHXkH4q0E10VLfiyWVPV+A2xZt5H8z9i8Km0ciQwdAXEsrvV
 n6d0iAqpqc7iIMB1fjvcg7+g21ts0GLteg==
X-Google-Smtp-Source: AMsMyM5/hABcTsSqZIuMRPUGHwpmNTSm55vVmjhGjbTHHYX7SSv3IyPRFId7vZdbyLk7sz5584SJfw==
X-Received: by 2002:a05:620a:bc6:b0:6bc:644b:8e94 with SMTP id
 s6-20020a05620a0bc600b006bc644b8e94mr5376223qki.321.1663361716957; 
 Fri, 16 Sep 2022 13:55:16 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 w16-20020a05620a0e9000b006bb83c2be40sm6620989qkm.59.2022.09.16.13.55.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 16 Sep 2022 13:55:16 -0700 (PDT)
Date: Fri, 16 Sep 2022 15:55:08 -0500
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, "ps@pks.im" <ps@pks.im>
Subject: Re: [PATCH v6 1/1] plainmount: Support plain encryption mode
Message-ID: <20220916155508.0f1aa752@crass-HP-ZBook-15-G2>
In-Reply-To: <u-ZTGOp8_8rJEjkOLSvnJtlvy_9xxVaPTxkxk8WVq1AZpvYwn1u3byTXegktcocdW81duulUbyQYX0z0NQMtbZM0L3MXss6vn0JNy3AGpsI=@fomin.one>
References: <A4xXyFnWk7olgGo4EprgiU_Vez1zS5a0qiEdkWAo6CV2U8h6SBjIW9EH7tcIbTr-He_9Iw03Mb_ePxgCSk_WpEZtl8PkcV_m3_wO90kBVuI=@fomin.one>
 <20220823011417.2598923f@crass-HP-ZBook-15-G2>
 <vyFkdznsl3u-NINLq9Jl0QyxDEc5bnkQNGhkD0yNzXZC_lMS4vxSXAOCey8O0aJ2pZEe5Q-y9PnFi74MUPqM7UwgWCxQN4Kjf5sPQlr613Q=@fomin.one>
 <20220914195457.0ccbc79f@crass-HP-ZBook-15-G2>
 <u-ZTGOp8_8rJEjkOLSvnJtlvy_9xxVaPTxkxk8WVq1AZpvYwn1u3byTXegktcocdW81duulUbyQYX0z0NQMtbZM0L3MXss6vn0JNy3AGpsI=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 16 Sep 2022 20:55:21 -0000

On Thu, 15 Sep 2022 05:28:40 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> ------- Original Message -------
> On Thursday, September 15th, 2022 at 12:54 AM, Glenn Washburn <development@efficientek.com> wrote:
> > 
> > On Wed, 14 Sep 2022 16:15:56 +0000
> > Maxim Fomin maxim@fomin.one wrote:
> > 
> > > ------- Original Message -------
> > > On Tuesday, August 23rd, 2022 at 6:14 AM, Glenn Washburn development@efficientek.com wrote:
> > > 
> > > > Why does the return type changed from v5? I like it was better before,
> > > > and I'm thinking the signature should be more like hash() in
> > > > cryptsetup, that is have password and password_size arguments, to get
> > > > rid of the non-NULL byte assumption. Moving the password asking code
> > > > out of this function is fine though.
> > > > 
> > > > > +{
> > > > > + grub_uint8_t *derived_hash, *dh;
> > > > > + char p;
> > > > > + unsigned int round, i;
> > > > > + unsigned int len, size;
> > > > > +
> > > > > + / Support none (plain) hash /
> > > > > + if (grub_strcmp (hash, "plain") == 0)
> > > > > + {
> > > > > + dev->hash = NULL;
> > > > > + return key_data;
> > > > > + }
> > > > > +
> > > > > + / Hash argument was checked at main func */
> > > > 
> > > > This should password_size + (key_size / len). I forget what the 2 above
> > > > should be from (NULL byte and something else?), but I'm not sure its
> > > > needed. The hash() function in cryptsetup allows for NULL bytes in the
> > > > password string. I think we should also, so p doesn't need to be NULL
> > > > terminated.
> > > > 
> > > > > + derived_hash = grub_zalloc (GRUB_CRYPTODISK_MAX_KEYLEN * 2);
> > > > > + if (p == NULL || derived_hash == NULL)
> > > > > + {
> > > > > + grub_free (p);
> > > > > + grub_free (derived_hash);
> > > > > + grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
> > > > > + return NULL;
> > > > > + }
> > > > > + dh = derived_hash;
> > > > > +
> > > > > + /*
> > > > > + * Hash password. Adapted from cryptsetup.
> > > > > + * https://gitlab.com/cryptsetup/cryptsetup/-/blob/main/lib/crypt_plain.c
> > > > > + /
> > > > > + for (round = 0, size = key_size; size; round++, dh += len, size -= len)
> > > > > + {
> > > > > + for (i = 0; i < round; i++)
> > > > > + p[i] = 'A';
> > > > > +
> > > > > + grub_strcpy (p + i, (char) key_data);
> > > > 
> > > > This assumes that there are no NULL bytes in key_data.
> > > > 
> > > > > +
> > > > > + if (len > size)
> > > > > + len = size;
> > > > > +
> > > > > + grub_crypto_hash (dev->hash, dh, p, grub_strlen (p));
> > > > 
> > > > This also has a non-NULL byte assumption.
> > > 
> > > Regarding NULL byte assumption. You mention it in the context of supplying password
> > > from grub terminal via interactive console or via '-p' option. How user is supposed
> > > to input NULL character? I couldn't find how to do it. If supplying NULL byte is not
> > > possible, then supporting this feature is useless. In cryptsetup 'password size' is
> > 
> > 
> > Yes, I don't think there is currently a way to add NULL bytes into the
> > password string. This could change in the future (eg. patch to allow
> > \xXX or \oOOO character escapes). Making this NULL byte agnostic will
> > future proof this code. Do you think it will take much effort to make
> > the change? If you are really against this, I can accept that, but in
> > that case there should be at a minimum a comment above the function
> > stating that it does not handle passwords containing NULL bytes.
> 
> I am not against this change, actually I already implemented it. I just wanted to clatify
> this issue - I was not sure that currently there is no way to type NULL byte. I will make
> the code NULL agnostic and write a big comment explaining current situation.

Thanks!

> > 
> > > not used to support NULL byte in password, it is used for different purpose: the key
> > > size (-s in terms of plainmount syntax) parameter is optional, so 'password size'
> > > parameter keeps password size. In plainmount key size is mandatory and should match
> > > the actual password size, so 'password size' parameter is not needed.
> > 
> > 
> > No, the 'password size' is not used to determine the 'key size' when
> > key size is not given, nor is it to support NULL bytes in the password
> > string. It is to support passwords that are a different size from the
> > key size. What I was saying is that this allows the use of NULL bytes
> > in the password hashing code (I've not tried sending a password with
> > NULL bytes from the command line to see if there is a way for a user
> > to put NULL bytes in the password string).
> > 
> > Why should key size match password size? Why shouldn't I be able to
> > have a password not equal to key size? The hash function should hash
> > the password of any size to a string of bytes that is key size long.
> > And that is what the cryptsetup code does.
> > 
> > Glenn
> 
> I was incorrect when saying that key size must match password size. Current plainmount
> implementaion truncates hashed password if key size < len(hash(password)) and zero-padds
> hash if key size > len(hash(password)). This happens if key size != len(hash()). This
> behavior matches cryptsetup. However, I believe most users choose key size length that
> matches len(hash_algorithm), so those 'corner cases' do not arise in practice.

Yes, but this isn't really what I was speaking to. Even when the hash
size is equal to the key size, the password can be longer or shorter
than the key size. I think its probably pretty common that the user
chooses a password that does not equal key size. And in this case all
bits of the password should be fed to the hash to create the key (which
is just a hash of the password bits).

Glenn

