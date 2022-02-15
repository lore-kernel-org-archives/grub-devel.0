Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nK2GU-0005jV-LH
	for mharc-grub-devel@gnu.org; Tue, 15 Feb 2022 13:09:26 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51078)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nK2GT-0005iZ-7j
 for grub-devel@gnu.org; Tue, 15 Feb 2022 13:09:25 -0500
Received: from [2607:f8b0:4864:20::f33] (port=41954
 helo=mail-qv1-xf33.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nK2GQ-0002H8-Tl
 for grub-devel@gnu.org; Tue, 15 Feb 2022 13:09:24 -0500
Received: by mail-qv1-xf33.google.com with SMTP id x3so12649753qvd.8
 for <grub-devel@gnu.org>; Tue, 15 Feb 2022 10:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=c/cOOQt8sdCop6+f/N36mhAuGWEdpa4bI3mLskjB+Wo=;
 b=oojlUsvsM1VPZCqZ/nXT9BGFryAu1h1imh+T7zsgWqkvJUtM8LKet/LrfmRRRpspQ1
 MT8BfLcBLz5/YORdEhMugpjb3MlRzY0lvWc3vVToaF2fCTx+2QlKZxwvSTJyi3y9xyry
 x0Onvr5VLvWoMi3+mN5Ivd8Rjk6kEPUfBt2lEYro611Ewc+Uyzqic7KlmHa6fHg8LNa9
 81M8bcG+sImChDFM4+lTLW37emEniWaYLyxqcbQek6thwes1kZxUrC2wQOPsXr3o+70r
 nu6SdP0mR761MyWI7V4zCJWQqPKPBAFujJQE2RrEv4EZld1npEqczJPXUJoYCccChaFc
 Z7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=c/cOOQt8sdCop6+f/N36mhAuGWEdpa4bI3mLskjB+Wo=;
 b=GgQdgb4lmieiGYRjcJ8miP65kL/wwHjIiykwh3gUtkHD4J/ADgpANMzvP23m2fMLJ9
 ZUyY20KqusQjcfRXGpezziOHhqnx4XpZ0Dby3GPas5K9TqhqkCnKiPz6tQ9N03NTjSnh
 jcr0Wo/OgIyvHwvFa1PsVk2p5mN/MoPONHxuSa+VjG7S1E2NlIFqQ/N6HFsOZ+7xngzn
 qPObIdWau/W98jk7c/GGRzdOjkOTtrLvXJI/MFnqof2Jgyme/A9q+bAi40zLOCw/sl+M
 2c0xkfK2L0Lfmg4QThrT6Sc86IZ9fzvv6VXOMaENnUYtvf/HJp3zqWYeil6ZZKPeNQsW
 jZmg==
X-Gm-Message-State: AOAM533+ZXO3KKIlqr+NiVk34wMPxX3QZ4TbZznPDO+FWVd09px9xCbG
 D/3WnXQOdsUED4nQeczGtBRhpQ==
X-Google-Smtp-Source: ABdhPJy91vyo40IYejJvJP6BB+EzlwPCYtQ/GcexsS/PtIE7nfVKA9QRig8b8oMbZjPG+pfBx/rHNA==
X-Received: by 2002:a05:6214:202e:: with SMTP id
 14mr261211qvf.33.1644948560654; 
 Tue, 15 Feb 2022 10:09:20 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id r3sm17276687qkm.56.2022.02.15.10.09.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Feb 2022 10:09:20 -0800 (PST)
Date: Tue, 15 Feb 2022 12:09:11 -0600
From: Glenn Washburn <development@efficientek.com>
To: Renaud =?UTF-8?B?TcOpdHJpY2g=?= <rmetrich@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 2/2] lsefi: fixed memory leaks
Message-ID: <20220215120911.05539169@crass-HP-ZBook-15-G2>
In-Reply-To: <194bed6a-c47a-a428-6db5-9dae31761d87@redhat.com>
References: <20220214132539.37754-1-rmetrich@redhat.com>
 <194bed6a-c47a-a428-6db5-9dae31761d87@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f33
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf33.google.com
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.904, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 15 Feb 2022 18:09:25 -0000

On Tue, 15 Feb 2022 14:07:15 +0100
Renaud M=C3=A9trich <rmetrich@redhat.com> wrote:

> Please ignore, deprecated by "efi: new 'connectefi' command" (v3).

I'm not sure what was eactly wrong with v3 (haven't looked at the
difference). However, v3 was done better in some regards. On this list
it is customary to have multi-patch series both threaded and with a
cover letter, as was done in v3.

v2 is confusing because there are apparently 3 patches, 2 of which are
duplicates (or so it seems from the subject). Of the 3 patches two are
threaded, but one is on its own thread.

For a patch series such as this, it is recommended to use git
format-patches --thread and --cover-letter options and have a brief
explanation of the series in the cover letter.  I also like to use
either --range-diff or --interdiff (as appropriate) when not the first
version of the patch series.

So if there is some problem with the actual changes in v3, I recommend
creating a v4 incorporating the above suggestions.

Glenn

>=20
> Sorry for the mess.
>=20
> Le 2/14/22 =C3=A0 14:25, Renaud M=C3=A9trich a =C3=A9crit=C2=A0:
> > Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
> > ---
> >   grub-core/commands/efi/lsefi.c | 4 ++++
> >   1 file changed, 4 insertions(+)
> >
> > diff --git a/grub-core/commands/efi/lsefi.c b/grub-core/commands/efi/ls=
efi.c
> > index 7acba3b39..f0b9201f1 100644
> > --- a/grub-core/commands/efi/lsefi.c
> > +++ b/grub-core/commands/efi/lsefi.c
> > @@ -186,8 +186,12 @@ grub_cmd_lsefi (grub_command_t cmd __attribute__ (=
(unused)),
> >   			 (unsigned) protocols[j]->data4[7]);
> >   	}
> >  =20
> > +      if (protocols)
> > +	grub_efi_free_pool (protocols);
> >       }
> >  =20
> > +  grub_free (handles);
> > +
> >     return 0;
> >   }
> >  =20

