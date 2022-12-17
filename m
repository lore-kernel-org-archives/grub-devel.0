Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p6bMU-0001db-1W
	for mharc-grub-devel@gnu.org; Sat, 17 Dec 2022 12:52:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p6bMS-0001dR-C8
 for grub-devel@gnu.org; Sat, 17 Dec 2022 12:52:36 -0500
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p6bMQ-0006bO-L9
 for grub-devel@gnu.org; Sat, 17 Dec 2022 12:52:36 -0500
Received: by mail-qv1-xf35.google.com with SMTP id i12so3759748qvs.2
 for <grub-devel@gnu.org>; Sat, 17 Dec 2022 09:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=zh/2pguhRkV9p5yPv5MdJhDN+M1hjsws7KdNBrf5J3E=;
 b=roYrVrJEVLwZgPBFx/PWNgOz9RvWaHuzBMpMIGFc8q+Mhsxr4XbSSHJvUlGJ1kWYP8
 aZpXm5D+bJfBRel2VavT25KKa4MbraRur+khZfmPa1/mK8/u8PAliEWbAleINQl3G3yH
 6zOuBZCjO1/zJ1Z4N72/cZhCfPnsapS2OCPwXBcDjP+CWPNqzzXzYZRvvjE5twMy1De4
 HlCYLyHnCttU5HlNcL2utP34hzYpLURktTQ289s7rpNZXvyR7wmSC4ahDpRnlIEx+iam
 YVSs5SvNDqS7Xtgn/Zfwd7HjOiKqdTE3Iy+1r414fMzUEt4Fg7xAofL3+XH1WosxgVdO
 rOKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=zh/2pguhRkV9p5yPv5MdJhDN+M1hjsws7KdNBrf5J3E=;
 b=SXpwV9vKnLtSFsRmnRNqDL1KO6LkW/LgkGiqmRaXirI3xRcGH2pfNhlW+KKuLGV1Pe
 KG3BnA6Aw8uU63gCR90vHcUHmV5w4erzib8VpPl0aTz54NNmfe0N7ynWwhhw1Xab+bPD
 83yeosYH9z/qjPbOTEW0SyjIEuyDIFv0efdEqV6PclIVy+yNvup1eyEaEKJihQOf/zVE
 8/RI2bta5kiTmQ6ZHONAAT2r8KU2YGF62zIMeXRyiOjiGv/NSPZR1Ac9i5hVscVOHA62
 2ovYblB1KYVnaUfyCduTGv+XOkMoyj7DjbYtrAV9IIQfr32OzEpyEYhCHM5Cub6rT78q
 kWrA==
X-Gm-Message-State: AFqh2kq5seZAav9yyzq7RXCG+PuSr7zGGUGzyC+7kVNi+6jbrrWmKQ+6
 aAcykmishJnpsDvZ8s9uNN1zK04ijPLzI2Al5zU=
X-Google-Smtp-Source: AMrXdXsTY0bc63e2vWf+arPgL7bpct3lASiIJgd3Ro+QrpLTQSezH3shSFSjlbeNm+zvxZymHR3g+g==
X-Received: by 2002:a05:6214:3789:b0:4c7:26db:58b0 with SMTP id
 ni9-20020a056214378900b004c726db58b0mr3525350qvb.22.1671299552971; 
 Sat, 17 Dec 2022 09:52:32 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 o19-20020a05620a2a1300b006f8665f483fsm3808233qkp.85.2022.12.17.09.52.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 17 Dec 2022 09:52:32 -0800 (PST)
Date: Sat, 17 Dec 2022 11:52:23 -0600
From: Glenn Washburn <development@efficientek.com>
To: peterz@infradead.org
Cc: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: [PATCH v2 0/3] term/serial: Add PCI-serial device support
Message-ID: <20221217115223.64f5be4b@crass-HP-ZBook-15-G2>
In-Reply-To: <20220826110142.966628595@alderlake.programming.kicks-ass.net>
References: <20220826110142.966628595@alderlake.programming.kicks-ass.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f35;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf35.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 17 Dec 2022 17:52:36 -0000

On Fri, 26 Aug 2022 13:01:42 +0200
peterz@infradead.org wrote:

> Hi!
> 
> A small collection of patches that adds PCI serial support.
> 
> The first patch is by Glenn and adds GRUB_HAS_PCI -- it is included
> so that it is a complete posting.
> 
> The second patch is the actual PCI serial support, and the last patch
> a cleanup requested by Glenn.
> 
> Much thanks to Glenn for all the feedback so far.
> 

I've had to occasion to play with AMT recently, so I've tested this
patch series and can confirm that it works as advertised. I added a
reviewed by for one of the patches in this series many months ago, and
I'll now formally add it to the whole series. The first patch has
already been accepted, but I don't see why that should cause an issue
in reviewed and merging the other two. Or does it?

Tested-by: Glenn Washburn <development@efficientek.com>
Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

