Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mb7qt-00083n-4b
	for mharc-grub-devel@gnu.org; Thu, 14 Oct 2021 17:01:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37022)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mb7qn-00082A-0J
 for grub-devel@gnu.org; Thu, 14 Oct 2021 17:01:17 -0400
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31]:34467)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mb7ql-00049s-Bu
 for grub-devel@gnu.org; Thu, 14 Oct 2021 17:01:16 -0400
Received: by mail-qv1-xf31.google.com with SMTP id m13so4542121qvk.1
 for <grub-devel@gnu.org>; Thu, 14 Oct 2021 14:01:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=wsfWxGYOSDZVEuK9r7w4tth+Oft5VBwvKOkQZk5eL5U=;
 b=FllIUE1Cd1io0Aj03Yxp3tN8AmxKOmdxdcZr6JKRGDmCK4iQxURRNpIb87OUtGPYGL
 H43hlSQAWfNcLmC2apLez19dl/fTYse6Kbv2qVP6Ny5YDAxzDp6N61cP646wlWCFynwe
 kbAuj0ey+teP8rnzPsV2Yye0ShM100TDf/GuiQh2CxTeqDjQODU1LAeHfwftosZIEgaz
 wYBefRDWacKRpPBou2Iz4fpDOzrnnr35Uxt1UUl1ZP+9Mrsvy2XpUrGtgZvAjl0PuxyC
 PcZkH2bi/9E2L5VsWUMlZ2IqKjYGi+cBJg0sobUr8fpYh093MEyZbHGpO+XM1Ji+KEdq
 Jfag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=wsfWxGYOSDZVEuK9r7w4tth+Oft5VBwvKOkQZk5eL5U=;
 b=kJTg0ZA6kUdkGVDrA4BybtK/y8M+uEMNwBgTAbh7mOY3gzMmz5bhkXiZI2+5JZth0I
 BM/6FJ/lfuquAdDWtfMsv/Np/DDmG2J7BRfHOV8UY1r2Tnza1RSBK6TbR2gPWVgbpZVB
 jiyMAhg5n7YP3qCwDvbRG1mRqbbV4qWSOrSVb83Y+gtCpVin4AVtn3FIQ7RY+PZXNY5i
 E5e13q6pbn5oI0/qYBK4SmWfRTcpqJ8o8rkR9Q1dCJyznqmM9MwoTuLB3tCHik8VBVLg
 0lGVFmyfqu7L/RVzPPUqHvOtKToSYmj4VJZF0YYltZH3IyB1lPvJ+CoS6fRxkTp4cjfF
 Cwew==
X-Gm-Message-State: AOAM531d0pmyYlcBrv8GvAIFY/lftxHHNbh3EdrtCv+tKA/oy3e8l2T5
 7NziUrdPXOcKA7cUNOf6cMtqaw==
X-Google-Smtp-Source: ABdhPJzqlZyZCCChHXoU5obsMIB43GgfqJNkwGPsmOJl7A0dDX1tU3FGlP4EzMXmdee+RwpJ54Dabw==
X-Received: by 2002:a0c:80e4:: with SMTP id 91mr7653407qvb.57.1634245274414;
 Thu, 14 Oct 2021 14:01:14 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id d9sm1943915qtd.76.2021.10.14.14.01.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 14 Oct 2021 14:01:14 -0700 (PDT)
Date: Thu, 14 Oct 2021 16:01:06 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] More test fixes
Message-ID: <20211014160106.43a6e9cd@crass-HP-ZBook-15-G2>
In-Reply-To: <20211014183650.ie7r2y2qykhtj333@tomti.i.net-space.pl>
References: <20211007210732.160226-1-development@efficientek.com>
 <20211014183650.ie7r2y2qykhtj333@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf31.google.com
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
X-List-Received-Date: Thu, 14 Oct 2021 21:01:17 -0000

On Thu, 14 Oct 2021 20:36:50 +0200
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> Hey,
> 
> On Thu, Oct 07, 2021 at 04:07:30PM -0500, Glenn Washburn wrote:
> > The first patch changes the test exit status from skipped to hard error, for
> > tests which fail due to missing dependencies in the environment.
> >
> > The second is a trivial patch to parameterize all uses of parted in the
> > partmap_test.
> >
> > Glenn
> >
> > Glenn Washburn (2):
> >   tests: Test aborts due to missing requirements should be marked as
> >     error instead of skipped
> >   tests: In partmap_test, use ${parted} variable when checking for
> >     binary
> 
> I have pushed, I suppose, all your test patches except PowerPC one and
> two mentioned above. Those two does not apply on top of the other test
> patches. May I ask you to rebase them on latest master?

Yes, this is due to the changes in the patch series "Various
fixes/improvements for tests". Rebased and resent.

Glenn

