Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kOq6w-00055P-5R
	for mharc-grub-devel@gnu.org; Sat, 03 Oct 2020 18:34:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53020)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kOq6u-00055H-EY
 for grub-devel@gnu.org; Sat, 03 Oct 2020 18:34:36 -0400
Received: from mail-ot1-x344.google.com ([2607:f8b0:4864:20::344]:45558)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kOq6r-0006bj-V3
 for grub-devel@gnu.org; Sat, 03 Oct 2020 18:34:35 -0400
Received: by mail-ot1-x344.google.com with SMTP id f37so1545744otf.12
 for <grub-devel@gnu.org>; Sat, 03 Oct 2020 15:34:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=0xsXoXOfeRp9HPP5isYPdYh21NbJFhvOPoT91ICZ7ik=;
 b=IgYqkhR64F+2cn6prjqeX/U5PgpDdXxEvlf7EoZ8SfQOSvaUVX6qTTvneo6ZGC2ELh
 O/MLBimFYOW3O7g52d5/BgJ9driGCuuad55pRQOyvwIv0ScyS21ux7AVo69mV1wkN/EQ
 +9onyC5GdZDafPu7CQQCYyjs0VDQmX5NOtr7JdF/T0PNBi+CozOOQh/UmTJnHClUeNqh
 dN+LVQqUpCGe8V2oLKNm03m0aJdykGUiyB/S+v7xfZs583a5pWBJUWg4h4MkFWm5Dr1I
 DXOvN+EQblkhubGGtCxu/rbE+YHH4ULLzDalK2wQmgAWGCX8Z1TOkj4R5hDkmDAqslw9
 5wIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=0xsXoXOfeRp9HPP5isYPdYh21NbJFhvOPoT91ICZ7ik=;
 b=ASVlwvXNhxu5d3XoR/frWMlmZO6R00y4y4eP6/d6vFYDofJObsMtpoau5x8IllLum8
 7AdSGn+qt8mS6va0g3o6p7FWl9T5wRQaOlGUU2g4D9qjvNVHHf6lF6DauNjX/R1yXuaZ
 QuOgh8A+51qjoJcKJFwq282RLv04ri4igbP2oX7qSvNgtYEekZdVrZLQ6grHx5tSvbYj
 80BwRCfQlSJ10+Q+m1TQXAPxgRDANsYg57vlie8e56KehIjnSDmWCUG4QEonPC4nn2wk
 cLsH2iE89AJd63D2iXo+un+N9tR1XLi1zcD43neMdmt9J8QvXbc3l1UziuYbTzSYP0Qn
 H4sA==
X-Gm-Message-State: AOAM530AbM0an+Ljq3XV35okcW1uh3mU/6P9EhTE8WysdXCXan3VB5E/
 IubJXcYARSULrCq8ksXmBdotgW7bQiOlLg==
X-Google-Smtp-Source: ABdhPJwy8h6BLu/vCwWvsSbGqBi7V0BykfrH8nf5ge5rBaJ/u/zleKbjn1h6NpbdtfCKAf2hIPsTpg==
X-Received: by 2002:a9d:6645:: with SMTP id q5mr3059743otm.172.1601764472211; 
 Sat, 03 Oct 2020 15:34:32 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([136.49.44.103])
 by smtp.gmail.com with ESMTPSA id j1sm1300645oig.45.2020.10.03.15.34.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 Oct 2020 15:34:32 -0700 (PDT)
Date: Sat, 3 Oct 2020 17:34:29 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] error: Do compile-time format string checking on
 grub_error.
Message-ID: <20201003173429.33e3eeea@crass-HP-ZBook-15-G2>
In-Reply-To: <20200917142923.4hvvnfmzxfwl65rc@tomti.i.net-space.pl>
References: <20200731143323.1650165-1-development@efficientek.com>
 <20200917142923.4hvvnfmzxfwl65rc@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::344;
 envelope-from=development@efficientek.com; helo=mail-ot1-x344.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Sat, 03 Oct 2020 22:34:36 -0000

On Thu, 17 Sep 2020 16:29:23 +0200
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Jul 31, 2020 at 09:33:18AM -0500, Glenn Washburn wrote:
> > Fix the many issues this uncovered mostly related to incorrect
> > length modifiers.
> 
> Did you test the 32-bit and 64-bit builds with this patch?
> 
> Daniel

I have tested that this patch does indeed compile on i386-pc and
x86_64-efi. Is that what you're wondering?  Is the patch not compiling
for you?

You can verify that these are all issues by solely applying the patch
to include/grub/err.h and building under a variety of target arches and
platforms.

Glenn

