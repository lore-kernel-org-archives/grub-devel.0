Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n8Uev-0000yY-UL
	for mharc-grub-devel@gnu.org; Fri, 14 Jan 2022 17:02:57 -0500
Received: from eggs.gnu.org ([209.51.188.92]:33850)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n8Ueu-0000vj-0R
 for grub-devel@gnu.org; Fri, 14 Jan 2022 17:02:56 -0500
Received: from [2607:f8b0:4864:20::735] (port=36669
 helo=mail-qk1-x735.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n8Uer-00007l-6O
 for grub-devel@gnu.org; Fri, 14 Jan 2022 17:02:55 -0500
Received: by mail-qk1-x735.google.com with SMTP id h16so12344009qkp.3
 for <grub-devel@gnu.org>; Fri, 14 Jan 2022 14:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=gClXgWJypWWd7gq4xdBd4PqTuhOJrAEV+kuh+h/XbcY=;
 b=N5swt3xMTITED3bQ3p6vz4yMAO+lce8/FECwhwtwYrCHRaAgQE2DjXFVfQdeaDgZSx
 Qmt2/HRhU43+f5Rm2H3lAo4aqPdU2uDwhsqgsEDvJGPRCqtZPQ5iQoMw548Psgbn1POD
 +lEFtfaZ8LI7F2tP2vLaEBJO1hkySH5Wc6T1bsPgHv3tS4AHTiV4UPGdmSht4CNYUeWS
 ul/pGqHZF5uQgsVPtJXQEuzvfUtgQXwsNczeJ4cRHrxd45vAAC3toNwd+qt+hZ51s2hX
 t3yzBAk6rKGTjloptLNYAFhYTg+KkKThPdctTD0J8DqjcCcL622oij8f8ehtdMe8GvQN
 Sd0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=gClXgWJypWWd7gq4xdBd4PqTuhOJrAEV+kuh+h/XbcY=;
 b=nlrq1+1D4xBTq3JE0Dowa9/5knEfs60qyDlbH53PZFVkVPSLzEWRfjB+nI0vL84Vmc
 exTLUnLN7Nkkr773vnoGJ6mkTwTk7ELiXogeR8SJS4ikvcMH/TKeu9t5BTKsx9VpV7aD
 0ctbjNN7Ir/ZC2o1k2TBcn1zVwtTwRoBkfiuzL+29tQr68t1GGDFkDMTIkeIjCHNEGBU
 PNY3qk0aUC8GdETifj6oMSBBhou3qwDHge0qJDLtw+KWVmeWw7BxEEPdCQllBECVajwU
 Qu1cM57RiuP+QncTB7uUIilj9ir7VAazoZe0myXCXrpoAavb0N64DwKPGovO9U8YOito
 zjzA==
X-Gm-Message-State: AOAM531iXGktmegNFiFfh+XGrbTNLQfOklijaWJbRWXlbSUDyvftAtAf
 dV1yhDnP739FYngztMA5Z0Oa9g==
X-Google-Smtp-Source: ABdhPJwixemRg1qEUelT5Euf+h9dbpX6AoD0zuBK5X4MTgryNeNjeIsJls/Wl5qpaD4HrlCXqoKqRw==
X-Received: by 2002:a05:620a:4515:: with SMTP id
 t21mr7772323qkp.530.1642197771262; 
 Fri, 14 Jan 2022 14:02:51 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id t15sm4758413qta.45.2022.01.14.14.02.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Jan 2022 14:02:51 -0800 (PST)
Date: Fri, 14 Jan 2022 15:59:51 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: grub-devel@gnu.org, Daniel Axtens <dja@axtens.net>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: Powerpc grub_func_test never exits
Message-ID: <20220114155951.16569697@crass-HP-ZBook-15-G2>
In-Reply-To: <40540d53-56ea-b57a-f7c3-fdcffbebb5a1@physik.fu-berlin.de>
References: <20220107183404.6f44d9ba@crass-HP-ZBook-15-G2>
 <4b8b0ee1-d953-ce0a-b60a-848f375b5298@physik.fu-berlin.de>
 <40540d53-56ea-b57a-f7c3-fdcffbebb5a1@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::735
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::735;
 envelope-from=development@efficientek.com; helo=mail-qk1-x735.google.com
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
X-List-Received-Date: Fri, 14 Jan 2022 22:02:56 -0000

On Fri, 14 Jan 2022 09:48:56 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> Hi Glenn!

Hi Adrian, thanks for testing this for me.

> On 1/14/22 09:45, John Paul Adrian Glaubitz wrote:
> > I have burnt the ISO to a CD-R now and booted my iBook G4 with it.
> > 
> > It boots but gets stuck at "Welcome to GRUB!". I can hear CD-ROM access noises
> > from time to time but no changes on the screen so far. I'll let it running
> > for some time.
> 
> OK, so the machine just shut itself off. There was no other output besides the
> message "Welcome to GRUB!", but I assume that is as expected and the tests run
> silently, then shut the machine off.
> 
> So, it seems to work on real hardware.

I forgot the output gets sent to the serial port, so that's why you
don't see anything. That's good that it works (ie shuts itself down).
That leads me to believe there's a bug in PowerPC Open Firmware.

Glenn

