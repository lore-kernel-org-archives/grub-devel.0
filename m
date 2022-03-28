Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nYrgB-0007MV-9A
	for mharc-grub-devel@gnu.org; Mon, 28 Mar 2022 11:53:15 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38406)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nYrg9-0007MI-6a
 for grub-devel@gnu.org; Mon, 28 Mar 2022 11:53:13 -0400
Received: from [2607:f8b0:4864:20::730] (port=36739
 helo=mail-qk1-x730.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nYrg7-000673-9J
 for grub-devel@gnu.org; Mon, 28 Mar 2022 11:53:12 -0400
Received: by mail-qk1-x730.google.com with SMTP id v13so11734008qkv.3
 for <grub-devel@gnu.org>; Mon, 28 Mar 2022 08:53:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=gZOaUmvh/rSd4oynDEnA4dzqf9mT5E8LuSBOT9syXkU=;
 b=VvgEkheLEbSu4vXvp3k4+lQ9kvzzDDGgfsgmaywAgdsUAvH/Eb/+1IIXERDY3WFRiQ
 PnVaDJ5Qk467sjXHbVgSW7L+ZQXb2C8qW6zgakdzCuknckE/6EHxf+/6XYkzJDnZWTkV
 McEhrXetlh/ul93pmxODNEXF/iH4rPpQrvSwHqw5yg7e0o9sUYtcC5kaesDTJqJ/N/mE
 GtFGSWg/02tEcsAVWHKUCEumP5iebAWfcIadpLzbc5xo7/RN4gCqloevAoyeiWX9pmpd
 vKudySX+40Byoe2f1Ach+64KAdQluTGmU/LZMsN2MIZc5tVXukogJAtYO1UCXz1LEl8Q
 ig4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=gZOaUmvh/rSd4oynDEnA4dzqf9mT5E8LuSBOT9syXkU=;
 b=U/TyIV2lDvP2WeKnDpKgrVxJmhgkMMd9yZaBtuqIo3bHg0GVfvJntsO64/R5eAljtu
 eAyGgDU0O1d2xhHdjHuLNk/7SjMJAuSsr2zPAzC+xg488rLjnbjqSNTNS4nntvJGG5Iz
 A2Ds0Fz/TYePVrRYhhHWIUx++He3Cy/q7V9m9cn0UXY5x31c1qJNzTUyrf7s5Cd27qwn
 hKlfCU+5sFPxuBQGBm4AbmbkwVxWzy9p8sJr2nRE1PWWkKJcmCxhloYWyslb2n3seOzT
 5Vz+ou+9eQ82BxGqV0MjKRfvMJq8XDCWd1iMkO9xxeydveJI6dfDi3fCkLp+V9uU8y7p
 ldNA==
X-Gm-Message-State: AOAM533s+/XA+ZcY2YrHQMR5M08SLbo1/PVqT/2THzFTMtrXZoE4T0hC
 EkWVc6Q4YWQYHCrQcLWDeUURig==
X-Google-Smtp-Source: ABdhPJz0N9Py/VnRN+8CaoTI/Xgk/J3xuorDaOKIMBA6Na1KfWxIvaquwG64W92ruGGBDH8yCGz4kQ==
X-Received: by 2002:a05:620a:370a:b0:67d:5f35:900f with SMTP id
 de10-20020a05620a370a00b0067d5f35900fmr16178179qkb.767.1648482789760; 
 Mon, 28 Mar 2022 08:53:09 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 d21-20020a05622a101500b002e07151139fsm13790398qte.17.2022.03.28.08.53.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Mar 2022 08:53:09 -0700 (PDT)
Date: Mon, 28 Mar 2022 10:53:01 -0500
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] configure: Fix default -O2 being added when CFLAGS not set
Message-ID: <20220328105301.0ff2ad64@crass-HP-ZBook-15-G2>
In-Reply-To: <jlg35j6gh7w.fsf@redhat.com>
References: <20220324223116.3222258-1-development@efficientek.com>
 <jlg35j6gh7w.fsf@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::730
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::730;
 envelope-from=development@efficientek.com; helo=mail-qk1-x730.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Mon, 28 Mar 2022 15:53:13 -0000

On Fri, 25 Mar 2022 11:54:59 -0400
Robbie Harwood <rharwood@redhat.com> wrote:

> Glenn Washburn <development@efficientek.com> writes:
> 
> > Autoconf will set a default CFLAGS of "-g -O2" if CFLAGS is not set. CFLAGS
> > was defaulted to "" early in configure to prevent this. Apparently something
> > changed in autoconf and now AC_USE_SYSTEM_EXTENSIONS, which is before the
> > default setting of CFLAGS, will pull in this check. Move the default
> > setting of CFLAGS to before this so that if will see CFLAGS as set and not
> > give it a default.
> 
> This is a result of ad9ccf660013c208077b1e983d6c824df25ed1cf
> ("configure: Fix various new autotools warnings"), which hoisted
> AC_USE_SYSTEM_EXTENSIONS to avoid a new warning (slightly too far, it
> seems).

I neglected to check the commit log, which hints at the fact that this
isn't an issue in autoconf. Thanks for pointing this out, I'll update
the commit message with this info to more accurately reflect what's
going on.

Glenn

> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> Reviewed-by: Robbie Harwood <rharwood@redhat.com>
> 
> Be well,
> --Robbie

