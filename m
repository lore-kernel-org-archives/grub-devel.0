Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMIUd-0001Qg-Jd
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 20:25:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48794)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMIUb-0001QV-RQ
 for grub-devel@gnu.org; Thu, 11 Aug 2022 20:25:37 -0400
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831]:41641)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMIUZ-0003AS-Vk
 for grub-devel@gnu.org; Thu, 11 Aug 2022 20:25:37 -0400
Received: by mail-qt1-x831.google.com with SMTP id c20so4920632qtw.8
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 17:25:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:subject:cc:to:from:date:from:to:cc;
 bh=tQ19JJIh5X7Fzdxym1WQ8jrYscdw3D2ScwTMvboe3kA=;
 b=4KZA05A/Sp0NjVmYcNU6tNV8w5nIqisrgsI2OdL/dWVVHSN/zf6w+5G5b+D56nFD4b
 URYoUiNQfixaqt5Xnme314xK1MNYxuJt99k8IuOE/8w47sBRSoCBv7JKHITeRqF5ZGN+
 7XsrPbW81FV3tcFuxDSPDXC0m7kkUlNvLQNLZkUUX/R+faxhHpDyElDNeu6dN7vSWAZ8
 nGCLShqPZWKjwkPoQe6VGvW71ii80YVRtBp6fFuCKhU/q7wCLApl2esfR58nyj5LnCWi
 FZCsZDGf8zoPNlYmqXPfNHt/rAzY3xaUT2GbzAY845Ur7sN0ug7Sy3Oo1t31xUwVLR0J
 lS5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:subject:cc:to:from:date:x-gm-message-state:from:to:cc;
 bh=tQ19JJIh5X7Fzdxym1WQ8jrYscdw3D2ScwTMvboe3kA=;
 b=OhjROQ1MyoZv4asvNXSQNcmIoqXCZbvTlVy4ht8bl8gpQ8U6XNVk9RHQUPNGsULBV6
 /SqFC5DbIabxsetRIMcB1h5kK8qEqVB0aIy32P2i8BLSY32SSHV2DABSMdRVcJw9kZet
 +r70eDcUtSo3k96eyN/9NQ8OruXhg+TXn3Nlb6zabkYqqpqjyjn1C8L79cIxDShQDgrN
 8tNK+1AsGROtkV7gU5DxXt4XY4jV06Ga5hJsJuPpNlTEm31caGqs/shl57GwXtJcb9ZN
 zI8wvOw3iGCDVgzE3okm+hLMcuGBTGa/5hT/cc839ARAeJXi8X0id3QfhFIjxKxDOGXh
 VD6A==
X-Gm-Message-State: ACgBeo3U1zfGiAeidsWOdomqus42rh6UOpidZnKJZGedElZWBE38guSJ
 oSDCrc2fnsx6aeA1oeJnjMjhq9LVaXtnPJ++
X-Google-Smtp-Source: AA6agR4KPrCT6FIOukRglKXzViWtGXIq1I2X2snkihyzmmAEZKwioO6Fgt7e8N1EnaWyLElNCGPRyg==
X-Received: by 2002:a05:622a:393:b0:342:e821:674 with SMTP id
 j19-20020a05622a039300b00342e8210674mr1595565qtx.151.1660263934587; 
 Thu, 11 Aug 2022 17:25:34 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 f4-20020a05620a280400b006aedb35d8a1sm557110qkp.74.2022.08.11.17.25.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Aug 2022 17:25:34 -0700 (PDT)
Date: Thu, 11 Aug 2022 19:25:28 -0500
From: Glenn Washburn <development@efficientek.com>
To: Sean Nyekjaer <sean@geanix.com>, Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Wagenknecht
 <dwagenknecht@emlix.com>
Subject: Re: [PATCH] search: Support searching for GPT partition label with
 --part-label
Message-ID: <20220811192528.547c2e63@crass-HP-ZBook-15-G2>
In-Reply-To: <ba5a04aa-0dd6-a732-6b0c-f684a1bbc48b@geanix.com>
References: <09c73ba961ad1574f6fe061c441ab9f59389ec91.camel@emlix.com>
 <ba5a04aa-0dd6-a732-6b0c-f684a1bbc48b@geanix.com>
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=development@efficientek.com; helo=mail-qt1-x831.google.com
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
X-List-Received-Date: Fri, 12 Aug 2022 00:25:38 -0000

On Tue, 22 Feb 2022 16:16:09 +0100
Sean Nyekjaer <sean@geanix.com> wrote:

> Hi,
> 
> I have rebased this to grub-2.06.
> 
> Still seems to function, any plans to apply this?

This patch now needs to be rebased on to latest with minor updates to
reflect changes in the search code. I don't think Daniel K saw this
because he was not a direct recipient of this patch (in the TO or CC).

Daniel W, would you mind resubmitting this patch after rebasing with
necessary changes and include Daniel K? I would like to see this
functionality included in master and I don't see any objection to that.

Glenn

> 
> /Sean
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

