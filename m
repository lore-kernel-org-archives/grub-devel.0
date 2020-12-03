Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkr0c-0002Mv-Vs
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2020 10:59:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:32828)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkr0Y-0002Lx-QA
 for grub-devel@gnu.org; Thu, 03 Dec 2020 10:59:02 -0500
Received: from mail-lj1-x242.google.com ([2a00:1450:4864:20::242]:38619)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkr0W-0004wZ-CY
 for grub-devel@gnu.org; Thu, 03 Dec 2020 10:59:02 -0500
Received: by mail-lj1-x242.google.com with SMTP id j10so3075238lja.5
 for <grub-devel@gnu.org>; Thu, 03 Dec 2020 07:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=PUfwvaQVwBoWpEmPmkL0z2msix0dossz1dg8BxwLV9k=;
 b=jTFydDHsoZZD2wdYIwvnNGbxzpgDHZIjJkm0jcOut6f01WIRUcpPlc96dNQFeo/jIk
 s6g+yuK+WieSkC97+LVQvPqwwCzEm+q1MoPfd52HvezVQ10QUI0q2crRdkGVx8JUBUod
 NCcCFyHLgDezo669F/XA1WzvD5zSuNicl0BSbRCk4cxYKLrDgVRSlnvFg2sUqEWlu/Qz
 MUf4SLYM/RhQi9jTnLVGPZUW7LtzGu0hf9jIMhnc26MPTJUwdijMQehbK7WG6iFFg6IA
 T1P7F3aVmuWyDdNhlZRBVeMzsX6AUe4gqC+MlqiM0EysmqkVS3oFIxd79coP2U/aWf1Y
 U/Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=PUfwvaQVwBoWpEmPmkL0z2msix0dossz1dg8BxwLV9k=;
 b=NFYtP3ebI+RwvKAm95vxP85I2oObvSDFaJRLY+owO+hV/ZPzwG9CsBL9g+8UPNot/l
 60OGoiStFJRdokyjYBKNZTx9QPfNdI7f8RvD6EjdHuWR1ocdOgV6hXXFliSOGKntoTdD
 jSS1jFwZM9iFSp9E2mOwhpe1vetaiIQ2rtv7XHeSaYFk/qRoleiHPGxblVI1gtCs2z9z
 vE0QPyh6Ox6Tx/SRjc8NnA6qlpWfxg5TmmUJApxMp5vx95iA3Bjz5+HaJmRpXs9tmWqV
 PlAd2mA1E+QzKdCFwfdhmC9d/9jZcrrTZ02BGYpXn/mveT179HwY5/o++mUlEeyh42Xc
 GmqQ==
X-Gm-Message-State: AOAM530Qbe8/d47S4BlBgRl3tHaN+2+S0zF7N9rNcIDC205E2N0sHw4C
 thfR9gl4fY5edvNyAFf5euoa4Q==
X-Google-Smtp-Source: ABdhPJyDwRxtKqMAhI5dCtyAnHyYvvyqOBeaheFoVm+M+jAWAYgvrhrg321DyRDbi5DW4nI6pFTJOQ==
X-Received: by 2002:a2e:9615:: with SMTP id v21mr1441221ljh.211.1607011137283; 
 Thu, 03 Dec 2020 07:58:57 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id f27sm644959lfq.188.2020.12.03.07.58.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2020 07:58:57 -0800 (PST)
Date: Thu, 3 Dec 2020 09:58:40 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v6 10/12] mips: Enable __clzdi2()
Message-ID: <20201203095840.36b18e17@crass-HP-ZBook-15-G2>
In-Reply-To: <20201203140014.2grzydt2ml22fk45@tomti.i.net-space.pl>
References: <cover.1604723348.git.development@efficientek.com>
 <cover.1606467382.git.development@efficientek.com>
 <d71d26701edbceb522c53042a34cccbdabec5113.1606467382.git.development@efficientek.com>
 <20201203140014.2grzydt2ml22fk45@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::242;
 envelope-from=development@efficientek.com; helo=mail-lj1-x242.google.com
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
X-List-Received-Date: Thu, 03 Dec 2020 15:59:03 -0000

On Thu, 3 Dec 2020 15:00:14 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Nov 27, 2020 at 03:03:42AM -0600, Glenn Washburn wrote:
> > This patch is similiar to commit 9dab2f51e (sparc: Enable
> > __clzsi2() and __clzdi2()) but for MIPS target and __clzdi2 only,
> > __clzsi2 was already enabled.
> >
> > Signed-off-by: Daniel Kiper <dkiper@net-space.pl>
> 
> This should be replaced with:
> 
>   Suggested-by: Daniel Kiper <daniel.kiper@oracle.com>
>   Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> In general if somebody suggests you something and you use they idea
> then you should use Suggested-by instead of SOB.
> 
> Anyway, I can fix it before committing the patch if you are OK with me
> adding your SOB.

Sure, I'm fine with you adding my SOB. I don't know if you're not
taking finished patches that come after unfinished patches, so I was
just going to fix and include in my next iteration.  If you're ready to
take these patches, then go ahead and I'll have less patches in the v7
series.

Glenn

