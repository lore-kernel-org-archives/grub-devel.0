Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nugUE-0008T6-Um
	for mharc-grub-devel@gnu.org; Fri, 27 May 2022 16:23:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37358)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nugUA-0008GH-5d
 for grub-devel@gnu.org; Fri, 27 May 2022 16:23:02 -0400
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c]:37381)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nugU7-00071E-NH
 for grub-devel@gnu.org; Fri, 27 May 2022 16:23:01 -0400
Received: by mail-vk1-xa2c.google.com with SMTP id bs5so2488601vkb.4
 for <grub-devel@gnu.org>; Fri, 27 May 2022 13:22:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Zz6vBMPjl3/2ksX7L+3CrU6dA4qDeHG0O4/rGmKzqSg=;
 b=Zy64OLi3zYwKd6lSsJWRkrpCFz/Bwtp5U3KjdQxV+R1bvStNAvDsrNIk9cSCS99P0T
 0Zr0qpCyntOnXyhvi0uAbI/tm/nEcdgMoegbuXuu3OniwW4PcWMpLF1wdOAGZkS5dyy7
 JSY1uvjClyN/01Jxh8AnSdBeogg+8E27Mc9cQ2Cmwel0PbPyqJDTeoHWDO24T8TxUs0m
 HvDgP1yXy5+/bjcLnRyBtIxR4ddzfarhJAgKVsRhqL6abclaltkG55PHS9MGnxYVhuBp
 FQP8xEFJUJg/r19hBekWE93PlFRJYL/ABHNs8+mLyNoUN8H71aJrFrYTtrxoTz8MWvtx
 9ZVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Zz6vBMPjl3/2ksX7L+3CrU6dA4qDeHG0O4/rGmKzqSg=;
 b=VVHyGCuA5YUXDscfXyIRwrn9Fe1erpGeUwA4N7sNOv1JIBzfrVAec61Vj+bKDYHp2C
 WiDeXx8+T6WBhghI1dA/N5AjBuNmSH6ubg1pXSeXHlZhxw+9Lnaz4vH67+OFJa6gqGAb
 e8POLP3k58Y+OG03bpLPL23X+KquCa1ebtHjKlSaBsAVPiFJA2CZU2uCLBkk8qxiKlzd
 HcsgSW0kwA8IspK8cnZKhsRozyMQm/z6y8PQGzCcXvGPcws62kcGs1zmNqOgR4NfXhKW
 qnKfXhx9gxc4Q8avHZVACLXMOzMWS66Zo/Sdzn600WpOdxquh8i+pnNLlZ6P1I8tCBTB
 xqAQ==
X-Gm-Message-State: AOAM532Jzl26Y1IH8HBauYrRCY82md4Y5Z5KbwLx8VUVwaXQjjgqACN/
 vk5ZGoffl9tBsjCeKaXvPWAj6uH3MUeJEw==
X-Google-Smtp-Source: ABdhPJw5m+c/GwlQlTRC5j8qNlfWTHR1lUTBFCuSgOxknRq66fZZuwB0Gbgd9rM3kE3viLfeJDBWIw==
X-Received: by 2002:a05:6122:981:b0:359:1e72:bfbb with SMTP id
 g1-20020a056122098100b003591e72bfbbmr3870243vkd.2.1653682978464; 
 Fri, 27 May 2022 13:22:58 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 f20-20020ab03014000000b00362c5d5a021sm733342ual.32.2022.05.27.13.22.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 27 May 2022 13:22:57 -0700 (PDT)
Date: Fri, 27 May 2022 15:20:26 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH v2 0/3] Cryptomount detached headers
Message-ID: <20220527152026.5e5ca9c0@crass-HP-ZBook-15-G2>
In-Reply-To: <20220527140642.5htz7rmshfflvf6e@tomti.i.net-space.pl>
References: <cover.1652736873.git.development@efficientek.com>
 <20220527140642.5htz7rmshfflvf6e@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2c;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2c.google.com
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
X-List-Received-Date: Fri, 27 May 2022 20:23:02 -0000

On Fri, 27 May 2022 16:06:42 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, May 16, 2022 at 04:49:45PM -0500, Glenn Washburn wrote:
> > Note: Description here has changed since last time, the last few sentences,
> > which describe a method for allowing backends to bypass the read hook on
> > the source disk.
> >
> > Updates since v1:
> >  * Add marge comment block describing at a high level the read hook operation
> >    and assumptions.
> >  * Add code to unset read hook on source disk when exiting
> >    grub_cryptodisk_scan_device_real(). A couple return calls were converted
> >    into gotos so that logical flows to one exit point.
> >
> > This patch series is, I believe, a better approach to supporting detached
> > headers for cryptomount and backends. This series will probably not apply
> > cleanly without the changes from the recent series entitled "[PATCH 0/4]
> > Cryptomount keyfile support". But its only because they touch code in the
> > same vicinity, not because there's any real dependency.
> 
> Does not this series require rebase on master after merging "Cryptomount
> keyfile support" patch set? If yes I will review these patches after
> rebase. I hope it will be quick turn around.

The keyfile changes haven't hit master yet, so I can't be sure. But, I
think this should apply cleanly. Randgediff shows no difference between
the patches in the branch for this series and the branch for the latest
keyfile series.

Glenn

