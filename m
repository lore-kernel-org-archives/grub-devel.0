Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lAgSj-0000qR-JT
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2021 16:58:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:49534)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lAgSb-0000pf-T3
 for grub-devel@gnu.org; Fri, 12 Feb 2021 16:58:46 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434]:33089)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lAgSH-000588-Uz
 for grub-devel@gnu.org; Fri, 12 Feb 2021 16:58:44 -0500
Received: by mail-pf1-x434.google.com with SMTP id z6so356720pfq.0
 for <grub-devel@gnu.org>; Fri, 12 Feb 2021 13:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=J2iH4/d8ZC5Zuku6UuU/oiVkVGIZQswzDpa8rVii6Tk=;
 b=uHjbMh0cpxIVndOyWZHC/TvObSdE5VUrM3V8ygIR2XgRU4NWdqJ4GAuOlhO0wJlL8k
 cWlnXOeZkk83505ghHdmleS/8ch64CF4KSXfzO7EE/Ri6JzYbmaWWKrg/InWs3+Wq9/3
 5CH5fVCCp73mNQCyrtDtKajx/6PmrPG+o3yvYSA7GuyK7wHsCOQ08ZeaC1ouhl8hMOSG
 4JsbZcIVRiMBDSeyS25SxSmufHih9e85J5PDISmmtTNohXnXjeKSm5lU8pXPoadeOKlL
 x/TX2YTNPuVMGvIfXQlmuWjaQGPp/XZUPNWP/BDz4q0vz0pHFDgMBaVOXoTPF+0cGPKW
 qzFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=J2iH4/d8ZC5Zuku6UuU/oiVkVGIZQswzDpa8rVii6Tk=;
 b=kSR1tZGI7Z1cSZlx/pAOtR4hFcyhB2yskQoHB/PSBlLo41T6GjvV9RaceedYucBw5W
 2dD4k0lR+Wcdvf3itvYWbw9dRBKpNV2QFe1zCb4gORM+pQGNAI3+TlNJVCank+rHAlHH
 5Tp5AkPb3mRNGKY8gDO+F0LpA3+EQ6BBIE3qcEbdU7Wd1qVO4jR3L4PP3CThYFMy+4Lg
 6h5AaqqBux3UQUalJ90Zb7CHMSG7r62TSgcqpKPAWXnjJjSV3aYs55eWxm25usOQqgVO
 yRSKy2YRSUSh6mtYLZv0Kzh3Oj/Lh8xz8X7uWB22zBoHE3W/0mWesPHkSqUq8vbXF3di
 JJ1g==
X-Gm-Message-State: AOAM5328kmokGhyrOIK2BtyDk3gGBeSuxdkXtl0jfqr91Uk3fr3D76uf
 MnxcPzJd0qSm8YtAazPSwZSV6IjQcRpPgg==
X-Google-Smtp-Source: ABdhPJz7oaYjEWPIrSIZTaYjfKo2tYR0AbTUiL8RsdpSS22YM2NmFwIXw3OQO1cQ+yUAxcfDbBGG1A==
X-Received: by 2002:a63:cb0e:: with SMTP id p14mr5071341pgg.370.1613167103982; 
 Fri, 12 Feb 2021 13:58:23 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id j9sm1937627pjb.26.2021.02.12.13.58.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Feb 2021 13:58:23 -0800 (PST)
Date: Fri, 12 Feb 2021 15:58:13 -0600
From: Glenn Washburn <development@efficientek.com>
To: Eli Schwartz <eschwartz@archlinux.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: RFC: Grub project management
Message-ID: <20210212155813.3e967df1@crass-HP-ZBook-15-G2>
In-Reply-To: <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
 <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=development@efficientek.com; helo=mail-pf1-x434.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, SPF_PASS=-0.001,
 T_SPF_HELO_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 12 Feb 2021 21:58:48 -0000

On Thu, 11 Feb 2021 23:50:38 -0500
Eli Schwartz <eschwartz@archlinux.org> wrote:

> On 2/11/21 10:53 PM, Glenn Washburn wrote:
> > For patches that people don't want to disappear on the list, I
> > think a merge request can help mitigate that. Also since the merge
> > request is effectively a whole commit tree, instead of some free
> > floating diffs, we can know precisely which commit its based off of
> > (master? or last stable?).
> > 
> > This is not intended to change the current patch submission
> > requirements for the project. Patches will still need to be sent to
> > the list and will be reviewed on the list. I think for non-trivial
> > patches it should be required to make a merge request as well so
> > that the CI passing is a requirement. I hope that by enforcing a
> > passing CI that maintainer and reviewer time is saved by ensuring
> > that patch series pass the sniff test.
> 
> Sending patches to both the mailing list and a gitlab repo "for CI
> purposes" seems confusingly redundant.
> 
> It would probably make more sense to use a patchwork configured to run
> CI on incoming patches, and maybe even respond to the mailing list
> with status reports.
> 
> e.g.
> 
> https://lists.sr.ht/~sircmpwn/sr.ht-dev/patches/20108
> 
> (Using a patchwork also prevents patches from disappearing!)

There are two main parts to this work, the CI and the merge request
automation. As I see it, your issue is not with the CI, but the merge
requests. And you're right the merge request part is not ideal. There
is redundancy, but I don't think its that big of a deal. There does
come more confusion when determining what patch series version the merge
request is currently at and testing. This could be mitigated by having
the title of the merge updated when the merge branch is updated or
editing the merge request to use a new branch of the changes which has
the version number in its name. Sure a few extra steps, but I don't see
it as too much to ask. Plus, we're putting the responsibility on the
merge author and not project maintainers. And yes, someone can in bad
faith abuse the system to waste maintainer time, but they'll quickly be
rooted out.

Also, I was looking for a solution that didn't require me hosting
anything and I don't know of a free hosted patchwork service. It looks
like sourcehut fits the bill. Now I'm curious if there's a reason that
GRUB isn't already using that service, even if unofficially. Perhaps,
I'll look in to switching to that service.

I think a lot of the work done in my GitLab CI changes could be reused
for other CI systems or we can use just the CI part of these changes.
That GitLab repo should be setup already to trigger a CI pipeline
whenever master changes (but only once the .gitlab-ci.yml file is in
master).

Glenn

