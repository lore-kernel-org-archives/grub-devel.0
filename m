Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lAm6Y-0003Xw-3l
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2021 23:00:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59180)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lAm6V-0003Xh-Q9
 for grub-devel@gnu.org; Fri, 12 Feb 2021 23:00:19 -0500
Received: from mail-io1-xd2e.google.com ([2607:f8b0:4864:20::d2e]:45543)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lAm6T-0005Tz-5f
 for grub-devel@gnu.org; Fri, 12 Feb 2021 23:00:19 -0500
Received: by mail-io1-xd2e.google.com with SMTP id n201so1284817iod.12
 for <grub-devel@gnu.org>; Fri, 12 Feb 2021 20:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=AfsuAhLyx8pucUil0Xw1clVdXtN4+MiisMLIUUaCqak=;
 b=EewoNf8M9F+tizdu1cmAUvhC5hN73SiaJAmACvOccVSXGbTl7tz+iR/LJgHgdxOyUI
 pVQfWwVoGUrsxQgEByZcXaeqkS+O+fvegbotXwzAushUeTY7zNQHutY+eYAmmuwpB7mX
 R9io/yn6pHVISB1lA7cg0833Wdz9/pWhElYLvVTc6z4/AtHifMSaDMU+FaT3H/GOcs2D
 cluAACG4wxtbrJCQRrsNAw0DHrFEoP7hB0DTa2ukuw8mMAEexfu+ls1/noBjS9FRka+8
 UAWZj+HpJ5T6b4w6jGR2iluMK1kQtvHr4UwTzL16i/HibPJ40uUjNI+OK3hjw6ntmgan
 Vcjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=AfsuAhLyx8pucUil0Xw1clVdXtN4+MiisMLIUUaCqak=;
 b=GP6x1V6PaD6FDq03TaX5rliiJqfWTXUw3qgVoLm3lVrlRX/kzGgWdqJ4BY0QcyRfzJ
 GI1HiTsZ17EEAUQCTL3AJrcANUBWbPVbiAGZlYH7pyULgCvfxpJeFCuI04AG/2ttLgEb
 ZbOO3ezm4UTIdLErNGnuiWHO6nzc9/G7i5Gtz1oI9lL1z968u0seMc7MClBfVLDRuYpP
 I+hyIyfbdaEwdo73nKc9DaU5sftCnSXbDq7aeAQc6U5dzXoTmtRy73OgUQfuZx/Be7yX
 XiRYn4QckFKvvDFuGc7AbCFtz3DaS8pGnnB1F3usQOiTdBOEbitQsd7DsXu2Bzcus3DS
 Dexg==
X-Gm-Message-State: AOAM531ZbzgE+NZekg/ty6MuvKDpW2uISnQk7DYbp4D0/79QhmRBLZen
 ITLrSlKtJlNTyXMuAiO6vyCxdPp24oECJA==
X-Google-Smtp-Source: ABdhPJzcTEXINcVjue5UVHGTS8zCWLsMuWFhMNXkH85SfnLB37YBNZRysQuHtPQCos0w4GBnYufQEw==
X-Received: by 2002:a05:6638:197:: with SMTP id
 a23mr5489223jaq.63.1613188814634; 
 Fri, 12 Feb 2021 20:00:14 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id y25sm5143329ioa.5.2021.02.12.20.00.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Feb 2021 20:00:14 -0800 (PST)
Date: Fri, 12 Feb 2021 22:00:11 -0600
From: Glenn Washburn <development@efficientek.com>
To: Eli Schwartz <eschwartz@archlinux.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: RFC: Grub project management
Message-ID: <20210212220011.584d4ba0@crass-HP-ZBook-15-G2>
In-Reply-To: <babe7ea8-599f-93f4-b253-edda80fc1cc6@archlinux.org>
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
 <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
 <20210212155813.3e967df1@crass-HP-ZBook-15-G2>
 <babe7ea8-599f-93f4-b253-edda80fc1cc6@archlinux.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2e;
 envelope-from=development@efficientek.com; helo=mail-io1-xd2e.google.com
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
X-List-Received-Date: Sat, 13 Feb 2021 04:00:20 -0000

On Fri, 12 Feb 2021 17:35:05 -0500
Eli Schwartz <eschwartz@archlinux.org> wrote:

> On 2/12/21 4:58 PM, Glenn Washburn wrote:
> > And you're right the merge request part is not ideal. There
> > is redundancy, but I don't think its that big of a deal. There does
> > come more confusion when determining what patch series version the
> > merge request is currently at and testing. This could be mitigated
> > by having the title of the merge updated when the merge branch is
> > updated or editing the merge request to use a new branch of the
> > changes which has the version number in its name. Sure a few extra
> > steps, but I don't see it as too much to ask. Plus, we're putting
> > the responsibility on the merge author and not project maintainers.
> > And yes, someone can in bad faith abuse the system to waste
> > maintainer time, but they'll quickly be rooted out.
> > 
> > Also, I was looking for a solution that didn't require me hosting
> > anything and I don't know of a free hosted patchwork service. It
> > looks like sourcehut fits the bill. Now I'm curious if there's a
> > reason that GRUB isn't already using that service, even if
> > unofficially. Perhaps, I'll look in to switching to that service.
> 
> https://libreplanet.org/wiki/FSF_2020_forge_evaluation
> 
> There are several interesting options for "we can do better than
> savannah these days". Sourcehut is one of the software forges under
> review.
> 
> However as far as I know, there's no unified approach to this, so the
> real question reduces back down to "why isn't there something,
> regardless of what" -- and the answer is likely something along the
> lines of "no one pushed for it, therefore inertia".

I poked around on a sourcehut account a little and its not obvious that
can can integrate with an existing mailing list. It looks like it
expects to host the mailinglist. I'm thinking there might be a way to
configure it act like a peer mailinglist, where it would receive
email from grub-devel and emails it received would be sent to
grub-devel.

Reading more about patchwork, it seems to have its own set of issues,
partly revolving around using a mailing list of development as we do.
see: https://lwn.net/Articles/773456/

> Aside: the evaluation is *very* critical of gitlab.com, though it
> considers self-hosted gitlab CE should alleviate a bunch of the listed
> concerns.

That evaluation wasn't clear on where the captcha was used. I can't
recall ever seeing a captcha on their site, certainly not on a regular
basis. I wonder how hard the GNU position would be against using GitLab
in the manner I suggest (modifying my original comment about requiring
merge requests for CI, but having it optional). Most of their
complaints seem to be around javascript. Would that be alleviated by
using scripts to do things via the API?

> sourcehut and pagure are the likely contenders for a GNU/FSF endorsed
> forge, and sourcehut is the only software forge I'm aware of
> *anywhere* that considers mailing lists to be a/the core development
> workflow (and therefore integrates a patchwork).
>
> > I think a lot of the work done in my GitLab CI changes could be
> > reused for other CI systems or we can use just the CI part of these
> > changes. That GitLab repo should be setup already to trigger a CI
> > pipeline whenever master changes (but only once the .gitlab-ci.yml
> > file is in master).
> 
> Yeah, having a somewhat independent script to run CI builds is good,
> it helps avoid getting locked into specific CI providers. :)
> 
> As we've seen from e.g.
> 
> https://www.theregister.com/2020/11/02/travis_ci_pricng/
> https://news.ycombinator.com/item?id=25338983
> 
> Free CI is not guaranteed to stick around...

Nope, nothing is. But GitLab's may last longer than others that have CI
as a core business.


