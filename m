Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nXqK5-0004jw-CP
	for mharc-grub-devel@gnu.org; Fri, 25 Mar 2022 16:14:13 -0400
Received: from eggs.gnu.org ([209.51.188.92]:46668)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nXqK4-0004jn-Dc
 for grub-devel@gnu.org; Fri, 25 Mar 2022 16:14:12 -0400
Received: from [2a00:1450:4864:20::129] (port=41703
 helo=mail-lf1-x129.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nXqK2-00039G-Mm
 for grub-devel@gnu.org; Fri, 25 Mar 2022 16:14:12 -0400
Received: by mail-lf1-x129.google.com with SMTP id p15so15164299lfk.8
 for <grub-devel@gnu.org>; Fri, 25 Mar 2022 13:14:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=UKUFTK60uvKMAPhSS8NGnz1AcXNkocX3VlvxyiWznoo=;
 b=jBW98xNz+hpYFfClLRGp0i3fwsYKfJRfgpJ3abZxChxq5mccGbgQmpiCVTyL3SJO8V
 GNNx4x8yIaR3Swf+XPvXPzT2oVqHE6U72qrIRL92Ruccp1PnEt2EXV6nbFYJUVDjooSM
 Ryo4UgvlJbXhoysmHc6VAmik9Q5WNbXiGr753frRC20Wb0lKKTnerVTpnpmdIvqen+bK
 n+yuudV2WM0OzQa2iEYFS3IsF4JJNh56YXD7sOoSLNZOcs1V2HA4bdXDSNRMdOHybY3p
 4O/1DRfpeN7Z/8iw4uKDpLNXI3e4jRoq2Qe51c+W6srloneak9KlLvwkZS7WjaGDfB+t
 hVjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=UKUFTK60uvKMAPhSS8NGnz1AcXNkocX3VlvxyiWznoo=;
 b=1lTsFiy8XDcjiKzYLyMHRnNqjBL1DLszcEoP1ftcf9W5vn0lEO8A2bY8L2xUHExeP6
 GJqstlc1GDoQbeBw/0Vnc+9mNG1eeYxwvhyRFtzypfAFX2HuzaoG4zIXGPevLOrrsUiX
 VlyRSAXxBlwaw9e/WB7VcLsDqfFswc49qxwVCZ7Owopk7DZCxUCXrF3FGPuF//6EOGmi
 HVFDo7+gWXWB3RKwj2AutD9/nCRPaxjlfNYRqVvdBy/LwP8OWspzHI8w0+X/qMGhjIP2
 wj5WHXmEoNdE2IT+Q0OgIH3rM6jbkXLNBKNB4C5Pfc/eosCR/jOz2CFnVkeGn29JxyBL
 FIvg==
X-Gm-Message-State: AOAM5303fnO2AUnQAi7Bvi+SlRwArgGP5IMcN8ZD0tMzeh73djgYZItU
 tZ7pg/zNImDYHFSOFnv56cWUZ9o/Q9QS/mG1aMCqXw==
X-Google-Smtp-Source: ABdhPJwI8sa8fhxXbnKRolcChG91aD5b+hqQu421RpsI0hJnpZbPD30Y+zVY0GsL7dzQ9kBQwLXiRmlgbpnH0kcoeSs=
X-Received: by 2002:a05:6512:1594:b0:44a:2d71:f14d with SMTP id
 bp20-20020a056512159400b0044a2d71f14dmr9287559lfb.446.1648239248403; Fri, 25
 Mar 2022 13:14:08 -0700 (PDT)
MIME-Version: 1.0
References: <CAJCQCtQFFYgrNy2yO8b3qm0F0cvKsUjojhz00GwmYeCABmEkfw@mail.gmail.com>
In-Reply-To: <CAJCQCtQFFYgrNy2yO8b3qm0F0cvKsUjojhz00GwmYeCABmEkfw@mail.gmail.com>
From: Chris Murphy <lists@colorremedies.com>
Date: Fri, 25 Mar 2022 14:13:52 -0600
Message-ID: <CAJCQCtTRRxu+WWv_6KXXDhO-tzW27Tc+09fi0ocPEaG-wRd+wg@mail.gmail.com>
Subject: Re: How to boot Windows when Bitlocker enabled with key sealed in TPM
To: Chris Murphy <lists@colorremedies.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::129
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=chris@colorremedies.com; helo=mail-lf1-x129.google.com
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
X-List-Received-Date: Fri, 25 Mar 2022 20:14:12 -0000

For all practical purposes, this is functionally the end to dual boot
in GRUB, if there is no work around, e.g. bootnext. Is that the
direction GRUB maintainers want to go in?

--
Chris Murphy

