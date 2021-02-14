Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lB7cZ-0004LN-08
	for mharc-grub-devel@gnu.org; Sat, 13 Feb 2021 21:58:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56358)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1lB7cX-0004LF-9Q
 for grub-devel@gnu.org; Sat, 13 Feb 2021 21:58:49 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433]:40552)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1lB7cU-00052Q-H1
 for grub-devel@gnu.org; Sat, 13 Feb 2021 21:58:48 -0500
Received: by mail-pf1-x433.google.com with SMTP id u143so2068501pfc.7
 for <grub-devel@gnu.org>; Sat, 13 Feb 2021 18:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:in-reply-to:references:date:message-id
 :mime-version; bh=6+MI/LMkyW964JJLtX7HrP6PV5ZF/qvN9WTh0mWzafU=;
 b=JtRIInCDczs8cKfUhzP34CaeId8viHjhZyGANu0xt0X9ax07uyb3bYfSI6PkAI0IS6
 IK2WAgBAOpe/u1mp4fitnZCE1NAak1WSOGLnD4NaevHA1/JIXfowWG3AfcJQeO9thd6j
 0DbqgUnkxU/IVbQD79kOAVbRq1gWodrBkkN6M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=6+MI/LMkyW964JJLtX7HrP6PV5ZF/qvN9WTh0mWzafU=;
 b=BGrKbTjtez/U2EdErWEJjJJrm7SKm79q8Wj0vYL36RPACKawY9rxRlGLapwmNzZq48
 8h/1hN78l4lkz6+A5R+5+bK6lIXTptzq72H3yg7lUB0eJhtSMeaotRoQRPDTk3t1+zZH
 K0/s+U591Dv/TkbOjmhxiN5fMt8GqpUaxFrNpgZf35qkVjte5mq+6StmwZ8Cx+s9kjTu
 6Vbta1pwCJjfTfSZThBd72V/YJLb4++YzPHORkhPYaPlVS+Npsnl5HKszEMSrqlgb+9F
 V6kUN184keQFpKpYr6n2OZKKBJT95sOBcETN0yA0cb0sh0Nb3VlW2UiTWf00BzUYPRh5
 qzlw==
X-Gm-Message-State: AOAM5323g31y3PBhlncV6fS4ouIrYYULRqyuDoZRl/C39PelYFZTDIyp
 XJSUgGPeGedoTC7H3W3YJ7uEcA==
X-Google-Smtp-Source: ABdhPJzDAzPm/4cXknSgIXL4w5w2wk8r8hEkn9mbMRGecjDdg5ls/+61tzIIdYl8/75nouDq5MiVmA==
X-Received: by 2002:a62:3181:0:b029:1df:4f2:16b3 with SMTP id
 x123-20020a6231810000b02901df04f216b3mr9426238pfx.24.1613271524276; 
 Sat, 13 Feb 2021 18:58:44 -0800 (PST)
Received: from localhost
 (2001-44b8-1113-6700-b608-fff0-07fb-d3fa.static.ipv6.internode.on.net.
 [2001:44b8:1113:6700:b608:fff0:7fb:d3fa])
 by smtp.gmail.com with ESMTPSA id m25sm13531479pff.77.2021.02.13.18.58.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 13 Feb 2021 18:58:43 -0800 (PST)
From: Daniel Axtens <dja@axtens.net>
To: Glenn Washburn <development@efficientek.com>,
 Eli Schwartz <eschwartz@archlinux.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: RFC: Grub project management
In-Reply-To: <20210212220011.584d4ba0@crass-HP-ZBook-15-G2>
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
 <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
 <20210212155813.3e967df1@crass-HP-ZBook-15-G2>
 <babe7ea8-599f-93f4-b253-edda80fc1cc6@archlinux.org>
 <20210212220011.584d4ba0@crass-HP-ZBook-15-G2>
Date: Sun, 14 Feb 2021 13:58:40 +1100
Message-ID: <87sg5zcq3j.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=dja@axtens.net; helo=mail-pf1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 14 Feb 2021 02:58:49 -0000

> Reading more about patchwork, it seems to have its own set of issues,
> partly revolving around using a mailing list of development as we do.
> see: https://lwn.net/Articles/773456/

I'm a patchwork maintainer, happy to discuss how Patchwork might be
helpful. It certainly isn't perfect (and alternatives like patchew and
the freedesktop.org fork of patchwork should be seriously considered)
but it certainly could be part of a solution.

It doesn't directly host CI, but provides some API access that can be
used to drive CI. The snowpatch project provides a link to Jenkins,
although Jenkins comes with its own set of problems.

A nice thing about all of upstream patchwork/FDO patchwork/patchew is
that they can all be bolted on to the existing ML and be used as much or
as little as desired.

Another option, and something I have been considering but so far have
lacked the time to do, is to set up something like one of the various
bots that lurks on the linux kernel mailing lists and builds and tests
patches without a web interface - just posting the results back to the
ML as a reply. This could be done without any buy-in from maintainers.

Kind regards,
Daniel

>
>> Aside: the evaluation is *very* critical of gitlab.com, though it
>> considers self-hosted gitlab CE should alleviate a bunch of the listed
>> concerns.
>
> That evaluation wasn't clear on where the captcha was used. I can't
> recall ever seeing a captcha on their site, certainly not on a regular
> basis. I wonder how hard the GNU position would be against using GitLab
> in the manner I suggest (modifying my original comment about requiring
> merge requests for CI, but having it optional). Most of their
> complaints seem to be around javascript. Would that be alleviated by
> using scripts to do things via the API?
>
>> sourcehut and pagure are the likely contenders for a GNU/FSF endorsed
>> forge, and sourcehut is the only software forge I'm aware of
>> *anywhere* that considers mailing lists to be a/the core development
>> workflow (and therefore integrates a patchwork).
>>
>> > I think a lot of the work done in my GitLab CI changes could be
>> > reused for other CI systems or we can use just the CI part of these
>> > changes. That GitLab repo should be setup already to trigger a CI
>> > pipeline whenever master changes (but only once the .gitlab-ci.yml
>> > file is in master).
>> 
>> Yeah, having a somewhat independent script to run CI builds is good,
>> it helps avoid getting locked into specific CI providers. :)
>> 
>> As we've seen from e.g.
>> 
>> https://www.theregister.com/2020/11/02/travis_ci_pricng/
>> https://news.ycombinator.com/item?id=25338983
>> 
>> Free CI is not guaranteed to stick around...
>
> Nope, nothing is. But GitLab's may last longer than others that have CI
> as a core business.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

