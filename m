Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nyGFR-0000kZ-9S
	for mharc-grub-devel@gnu.org; Mon, 06 Jun 2022 13:10:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33266)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nyGFP-0000kP-UC
 for grub-devel@gnu.org; Mon, 06 Jun 2022 13:10:35 -0400
Received: from mail-vs1-xe2b.google.com ([2607:f8b0:4864:20::e2b]:35680)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nyGFN-0001R6-UF
 for grub-devel@gnu.org; Mon, 06 Jun 2022 13:10:35 -0400
Received: by mail-vs1-xe2b.google.com with SMTP id 67so14341681vsh.2
 for <grub-devel@gnu.org>; Mon, 06 Jun 2022 10:10:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=AkK/qmOpsIyKTjPNrrtGVTlXhTEQ1e8rKkUiskmwtjk=;
 b=AExRDI/aCvzozUfxLJvs4K+v/FLh/IqCzF+xiwX3JlSpWVTlLCRN2o0PESQcsTQ4p/
 dDFLmUd7nKZUo2Rzrzb0yQ6cRwmB1ZzGj4b+nuebzKEzAN53pII9OF+UlCOtFseWPIJ6
 hjPTGy/9yNX5D9afHKHXaAzsndJ3Zz5VhndnkvDDi8+oC2oTD8FXrv4hkVLVEJns4/Yj
 866I9B5ApTEv4AOTVyhnfr6gE3OA3tPwf419rV6rBhNRPJ/gk6nu7vbDviNF3ml0juvd
 XzWeLIDGUNq3biPrVtbRZB3wRwDZz+az3zlb/NacYR4fZjZ85nUYjYRm2mLyxilzaAM0
 bsbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=AkK/qmOpsIyKTjPNrrtGVTlXhTEQ1e8rKkUiskmwtjk=;
 b=qZ32rm1PyAYs36QzZ8G8B28Y/FDouOxeVezgJ4sh5W512+L1TwFmysKNh4qBGqaO/B
 ZqR2nk4wFxXZz4dg8piVrEI4WGt+fSsm98FJjhAyUSTWNvkM8yGlZcZZVdKsDeGQjy/r
 CriHK69Uls2QY3TUvbV4wPxRIayOhsBUiEqnZVGCtG7dtEa1zVidPsWIFVDHaOFbmEoA
 MshaCmltKmzPScFL7E8O/zUB38kU5B0ljGABr9hOPnYGRbRcXMBaEZUDngzlQkesTc6h
 t4otCSW2cc+MYlohbMPOzQddQPvNnSu2ZhaI8a9rhGVGJp5Z+h5yQEvPRigrcvh5DYu6
 3EJA==
X-Gm-Message-State: AOAM532rEAavEufHEULbuXlHh2RgPEbAcLzhX3WE7zy1OiqisE372K0T
 Bd80u1uI52OXmj27/b8aJLZPsBSuinlGkw==
X-Google-Smtp-Source: ABdhPJy8OinOCGcdqYRyprAmEIxgDKAXNpaPxbs2CzrpQiW7BjDBi5Cl1bWOeifoOPdF70Mszu09KQ==
X-Received: by 2002:a05:6102:109b:b0:349:d58b:4c10 with SMTP id
 s27-20020a056102109b00b00349d58b4c10mr10690465vsr.30.1654535432636; 
 Mon, 06 Jun 2022 10:10:32 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 e1-20020ab01681000000b003626f894dd7sm2088587uaf.5.2022.06.06.10.10.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 06 Jun 2022 10:10:32 -0700 (PDT)
Date: Mon, 6 Jun 2022 12:10:15 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 1/2] json: Add function to unescape JSON-encoded strings
Message-ID: <20220606121015.094afcc3@crass-HP-ZBook-15-G2>
In-Reply-To: <Yp2OJEo47DwwPVMU@tanuki>
References: <cover.1653926123.git.ps@pks.im>
 <3055f9f2fb2e2b418c037a4a3c1059b05f8b2701.1653926123.git.ps@pks.im>
 <20220605140044.5140c94e@crass-HP-ZBook-15-G2>
 <Yp2OJEo47DwwPVMU@tanuki>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2b;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2b.google.com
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
X-List-Received-Date: Mon, 06 Jun 2022 17:10:36 -0000

On Mon, 6 Jun 2022 07:18:28 +0200
Patrick Steinhardt <ps@pks.im> wrote:

> On Sun, Jun 05, 2022 at 02:00:44PM -0500, Glenn Washburn wrote:
> > On Mon, 30 May 2022 18:01:01 +0200
> > Patrick Steinhardt <ps@pks.im> wrote:
> > 
> > > JSON strings require certain characters to be encoded, either by using a
> > > single reverse solidus character "\" for a set of popular characters, or
> > > by using a Unicode representation of "\uXXXXX". The jsmn library doesn't
> > > handle unescaping for us, so we must implement this functionality for
> > > ourselves.
> > > 
> > > Add a new function `grub_json_unescape ()` that takes a potentially
> > > escaped JSON string as input and returns a new unescaped string.
> > > 
> > > Signed-off-by: Patrick Steinhardt <ps@pks.im>
> > > ---
> > >  grub-core/lib/json/json.c | 98 +++++++++++++++++++++++++++++++++++++++
> > >  grub-core/lib/json/json.h | 12 +++++
> > >  2 files changed, 110 insertions(+)
> > > 
> > > diff --git a/grub-core/lib/json/json.c b/grub-core/lib/json/json.c
> > > index 1c20c75ea..3e5e25f79 100644
> > > --- a/grub-core/lib/json/json.c
> > > +++ b/grub-core/lib/json/json.c
> > > @@ -262,3 +262,101 @@ grub_json_getint64 (grub_int64_t *out, const grub_json_t *parent, const char *ke
> > >  
> > >    return GRUB_ERR_NONE;
> > >  }
> > > +
> > > +grub_err_t
> > > +grub_json_unescape (char **out, size_t *outlen, const char *in, size_t inlen)
> > 
> > Why not grub_size_t instead of size_t?
> > 
> > > +{
> > > +  grub_err_t ret = GRUB_ERR_NONE;
> > > +  size_t inpos, resultpos;
> > 
> > Same here.
> > 
> > > +  char *result;
> > > +
> > > +  result = grub_calloc (1, inlen + 1);
> > 
> > Should check for grub_calloc failure.
> > 
> > I like the idea of being able to do an inplace conversion if in ==
> > *out, which would save on memory and be safe as the out string length
> > should always be less than or equal to the length of the in string.
> > I'll admit its not really necessary for the current use-case.
> [snip]
> 
> Yeah, I thought about this, and in fact my first iteration did exactly
> that. But it complicates the interface somewhat given that you now have
> to pass in the caller-allocated size, return the end result's size and
> also have to somehow handle NUL-terminating the result. So altogether it
> added complexity and felt a lot more fragile compared to just allocating
> the result array.

My thought was to have the caller pass in outlen pointing to the length
of the already allocated output array. No need for extra parameters.
Then outlen would be written to with the number of bytes written to the
output buffer. As for NULL terminating the result, no need to either,
just return an error indicating that the buffer was too small. I was
also thinking of keeping the current functionality, eg. output buffer
allocation, when *out == NULL. But yeah, this can be done some other
day when it would actually be useful.

Glenn

