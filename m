Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kpafO-00024j-UF
	for mharc-grub-devel@gnu.org; Wed, 16 Dec 2020 12:32:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:49686)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kpafM-0001zb-T9
 for grub-devel@gnu.org; Wed, 16 Dec 2020 12:32:44 -0500
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d]:37863)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kpafK-0001Y5-Hq
 for grub-devel@gnu.org; Wed, 16 Dec 2020 12:32:44 -0500
Received: by mail-qk1-x72d.google.com with SMTP id h4so18480577qkk.4
 for <grub-devel@gnu.org>; Wed, 16 Dec 2020 09:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=lfvxybVycJ0y03feT0fPQQO0z+yNH+k8T0jb3kfmPao=;
 b=J40ZDVjBbI8XaIxcd+KwedIePllHlqY99qrgd8cEaeKcoC4Cd3MvbH5+FZfVqURbL/
 b+mN9MA5KVbKZpKYlFltcPdfklM+ixJWIjAAR2MnVZ+7jrI/o2EWgm4OprI43iM/bnH1
 pgIVeLpKfOZnLDpYLThejTmDTJGL5lpuZGtwTD0UBgbioQ9aM+GnpvsNKJogWuS5GnMz
 U1w2odK8+Qx0Hcbd5yRpH3Pui2NwWS2p3tArqA0t00G3/pLRYL5LmO1Mnv1im3eU82Gr
 I3fnpvyq8QUdNIL8Yo3jWKQ/f7oCwJruMlUvbI/v9Kdrxm3W3AgOoyvwhc47FLBfnoOZ
 IIEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=lfvxybVycJ0y03feT0fPQQO0z+yNH+k8T0jb3kfmPao=;
 b=PxL5xbQ6ImLVm/y8wX6crJGbAN6zV+tT7c8teztMkOxSyChyLRojXGEncy4JEj5B+L
 N2f9ILzM9ZtW3sq5s5BshQcD5kkneK/icoX4RS3eMphs/ozILGqTpjglTTxG9wEFADKn
 qgq0bHVK9CyBITCtuLSdOewdOLAjz9ymt6fpMC+pYSCUQSpM6HD4z5j7XkW10UzAlnMK
 66TL+J5ZbBH9067hNQBOC5yQTQ+aEuE/sdK2yFcGCPk/kKtH+3zzP6Jig3sqmvBTWyv4
 8BiKyHhW8wYNIHsbOIgJJ/Ss6u5taVY+CYgJThUmlx0ylCKybIL8LFdzlOn48UU+SKZp
 V3uQ==
X-Gm-Message-State: AOAM531bhGZx+XK7OnhOFtviEUlVIQ1/yTWB+/RrDJtqFp2HzBcFWmzt
 wou6i83ZibVasWHieRSYh88UeRhrjGTZdw==
X-Google-Smtp-Source: ABdhPJybnj9BckXNDgcIfeYn6MbL0V9QyADeT9mV6E6+MbkZQbA/k4AdOy44B7sL2mmnufqLN+OVpQ==
X-Received: by 2002:a37:a1d6:: with SMTP id
 k205mr40947971qke.384.1608139961278; 
 Wed, 16 Dec 2020 09:32:41 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id 5sm1330879qtp.55.2020.12.16.09.32.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2020 09:32:40 -0800 (PST)
Date: Wed, 16 Dec 2020 11:32:27 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v9 3/6] luks2: Better error handling when setting up the
 cryptodisk
Message-ID: <20201216113227.4e8f5b91@crass-HP-ZBook-15-G2>
In-Reply-To: <20201216123816.zt4qybjplmqsyglq@tomti.i.net-space.pl>
References: <cover.1608074336.git.development@efficientek.com>
 <ceaf95eb1d5f4d841cd6c1576fbc80ebd25f2712.1608074337.git.development@efficientek.com>
 <20201216123816.zt4qybjplmqsyglq@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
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
X-List-Received-Date: Wed, 16 Dec 2020 17:32:45 -0000

On Wed, 16 Dec 2020 13:38:16 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Tue, Dec 15, 2020 at 05:31:08PM -0600, Glenn Washburn wrote:
> > Do some sanity checking on data coming from the luks header. If
> > segment.size is "dynamic", verify that the offset is not past the
> > end of disk. Otherwise, check for errors from grub_strtoull when
> > converting segment size from string. If a GRUB_ERR_BAD_NUMBER error
> > was returned, then the string was not a valid parsable number, so
> > skip the key. If GRUB_ERR_OUT_OF_RANGE was returned, then there was
> > an overflow in converting to a 64-bit unsigned integer. So this
> > could be a very large disk (perhaps large raid array). In this
> > case, we want to continue to try to use this key, but only allow
> > access up to the end of the source disk.
> 
> Last sentence looks wrong taking into account code below. I can fix it
> before committing...
> 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> Daniel

Ugh, yeah, didn't review the commit message. Please change as you see
fit. Thanks.

Glenn

