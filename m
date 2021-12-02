Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1msfwB-0004lS-D2
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2021 01:51:23 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35994)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1msfw9-0004el-3i
 for grub-devel@gnu.org; Thu, 02 Dec 2021 01:51:21 -0500
Received: from [2607:f8b0:4864:20::f34] (port=39487
 helo=mail-qv1-xf34.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1msfw6-0004EZ-1D
 for grub-devel@gnu.org; Thu, 02 Dec 2021 01:51:20 -0500
Received: by mail-qv1-xf34.google.com with SMTP id gu12so24093619qvb.6
 for <grub-devel@gnu.org>; Wed, 01 Dec 2021 22:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=fXfIdraZagCsVohV3qh4idjMJb+KWzYc7LvlV7eRSqA=;
 b=JLOyaDdmGLBz3g3mdG8BVK4APszNRKd/M2CUx8aqMI+BS6Eki6KEcKN+DMZM386f8L
 f0XZZVK2xTlLC27XYKAux5XkyjizgN10qMoJ2By365w9wEd/LZbs4avkIAuzTaFdacJs
 o5sw1ZUpi2xc/ZkJC/vxjtsoeV2Q/haaYWFeyM/mv81nOUU+DffCetQBZSc3LEGqEwqG
 jt1su+mK9H6ErOilxlhLRKU0FeZxABvRkYIA5aCB9Gh1J9EIvD+PG0xHE93YlywiWyIw
 T/JsxQigVwaf7TS/tUTWr9SNJjbyLUKq+9nXQkh3SOarUH1Eirmka30shyQALympGiSS
 4Slg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=fXfIdraZagCsVohV3qh4idjMJb+KWzYc7LvlV7eRSqA=;
 b=G65kGfkamXz+8aPaSzQeVlOfNSwdZkyTBE43GuxZ5W9UNpae60JvRNHl5D+TGm63Jv
 B3tbUANdHWtuJZZTOF5Eyh/+6BXBmFiyKpPzaUTP4z8jLOqH/A31SKi84I7pMweBMokA
 ET6nh5ZINbpdVcWnMqutM4apov1LEO8lb77TUbMmU5PzikDBOtDaVq+UoG54QWmsp1i6
 4IUCvqVSEYApNG9Dkig/71NeukV50telVR2D7z6s8IsuC6KinMsCOL8bVrcbVywUAzsc
 NGe9IHB4j35VTWeFN7Nfz4MB9sW6hrru4gKiR7QDIqGPGbKmRrU8ojzFe3h0ttOjoqoT
 hVGg==
X-Gm-Message-State: AOAM530aISKLC1LeWowHJwN4TlYMTxLOBHojzuxyDjfyZz7giU5GrLCd
 0BSlaJ8+TFcmb6P8u1LfsL2vWojyc2Fw5A==
X-Google-Smtp-Source: ABdhPJwqF5moOsZ+DiQoCbuitY3JQnQh7Hf/VMqWGzFeJcMiHuX7+ekNKZfl1RxJE/ybSpnIOpA+gQ==
X-Received: by 2002:a05:6214:27cd:: with SMTP id
 ge13mr11093122qvb.81.1638427876810; 
 Wed, 01 Dec 2021 22:51:16 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id j21sm1024993qkk.27.2021.12.01.22.51.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Dec 2021 22:51:16 -0800 (PST)
Date: Thu, 2 Dec 2021 00:51:09 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, James Bottomley
 <James.Bottomley@HansenPartnership.com>
Subject: Re: [PATCH v3 4/4] cryptodisk: Remove unneeded found_uuid from
 cryptomount args
Message-ID: <20211202005109.58be173f@crass-HP-ZBook-15-G2>
In-Reply-To: <20211118142544.t3z3fvsrnpca5jfb@tomti.i.net-space.pl>
References: <cover.1634081029.git.development@efficientek.com>
 <85470992977ad3ed88903e03f8c38b0ef9784106.1634081029.git.development@efficientek.com>
 <20211118142544.t3z3fvsrnpca5jfb@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::f34
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::f34;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf34.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 02 Dec 2021 06:51:21 -0000

On Thu, 18 Nov 2021 15:25:44 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Oct 12, 2021 at 06:26:29PM -0500, Glenn Washburn wrote:
> > The member found_uuid was never used by the crypto-backends, but was used to
> 
> Ha! Could you make this patch second in this patch series? Then we could
> avoid carrying over have_it/found_uuid cruft over succeeding patches.

Sure, I was avoiding do that work, but since you've requested it, I'll
take a stab at it. I'm thinking I'll make it the first patch though, so
its independent from the rest of the series.

> > determine if a crypto-backend successfully mounted a cryptodisk with a given
> > uuid. This is not needed however, because grub_device_iterate will return 1
> > iff grub_cryptodisk_scan_device returns 1. And grub_cryptodisk_scan_device
> 
> s/iff/if/

"iff" is short hand for "if and only if". I'll expand it.

> > will only return 1 if a search_uuid has been specified and a cryptodisk was
> > successfully setup by a crypto-backend. So the return value of
> > grub_cryptodisk_scan_device is almost equivalent to found_uuid, with the
> > exception of the case where a mount is requested or an already opened
> > crypto device.
> >
> > With this change grub_device_iterate will return 1 when
> 
> I like if you add "()" to function names in comments, etc.
> 
> > grub_cryptodisk_scan_device when a crypto device is successfully decrypted
> 
> I think one "when" is redundant here. Or something else is wrong.

Indeed, I'll fix this.

> > or when the source device has already been successfully opened. Prior to
> > this change, trying to mount an already successfully opened device would
> > trigger an error with the message "no such cryptodisk found", which is at
> > best misleading. The mount should silently succeed in this case, which is
> > what happens with this patch.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/disk/cryptodisk.c | 9 ++++-----
> >  include/grub/cryptodisk.h   | 1 -
> >  2 files changed, 4 insertions(+), 6 deletions(-)
> >
> > diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> > index 5b38606ed..8e5277314 100644
> > --- a/grub-core/disk/cryptodisk.c
> > +++ b/grub-core/disk/cryptodisk.c
> > @@ -1046,8 +1046,6 @@ grub_cryptodisk_scan_device_real (const char *name,
> >
> >      grub_cryptodisk_insert (dev, name, source);
> >
> > -    cargs->found_uuid = 1;
> > -
> >      goto cleanup;
> >    }
> >    goto cleanup;
> > @@ -1132,7 +1130,7 @@ grub_cryptodisk_scan_device (const char *name,
> >
> >    if (err)
> >      grub_print_error ();
> > -  return (cargs->found_uuid && cargs->search_uuid) ? 1 : 0;
> > +  return (!err && cargs->search_uuid) ? 1 : 0;
> 
> err == GRUB_ERR_NONE && cargs->search_uuid != NULL
> 
> >  }
> >
> >  static grub_err_t
> > @@ -1152,6 +1150,7 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >
> >    if (state[0].set) /* uuid */
> >      {
> > +      int found_uuid = 0;
> 
> Zero initialization seems redundant here.

It is. I'll remove the initializer.

> >        grub_cryptodisk_t dev;
> >
> >        dev = grub_cryptodisk_get_by_uuid (args[0]);
> > @@ -1164,9 +1163,9 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
> >
> >        cargs.check_boot = state[2].set;
> >        cargs.search_uuid = args[0];
> > -      grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> > +      found_uuid = grub_device_iterate (&grub_cryptodisk_scan_device, &cargs);
> >
> > -      if (!cargs.found_uuid)
> > +      if (!found_uuid)
> >  	return grub_error (GRUB_ERR_BAD_ARGUMENT, "no such cryptodisk found");
> >        return GRUB_ERR_NONE;
> >      }

Glenn

