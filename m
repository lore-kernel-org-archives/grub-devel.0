Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oYd9p-0006hE-Gg
	for mharc-grub-devel@gnu.org; Wed, 14 Sep 2022 20:55:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34310)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oYd9o-0006gx-5d
 for grub-devel@gnu.org; Wed, 14 Sep 2022 20:55:08 -0400
Received: from mail-ua1-x92d.google.com ([2607:f8b0:4864:20::92d]:45599)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oYd9l-0004Eb-Fc
 for grub-devel@gnu.org; Wed, 14 Sep 2022 20:55:07 -0400
Received: by mail-ua1-x92d.google.com with SMTP id a18so6148756uak.12
 for <grub-devel@gnu.org>; Wed, 14 Sep 2022 17:55:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date; bh=2io9+MT33/B5IbyzMaJ4+lz5EFY3ODp/JvmfmAWzUho=;
 b=E2WGaXSXkU2brp4pDuOXIheNHHhRCt4CXAgVsZ2By6UQd4f4Z/wI7lxWC0TRYPLFYU
 B6q+bNt5siG5zIyK0VVcEORJj0yuZvM8ApFEvXVUP4Z/N9G+4Y8+LZ9o1u54f2f1U6ik
 G47IO+so+bHMkPphQGqsdV0V9zo0/ZflcQB5Ob0ZWeyCak6Dm71c/AGesmaoMqU04Tnx
 4yI6oywfiO9VdpEyuUjCLerTFSRRnhnUN9riIdS9sKFpIxCvvFh1LXhnp7L/TVgiajhl
 ocAy6yjdcqItP6aKSwme74Q6E997ZJuKgh9UCpX7p+aS//SrEdaCOPXyKWPldW08CfUc
 91DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date;
 bh=2io9+MT33/B5IbyzMaJ4+lz5EFY3ODp/JvmfmAWzUho=;
 b=W8Ddm7TMOKuDK6h2uoVh3ZqNQaJkRF5JBzxgmGBFbCC8j/2nWG67uWJlDlE+OnXYc8
 N3B+lkWRz3r6Od/XDGN/nbTRDO8WxQQnDf5QBFh9C1JrWTAhnXypy9hJ2mV07jJP+KgI
 lIA7c5YUUuVT8Qn/2zR2+Ew4z78byfdJuzYXU2LAcHA4cGThRRT0qIFI+zviWDexqYWH
 l9t52XCZVoQ7JMzdmNmH9R0qgx3pr4sA0ujzLD5iHdv0dV0gJG9zLzG7o1Ziv3hlE73s
 QsRk4H6dPyiAmdwJ6LSLkOo0V3bOwW5rsMDQdLZM0QiD8+DqiNpLr2UaRLJoz5LIgkt4
 AFHw==
X-Gm-Message-State: ACgBeo2W4uKztJK7sQ+0zInkHzNCtrNzDl/b2G2CDGnBrKBk96n3zpeV
 hEj0MbMV4ajt61QkBZlcBoWZ7DZnyeV31A==
X-Google-Smtp-Source: AA6agR6enotH2N6GOAjGuTuszHh2xr+BkZc32OCp0ghjIHTGeJlIKmH3sJzDNSNC1pIVdQuMqSTojw==
X-Received: by 2002:ab0:6cb3:0:b0:3b7:5e89:863b with SMTP id
 j19-20020ab06cb3000000b003b75e89863bmr7047149uaa.42.1663203303471; 
 Wed, 14 Sep 2022 17:55:03 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 j5-20020ab06ca5000000b0039aa12228b0sm477013uaa.34.2022.09.14.17.55.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 14 Sep 2022 17:55:02 -0700 (PDT)
Date: Wed, 14 Sep 2022 19:54:57 -0500
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, "ps@pks.im" <ps@pks.im>
Subject: Re: [PATCH v6 1/1] plainmount: Support plain encryption mode
Message-ID: <20220914195457.0ccbc79f@crass-HP-ZBook-15-G2>
In-Reply-To: <vyFkdznsl3u-NINLq9Jl0QyxDEc5bnkQNGhkD0yNzXZC_lMS4vxSXAOCey8O0aJ2pZEe5Q-y9PnFi74MUPqM7UwgWCxQN4Kjf5sPQlr613Q=@fomin.one>
References: <A4xXyFnWk7olgGo4EprgiU_Vez1zS5a0qiEdkWAo6CV2U8h6SBjIW9EH7tcIbTr-He_9Iw03Mb_ePxgCSk_WpEZtl8PkcV_m3_wO90kBVuI=@fomin.one>
 <20220823011417.2598923f@crass-HP-ZBook-15-G2>
 <vyFkdznsl3u-NINLq9Jl0QyxDEc5bnkQNGhkD0yNzXZC_lMS4vxSXAOCey8O0aJ2pZEe5Q-y9PnFi74MUPqM7UwgWCxQN4Kjf5sPQlr613Q=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::92d;
 envelope-from=development@efficientek.com; helo=mail-ua1-x92d.google.com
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
X-List-Received-Date: Thu, 15 Sep 2022 00:55:08 -0000

On Wed, 14 Sep 2022 16:15:56 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> ------- Original Message -------
> On Tuesday, August 23rd, 2022 at 6:14 AM, Glenn Washburn <development@efficientek.com> wrote:
> 
> > Why does the return type changed from v5? I like it was better before,
> > and I'm thinking the signature should be more like hash() in
> > cryptsetup, that is have password and password_size arguments, to get
> > rid of the non-NULL byte assumption. Moving the password asking code
> > out of this function is fine though.
> >
> > > +{
> > > + grub_uint8_t *derived_hash, *dh;
> > > + char p;
> > > + unsigned int round, i;
> > > + unsigned int len, size;
> > > +
> > > + / Support none (plain) hash /
> > > + if (grub_strcmp (hash, "plain") == 0)
> > > + {
> > > + dev->hash = NULL;
> > > + return key_data;
> > > + }
> > > +
> > > + / Hash argument was checked at main func */
> >
> > This should password_size + (key_size / len). I forget what the 2 above
> > should be from (NULL byte and something else?), but I'm not sure its
> > needed. The hash() function in cryptsetup allows for NULL bytes in the
> > password string. I think we should also, so p doesn't need to be NULL
> > terminated.
> >
> > > + derived_hash = grub_zalloc (GRUB_CRYPTODISK_MAX_KEYLEN * 2);
> > > + if (p == NULL || derived_hash == NULL)
> > > + {
> > > + grub_free (p);
> > > + grub_free (derived_hash);
> > > + grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
> > > + return NULL;
> > > + }
> > > + dh = derived_hash;
> > > +
> > > + /*
> > > + * Hash password. Adapted from cryptsetup.
> > > + * https://gitlab.com/cryptsetup/cryptsetup/-/blob/main/lib/crypt_plain.c
> > > + /
> > > + for (round = 0, size = key_size; size; round++, dh += len, size -= len)
> > > + {
> > > + for (i = 0; i < round; i++)
> > > + p[i] = 'A';
> > > +
> > > + grub_strcpy (p + i, (char) key_data);
> >
> >
> > This assumes that there are no NULL bytes in key_data.
> >
> > > +
> > > + if (len > size)
> > > + len = size;
> > > +
> > > + grub_crypto_hash (dev->hash, dh, p, grub_strlen (p));
> >
> >
> > This also has a non-NULL byte assumption.
> >
> 
> Regarding NULL byte assumption. You mention it in the context of supplying password
> from grub terminal via interactive console or via '-p' option. How user is supposed
> to input NULL character? I couldn't find how to do it. If supplying NULL byte is not
> possible, then supporting this feature is useless. In cryptsetup 'password size' is

Yes, I don't think there is currently a way to add NULL bytes into the
password string. This could change in the future (eg. patch to allow
\xXX or \oOOO character escapes). Making this NULL byte agnostic will
future proof this code. Do you think it will take much effort to make
the change? If you are really against this, I can accept that, but in
that case there should be at a minimum a comment above the function
stating that it does not handle passwords containing NULL bytes.

> not used to support NULL byte in password, it is used for different purpose: the key
> size (-s in terms of plainmount syntax) parameter is optional, so 'password size'
> parameter keeps password size. In plainmount key size is mandatory and should match
> the actual password size, so 'password size' parameter is not needed.

No, the 'password size' is not used to determine the 'key size' when
key size is not given, nor is it to support NULL bytes in the password
string. It is to support passwords that are a different size from the
key size. What I was saying is that this allows the use of NULL bytes
in the password hashing code (I've not tried sending a password with
NULL bytes from the command line to see if there is a way for a user
to put NULL bytes in the password string).

Why should key size match password size? Why shouldn't I be able to
have a password not equal to key size? The hash function should hash
the password of any size to a string of bytes that is key size long.
And that is what the cryptsetup code does.
 
> Note that keyfile method of providing key material supports any character, including
> NULL byte, and its current implementation does not depend on strcpy() function.

Yep, this is good.

Glenn

