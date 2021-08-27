Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJi52-0006kX-9y
	for mharc-grub-devel@gnu.org; Fri, 27 Aug 2021 16:04:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50904)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJi51-0006kP-7A
 for grub-devel@gnu.org; Fri, 27 Aug 2021 16:03:59 -0400
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734]:41644)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mJi4z-00070q-Dx
 for grub-devel@gnu.org; Fri, 27 Aug 2021 16:03:58 -0400
Received: by mail-qk1-x734.google.com with SMTP id bk29so8445848qkb.8
 for <grub-devel@gnu.org>; Fri, 27 Aug 2021 13:03:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=1v5FeHDo9w/mfbPJkCFosL7tF2l78QtX1XGsFd2nrJo=;
 b=tacASBMOKWFnkBnjK7pC6Kfz3/GZMaqp9uW2jHiDQJ18Mvh+pYVMc9jcTKbZIuOJpl
 n5oLkl66tyaEApp2q3fzggb3B/zDKSoojXoBdBIPCPQ2r8UX6kv/JrUis3RPxmiexWCl
 NxKUriwZ5sNsNPuhIrSl8du4RHMJcR/j2cOVCDM4MWq5fbl84Crj5F8SYPPWwa8qwTYm
 AizX1M2mG72PSJvgKMy+NkeeWT/edcBrRrD5f/FpqP0nhggjKogWjCIO7gYvlJS/9SDM
 h6qfUrRr2Jz/7PXdgKy0B09GLpw8MPWIKlXheI045oDLFbq/lcNzV6GUJ3/xZix3fRsM
 Ds/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=1v5FeHDo9w/mfbPJkCFosL7tF2l78QtX1XGsFd2nrJo=;
 b=Edy/Md134UcUPvqCtpk/FfMjzFZbptq3IvWY1pb58vJIGO5QfB/8oDnewIv+rUGVoG
 tXPgYwic1/Bb9gwAy1yJQp2U3RwQQyET07t17x0FPaSpRdOOwVRpysUbIBczP8Ez8nU/
 FoyYqtXgANjUZQG5XC+WgSKshtsWW/DLsqQFSn/I2/X2c0F1g6QsRz66J28aGfFlByiY
 eJc5Ec/1dNClwXGP6LA9x7yuSnkxwMnSEXyFLBYZ6bYIMRUa+GVSc3ddHnFLHm/8n0Yp
 MEDjICSYsz3dOkohOoNwB9pemoVWeO4zXvZllhzO2ho3f/K1OeJaqU/HUrZjhBshj6x5
 AckQ==
X-Gm-Message-State: AOAM530oWfeWEwo+Muib6i/Mm6Z7AKMszcNQ0HQ6x7TCfVPmyWIO6GyR
 shj5uQ2E7f4QdJr67EZGi+5PJQ==
X-Google-Smtp-Source: ABdhPJxpyEiFyadOnLyksVinnmXyaMr9qPyRqWqtG9V3RQddKaV1eA6b6ijKWZdGSE7q8f21COWstA==
X-Received: by 2002:a37:9947:: with SMTP id b68mr11155790qke.56.1630094635049; 
 Fri, 27 Aug 2021 13:03:55 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.11])
 by smtp.gmail.com with ESMTPSA id d78sm5209022qkg.92.2021.08.27.13.03.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 27 Aug 2021 13:03:54 -0700 (PDT)
Date: Fri, 27 Aug 2021 15:03:47 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 1/8] tests: Make sure LANG is set properly for
 iso9660_test
Message-ID: <20210827150347.2ed77b15@crass-HP-ZBook-15-G2>
In-Reply-To: <20341361501297345866@scdbackup.webframe.org>
References: <20210826173048.3cdea06b@crass-HP-ZBook-15-G2>
 <20341361501297345866@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.8 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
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
X-List-Received-Date: Fri, 27 Aug 2021 20:03:59 -0000

On Fri, 27 Aug 2021 21:13:17 +0200
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
> 
> it turns out that it might be contraproductive to set
> LANG=en_US.UTF-8.
> 
> If the LANG locale is not listed by
>   locale -a
> then nl_langinfo(3) returns "ANSI_X3.4-1968".
> I stumbled over this when testing LANG=de_DE.UTF8, which despite of
> my location is not an available locale on my machine.

My patch only sets LANG if empty, so in this case I don't think its
counterproductive, just not productive.

> So i think that setting any locale by LANG makes daring assumptions
> about its availability, unless brain is added to inspect the installed
> locals and to choose one that is based on UTF-8.
> This reaches quite far beyond the problem which the patch shall solve.
> 
> What route to go ?
> 
> - Choose the first UTF-8 locale offered by locale -a ?
>   (What to do if none is offered ?)
> 
> - Abandon the idea of setting LANG and rather use xorrisofs charset
>   options to enforce UTF-8 as origin of the conversion ?
> 
> I will for now strive for the second alternative but am ready to
> change to number one.

I think that regardless we should be using the xorrisofs charset. The
issue of LANG may or may not be an issue, I'm inclined to believe not.
I was only using this method to get the test working. The configuration
of locales and LANG should be a user problem, but ideally should not
affect how the tests are run. So in my judgement option 2 is the right
way forward. If there are other LANG related issues we may have to mess
with it in the future, but we can cross that bridge if we need to. I'm
looking forward to your patch and will make sure this one gets dropped.

Glenn

