Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oZIYJ-0003QH-Af
	for mharc-grub-devel@gnu.org; Fri, 16 Sep 2022 17:07:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36732)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oZIYI-0003Q9-Gx
 for grub-devel@gnu.org; Fri, 16 Sep 2022 17:07:10 -0400
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e]:42600)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oZIYG-0001ZT-IX
 for grub-devel@gnu.org; Fri, 16 Sep 2022 17:07:10 -0400
Received: by mail-qv1-xf2e.google.com with SMTP id z9so6112289qvn.9
 for <grub-devel@gnu.org>; Fri, 16 Sep 2022 14:07:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date; bh=E/KMh1iWhXhcSb8eQ3U45IVkBg94gTHQd4wTpXvqFn8=;
 b=1+8ZXI8P5aMLU2CbdM5z3BZjufBBFDKPsMRvQWccDV5DnecaiZ8y3+MtrB55ovw9KF
 FGtm0NzsYW0NSLzlKt+GiW1OqO+PKkSVfwxsUEdYY1TOzX1DrMLzO2//zJ/Q09DnUEoN
 2ufDGOzIiO4BVF2n4Qc6KnEyneHLblNINpBdgzmz3U/SeqaczVJjoyVhFJ8Zqu/ZYE50
 qMTgQ6PTf1nELFPeiVTj5isHvLKozeWAtwgyF/LpunOBMeNAjxdH6UcEjlNXPefJfshD
 ugVrPsopG22UXH6mxg372MnOVFg3/dc9Q6TfV0PxWB3svBL2jQ57xchUIEpfLjjY3gBp
 eTxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date;
 bh=E/KMh1iWhXhcSb8eQ3U45IVkBg94gTHQd4wTpXvqFn8=;
 b=5KTlI8YJ5qg/+MD1masFvSbOs9/tLE3P6cvQ9/vWe+DwXhleWS2wB+yxpvys/CzQuo
 t/92jSDmV8Dmv8zWyLOPzFs0ToiZNPfE5cCLpm03mjVPeLirMvPphbNsI9gGeD1RA6N8
 B5PDMm+3TeMcPfahezUajaD0WZ6WrbILPZu3qqxUU1sK9rf+HcXBB73ncVVCVS4ttgju
 gV84cnft8TcUZBm12GTH9PKAPb/OVjDULLL7tXKPFOydZ2Lyd75OBwr8e393UwVTI5si
 dXJ+TUyVbU7NdrBAZo2bSnTi9yGgkucSkkmZXtytoEAeL6DMjl277u5TSKhNH1w6mNvf
 gzCg==
X-Gm-Message-State: ACrzQf1s8UP1PhUmc5K83UznXq4WTYQavSWIYB/R7MzvfSsj40HfFTWC
 mokqScbCLwYwdO6kuvg8qFBIHw==
X-Google-Smtp-Source: AMsMyM6mJVPFEMXt+052/htwDj4jdspmTuWkwE/G7Ei8+kZigcj2E4NiHLvRFOBrdOpHsDOKYPPqWA==
X-Received: by 2002:a05:6214:62c:b0:4aa:a427:add2 with SMTP id
 a12-20020a056214062c00b004aaa427add2mr5904455qvx.47.1663362426830; 
 Fri, 16 Sep 2022 14:07:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 b9-20020ac812c9000000b0035a6f972f84sm5741181qtj.62.2022.09.16.14.07.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 16 Sep 2022 14:07:06 -0700 (PDT)
Date: Fri, 16 Sep 2022 16:07:01 -0500
From: Glenn Washburn <development@efficientek.com>
To: Nick F <nfieraru@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Suggestion for grub beep notification
Message-ID: <20220916160701.314e3174@crass-HP-ZBook-15-G2>
In-Reply-To: <CAJC=hwfyOhjLu3m4zbVOjSrEOfxXJNeuB5RxRT_qTYpFj+wBTw@mail.gmail.com>
References: <CAJC=hwfyOhjLu3m4zbVOjSrEOfxXJNeuB5RxRT_qTYpFj+wBTw@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2e;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 16 Sep 2022 21:07:10 -0000

On Sat, 10 Sep 2022 16:41:21 +1000
Nick F <nfieraru@gmail.com> wrote:

> Hi guys,
> 
> I am using grub to book a dual OS computer. When I start/restart the
> computer, I want to be notified by a beep, so I can make the OS selection.
> I enabled the beep by uncommenting the line GRUB_INIT_TUNE in
> /etc/default/grub but the beep comes up a few seconds before the grub  menu
> is displayed. While this is not a big issue, is it possible to change some
> configuration so that the beep happens after the start menu is displayed?
> It doesn't make much sense to me to have a beep then look at the black
> screen for five seconds or more before I can make a selection.
>  I use OpenSuse Leap 15.4 in case it matters.

I've not tried this, but what might get you what you want it to use the
"play" command to create a tone. I think if you put it at the end of
the grub.cfg it'll happen after the menu is displayed.

Glenn

