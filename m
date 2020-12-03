Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkjzY-00071V-1y
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2020 03:29:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40864)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkjzV-00070p-Oi
 for grub-devel@gnu.org; Thu, 03 Dec 2020 03:29:29 -0500
Received: from mail-lj1-x241.google.com ([2a00:1450:4864:20::241]:38031)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkjzT-0000Se-BI
 for grub-devel@gnu.org; Thu, 03 Dec 2020 03:29:29 -0500
Received: by mail-lj1-x241.google.com with SMTP id j10so1596875lja.5
 for <grub-devel@gnu.org>; Thu, 03 Dec 2020 00:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=LYptgYPpZIPYqFontQn85hVnkx875aGfzLLfo220k5s=;
 b=1UWMcPLiqZm8tVU7+FaVjcgDBMqer7HYbCMpMO2dM+luG4nJ26wz7K9j+m5cVsLW2x
 An0KinicgqfNnRn6R68WFxiqNPMG6dSOfijRB3qawG1ii8tV9YiK00sYht3IVJ6WhFik
 DXMafWhGLcsrsYH5WOKUFOws/axI3hq5zqj8rW3KLtkyLmRa8fJP1SbsAlrmgilNX4cr
 jYue1Hmwq7KY2+FaTLXU+VwApFRdPq9E7RpFxh3vBgHiZhDMrU0Gdw073Vru39bwEVqm
 RMOcv4z6plNpRjx+th57ECORp2ZGdxoM+NPKE+AVaY4bsBnWV5sdpq43Ms+pbLh52Ogt
 U1cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=LYptgYPpZIPYqFontQn85hVnkx875aGfzLLfo220k5s=;
 b=Yx5niWfvr8YwvvInE9wIdbkW2zDP+b4OiDZT14Wr+9zR23N5UxyxI3yjFyLFwIu3d2
 LiAVzLSpgiuZdtIOd48ZjU3bA6LZcVqE0pWU8yyICO5OvpotPmZyUw9Hf7g+qSQhOWfU
 yFhLMTXjr7kU4zTTtw5PAI3v6i4/gAnSdMQ5Bp8qVxyu5Pso4xj4AQ8Twg34+pAkKlWi
 QDkAH9nwOCCmythC4PGEW8DYknJPdqt6UqxhjxqIo4Co6kqrDu+tDRXpUlvOwoUYhNrV
 LFFJyrcc/iIJZ9md3ea52/oudG92bWXn32CVDz/1x8bVipf3jIKCuCb1TI5yjs3DleCB
 njyw==
X-Gm-Message-State: AOAM533MLrLPh57FmHOG8wmAsRWN98Ufol2J0Ratc0eYEJS0cFeJxWoS
 LNO7NWWvHxCRy8/Fk2yGCm6VIQ==
X-Google-Smtp-Source: ABdhPJwgvTswN27kNKQV+f6l9p/+EwL+jLt8i0MPgkfWw1PBAontC68sWVhoKzLk9BRoSnLYGXxfKQ==
X-Received: by 2002:a2e:7304:: with SMTP id o4mr824439ljc.336.1606984164964;
 Thu, 03 Dec 2020 00:29:24 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id f25sm256237lfc.234.2020.12.03.00.29.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2020 00:29:24 -0800 (PST)
Date: Thu, 3 Dec 2020 02:29:11 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v6 04/12] cryptodisk: Replace some literals with
 constants in grub_cryptodisk_endecrypt
Message-ID: <20201203022911.1bd139b7@crass-HP-ZBook-15-G2>
In-Reply-To: <20201202173742.jg2a2xkazzqvqzck@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1606467382.git.development@efficientek.com>
 <1a248b679bdc8244284f0bc4b6d926860f7e7865.1606467382.git.development@efficientek.com>
 <20201202173742.jg2a2xkazzqvqzck@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::241;
 envelope-from=development@efficientek.com; helo=mail-lj1-x241.google.com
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
X-List-Received-Date: Thu, 03 Dec 2020 08:29:30 -0000

On Wed, 2 Dec 2020 18:37:42 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Nov 27, 2020 at 03:03:36AM -0600, Glenn Washburn wrote:
> > This should improve readability of code by providing clues as to
> > what the value represents. The new macro GRUB_TYPE_BITS(type)
> > returns the number of bits allocated for type. Also add
> > GRUB_TYPE_U_MAX/MIN(type) macros to get the max/min values for an
> > unsigned number with size of type.
> 
> Two separate patches please...

Ok.

> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 13 +++++++------
> >  include/grub/types.h        |  5 +++++
> >  2 files changed, 12 insertions(+), 6 deletions(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c
> > b/grub-core/disk/cryptodisk.c index 473c93976..31b73c535 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -284,22 +284,23 @@ grub_cryptodisk_endecrypt (struct
> > grub_cryptodisk *dev, iv[1] = grub_cpu_to_le32 (sector >> 32);
> >  	  /* FALLTHROUGH */
> >  	case GRUB_CRYPTODISK_MODE_IV_PLAIN:
> > -	  iv[0] = grub_cpu_to_le32 (sector & 0xFFFFFFFF);
> > +	  iv[0] = grub_cpu_to_le32 (sector & GRUB_TYPE_U_MAX
> > (iv[0])); break;
> >  	case GRUB_CRYPTODISK_MODE_IV_BYTECOUNT64:
> > -	  iv[1] = grub_cpu_to_le32 (sector >> (32 -
> > dev->log_sector_size));
> > +	  iv[1] = grub_cpu_to_le32 (sector >> (GRUB_TYPE_BITS
> > (iv[1])
> > +					       -
> > dev->log_sector_size)); iv[0] = grub_cpu_to_le32 ((sector <<
> > dev->log_sector_size)
> > -				    & 0xFFFFFFFF);
> > +				    & GRUB_TYPE_U_MAX (iv[0]));
> >  	  break;
> >  	case GRUB_CRYPTODISK_MODE_IV_BENBI:
> >  	  {
> >  	    grub_uint64_t num = (sector << dev->benbi_log) + 1;
> > -	    iv[sz - 2] = grub_cpu_to_be32 (num >> 32);
> > -	    iv[sz - 1] = grub_cpu_to_be32 (num & 0xFFFFFFFF);
> > +	    iv[sz - 2] = grub_cpu_to_be32 (num >> GRUB_TYPE_BITS
> > (iv[0]));
> > +	    iv[sz - 1] = grub_cpu_to_be32 (num & GRUB_TYPE_U_MAX
> > (iv[0])); }
> >  	  break;
> >  	case GRUB_CRYPTODISK_MODE_IV_ESSIV:
> > -	  iv[0] = grub_cpu_to_le32 (sector & 0xFFFFFFFF);
> > +	  iv[0] = grub_cpu_to_le32 (sector & GRUB_TYPE_U_MAX
> > (iv[0])); err = grub_crypto_ecb_encrypt (dev->essiv_cipher, iv, iv,
> >  					 dev->cipher->cipher->blocksize);
> >  	  if (err)
> > diff --git a/include/grub/types.h b/include/grub/types.h
> > index f22055f98..29d807f71 100644
> > --- a/include/grub/types.h
> > +++ b/include/grub/types.h
> > @@ -72,6 +72,8 @@
> >  # endif
> >  #endif
> >
> > +#define GRUB_TYPE_BITS(type) (sizeof(type) * GRUB_CHAR_BIT)
> 
> This macro should go below "#ifndef __CHAR_BIT__ ...".

Ack.

> >  #ifndef __CHAR_BIT__
> >  # error __CHAR_BIT__ is not defined
> >  #elif __CHAR_BIT__ != 8
> > @@ -159,6 +161,9 @@ typedef grub_int32_t	grub_ssize_t;
> >  #endif
> >  # define GRUB_LONG_MIN (-GRUB_LONG_MAX - 1)
> >
> > +#define GRUB_TYPE_U_MAX(type) ((typeof (1ULL))((typeof
> > (type))(~0)))
> 
> (typeof (1ULL)) == (unsigned long long)?

I'll change it.

> > +#define GRUB_TYPE_U_MIN(type) 0ULL
> 
> I am not sure why you cast everything to ULL/unsigned long long.
> Should not the final cast be to (typeof (type))?

I think that to as great as an extent as possible macros should behave
like functions.  So in this case, its "return type" should not change
depending on the input arguments.  This can be confusing and the source
of errors.  Sure, you can say that the user of the macro can just do
the cast herself, but why add potentially unnecessary steps.

Also, I wanted to unsure that the result was an unsigned type,
regardless of signedness of input type. And using the largest unsigned
type seemed the best because I don't know how to take an arbitrary
integer type can only convert its signedness.

But at this point, I really don't care.  Tell me what you want it to be
and I'll make it so.

Glenn

