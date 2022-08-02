Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIwSW-0004a6-7V
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2022 14:17:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34178)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIwSU-0004Zu-4n
 for grub-devel@gnu.org; Tue, 02 Aug 2022 14:17:34 -0400
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b]:35809)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oIwSS-0000sY-68
 for grub-devel@gnu.org; Tue, 02 Aug 2022 14:17:33 -0400
Received: by mail-qk1-x72b.google.com with SMTP id e12so8654780qkl.2
 for <grub-devel@gnu.org>; Tue, 02 Aug 2022 11:17:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=oFlYm+aHPB9Xaj/oqqFA5GYPS4APkpFFIf5zriDNCUk=;
 b=bQy7uhU2CzCO//t4CpilYJsXRqdGr9l6E5NJBYyqDQoKfY3zMpKbPyKpEo2THukr42
 JkYqJNZSUWlobp6cIMZsPEvHjmhk70Dv41dWXxzcfA0UZreoggKT71xeOLTabHZdIasq
 N/fhfdN+JWw3B7HXlwmgzMY70/o/NLZqgEAdkCIT2bSQNdbnAly/x+27tvPVufNQDbZI
 usBm7sqHY0poUqxfiaquZT6EXZwy5/7ykVitvBFeNWigQbX9V5jX6uSW/KPKAgFK5Gnv
 Qjwa8rDsOkaaYih4ev97uSQSZ0P8FazWvX7glYFzXokKji1quj/wBP60vMheNLJVHvyt
 0MDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=oFlYm+aHPB9Xaj/oqqFA5GYPS4APkpFFIf5zriDNCUk=;
 b=z1A06WnrcdEUUH6F7jljZGvNMv00o0E/miGk/Kn5qDGqeRsnDrGLxfCkLNEYRc3GVY
 FNVfDDVAhXk8Bh4OL8B1TIYNwv6UN0eNUt9P2Fuo6hvqm0tXh6u7eTbpZZdzzbOEGLnX
 IjY9or8XKdrC3rwAji/s4iUQa9rqnf2fjf6MdPkEcQri7wIKRMJKRMuYk7rxfIGVcavK
 Y3DujBdj6c38GhUlVi2j+lQTRXiFQOX+uTsvee2nnlsNMzKZYzeEpv2YzY3PdO7aZnbl
 Do8NOdwo9ZEwjXmFEER8/6OynK+I4m5oSyc0PSzldQcB+bwQCP2d9X2Ss4Ssk9X/wOOb
 QVYA==
X-Gm-Message-State: AJIora/zSodBx1UNYzfAmectnPgIXu3c4960cibCSxmzGlHl4IhkVeel
 oCZfb6SiTDypFF2vcIv8+unmOw==
X-Google-Smtp-Source: AGRyM1sQP13VD9ovC/kQ0P3QkKTR1iq0FkLNmIq8MwPX3dm1M9ZfLKxD7LvfbpYNRhYkxYimtLSspQ==
X-Received: by 2002:a05:620a:8018:b0:6b6:5df:977 with SMTP id
 ee24-20020a05620a801800b006b605df0977mr16040937qkb.320.1659464250790; 
 Tue, 02 Aug 2022 11:17:30 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 j10-20020a05620a410a00b006a65c58db99sm10685760qko.64.2022.08.02.11.17.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 02 Aug 2022 11:17:30 -0700 (PDT)
Date: Tue, 2 Aug 2022 13:17:25 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 2/2] cryptodisk: Allows UUIDs to be compared in a
 dash-insensitive manner
Message-ID: <20220802131725.1d5acc06@crass-HP-ZBook-15-G2>
In-Reply-To: <20220802161744.jixqhfqulxax7pso@tomti.i.net-space.pl>
References: <cover.1658475502.git.development@efficientek.com>
 <6a659219877d8cd96e75401a6c90e2538b541f9a.1658475502.git.development@efficientek.com>
 <20220802161744.jixqhfqulxax7pso@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72b.google.com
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
X-List-Received-Date: Tue, 02 Aug 2022 18:17:34 -0000

On Tue, 2 Aug 2022 18:17:44 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Jul 22, 2022 at 02:43:14AM -0500, Glenn Washburn wrote:
> > A user can now specify UUID strings with dashes, instead of having to remove
> > dashes. This is backwards-compatability preserving and also fixes a source
> > of user confusion over the inconsistency with how UUIDs are specified
> > between file system UUIDs and cryptomount UUIDs. Since cryptsetup, the
> > reference implementation for LUKS, displays and generates UUIDs with dashes
> > there has been additional confusion when using the UUID strings from
> > cryptsetup as exact input into GRUB does not find the expected cryptodisk.
> 
> I expect the confusion comes from differences between older and newer
> cryptsetup implementations. AIUI older versions used UUIDs without
> dashes, and this is what GRUB expects today, but newer ones use UUIDs
> with dashes. Right? If it is true it took me some time to get it from
> the text above. So, I think it should be improved a bit to make it more
> clear...

This may be true, I honestly don't know nor recall that being old
behavior of cryptsetup. Do you want me to assume that it is true, and
to modify the commit message accordingly? I could hedge and add a
sentence here like: "It is possible that very old versions of
cryptsetup displayed the UUID without dashes, accounting for the LUKS
handling of UUIDs without dashes".

> 
> > A new function grub_uuidcasecmp is added that is general enough to be used
> > other places where UUIDs are being compared.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c |  4 ++--
> >  grub-core/disk/geli.c       |  2 +-
> >  grub-core/disk/luks.c       | 21 ++++-----------------
> >  grub-core/disk/luks2.c      | 15 ++++-----------
> >  include/grub/misc.h         | 27 +++++++++++++++++++++++++++
> >  5 files changed, 38 insertions(+), 31 deletions(-)
> 
> [...]
> 
> > diff --git a/include/grub/misc.h b/include/grub/misc.h
> > index 776dbf8af..39957ecf9 100644
> > --- a/include/grub/misc.h
> > +++ b/include/grub/misc.h
> > @@ -243,6 +243,33 @@ grub_strncasecmp (const char *s1, const char *s2, grub_size_t n)
> >      - (int) grub_tolower ((grub_uint8_t) *s2);
> >  }
> >
> > +/* Do a case insensitive compare of two UUID strings by ignoring all dashes */
> > +static inline int
> > +grub_uuidcasecmp (const char *uuid1, const char *uuid2, grub_size_t n)
> > +{
> > +  if (n == 0)
> > +    return 0;
> > +
> > +  while (*s1 && *s2 && --n)
> > +    {
> > +      /* Skip forward to non-dash on both UUIDs. */
> > +      while ('-' == *s1)
> > +        ++s1;
> > +
> > +      while ('-' == *s2)
> > +        ++s2;
> > +
> > +      if (grub_tolower (*s1) != grub_tolower (*s2))
> 
> I think you took this code from grub_strncasecmp(). It is missing grub_uint8_t
> casts here too. However, if you take a look at grub_strcasecmp(), a few lines
> above, you can see casts in similar place. It is really confusing. I thing the
> casts has been added to drop sign. If I am right then grub_strncasecmp() and
> grub_uuidcasecmp() both should be fixed.

Yes, this part was just copied. So I'll add the casts here and to
grub_strcasecmp(). Should I add the changes to grub_strcasecmp() in
this patch and add a note in the commit message of the change?

> 
> > +	break;
> > +
> > +      s1++;
> > +      s2++;
> > +    }
> > +
> > +  return (int) grub_tolower ((grub_uint8_t) *s1)
> > +    - (int) grub_tolower ((grub_uint8_t) *s2);
> 
> ... and these casts suggests again something is wrong above too...
> 
> Daniel

Glenn

