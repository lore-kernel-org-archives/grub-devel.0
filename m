Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lCuVK-0000YG-MV
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2021 20:22:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50840)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCuVJ-0000Xx-G7
 for grub-devel@gnu.org; Thu, 18 Feb 2021 20:22:45 -0500
Received: from mail-qk1-x733.google.com ([2607:f8b0:4864:20::733]:39054)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lCuVH-00055r-4S
 for grub-devel@gnu.org; Thu, 18 Feb 2021 20:22:45 -0500
Received: by mail-qk1-x733.google.com with SMTP id h8so4184806qkk.6
 for <grub-devel@gnu.org>; Thu, 18 Feb 2021 17:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=R94YdRWc4sVPQaeNK26ogYWo1zvsFbrlkpRUR7sdmwI=;
 b=x0MU+5w+Jj11G1L7akZbOp95gSFSEuC1ibrkdh3To4bOLS6O35Ycqc7btgXErQvALL
 wdyz/egwuSzto/i/RFB0RI2RiMAGKbCVSEPcQZTmDTDYyqRf4qOluq3k3N5hChmS4gFR
 FtpMD/qUnkiy2773AJK6rA5CauONyYchHP1nuo0EPnRRNqCtT9ATzOPjfZ076vTpPlvl
 af9yMlNta0wlGHqXc+nl7KsBx8w1xakvIqVPtkKMBbIzVtjVFWRkL036JuprCs6ThXXj
 ofFwbHq55yTmQrfsleTQd1EHpiL4q6pEh5JVTzvHL0RZLfJLARIost/fi2p8lLTlW8oF
 eTrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=R94YdRWc4sVPQaeNK26ogYWo1zvsFbrlkpRUR7sdmwI=;
 b=Al8NEOg5XnoDdc9piCno0X63Zzv0wBssNs472IcEKUilKP70hgQHMcDN95BIgtytpE
 rwAAxCBZc0iU4mLAXelzd3M5f1jMONCPPE1S6Yp6lAFQNEz/qSo+LeKwqo198VBUUtKZ
 nUkqs3uvDwH+W6XU2L+qi76Lu2vWX+Y7aju/5BZhB2EXTGYLGvcSWikd1se1CWQPlP+r
 HljIgaWpWHSDSXLIW1By1tIgiScYJ1197IflSaacfRE3wqk6vrOp9Yg5Ic18uzyZbZA8
 p+0h5/oapZg6TBVjJ/neFDpbZ9FrGybeGKEpgkM4g4B3/0oUhijcXgu9OiocpekFIM6n
 BcyQ==
X-Gm-Message-State: AOAM532a4wwjYC0h1h9A3lBOD8E0ezRAjVn9JR9+M+eP+oGLpuSYXZmj
 o+1auyeEhoKfD4Z2a/xfpt2ldg==
X-Google-Smtp-Source: ABdhPJyH7Uaet+fUpElGeq29kb5mn2tA+ExwsZ1EjlZoXpUZMF5YEnHPjJeVlaUwEflXIjmpw+uP6w==
X-Received: by 2002:a37:a395:: with SMTP id m143mr7188814qke.439.1613697761153; 
 Thu, 18 Feb 2021 17:22:41 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:c323:c101:d96b:34f1])
 by smtp.gmail.com with ESMTPSA id 16sm4379555qtz.17.2021.02.18.17.22.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 18 Feb 2021 17:22:41 -0800 (PST)
Date: Thu, 18 Feb 2021 19:22:38 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Axtens <dja@axtens.net>
Cc: Eli Schwartz <eschwartz@archlinux.org>, The development of GNU GRUB
 <grub-devel@gnu.org>
Subject: Re: RFC: Grub project management
Message-ID: <20210218192238.7d2adb06@crass-HP-ZBook-15-G2>
In-Reply-To: <87sg5zcq3j.fsf@dja-thinkpad.axtens.net>
References: <20210211215337.7cccb180@crass-HP-ZBook-15-G2>
 <1c9fe7c9-5bb9-3c6d-5282-adb1b405c7f1@archlinux.org>
 <20210212155813.3e967df1@crass-HP-ZBook-15-G2>
 <babe7ea8-599f-93f4-b253-edda80fc1cc6@archlinux.org>
 <20210212220011.584d4ba0@crass-HP-ZBook-15-G2>
 <87sg5zcq3j.fsf@dja-thinkpad.axtens.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::733;
 envelope-from=development@efficientek.com; helo=mail-qk1-x733.google.com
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
X-List-Received-Date: Fri, 19 Feb 2021 01:22:45 -0000

On Sun, 14 Feb 2021 13:58:40 +1100
Daniel Axtens <dja@axtens.net> wrote:

> > Reading more about patchwork, it seems to have its own set of
> > issues, partly revolving around using a mailing list of development
> > as we do. see: https://lwn.net/Articles/773456/
> 
> I'm a patchwork maintainer, happy to discuss how Patchwork might be
> helpful. It certainly isn't perfect (and alternatives like patchew and
> the freedesktop.org fork of patchwork should be seriously considered)
> but it certainly could be part of a solution.

That's great. I'm thinking it would be better to use somebody else's
infrastructure instead of maintaining our own, like maintaining our own
patchwork server. I'm a little surprised that there's not a centralized
multiproject patchwork server with lots of projects that use MLs for
sending patches. Or have I just not seen it?

Although, having a patchwork maintainer in the community might make
maintaining our own infrastructure less costly.

> It doesn't directly host CI, but provides some API access that can be
> used to drive CI. The snowpatch project provides a link to Jenkins,
> although Jenkins comes with its own set of problems.
>
> A nice thing about all of upstream patchwork/FDO patchwork/patchew is
> that they can all be bolted on to the existing ML and be used as much
> or as little as desired.

That's great, but we're still maintaining the infrastructure. But maybe
we've got people in our community that are willing to contribute those
resources.

> Another option, and something I have been considering but so far have
> lacked the time to do, is to set up something like one of the various
> bots that lurks on the linux kernel mailing lists and builds and tests
> patches without a web interface - just posting the results back to the
> ML as a reply. This could be done without any buy-in from maintainers.

I think having automated building/testing of patches would be great.
And the bot could reply to the first email in the patch thread with
success/failure and some links to logs or other artifacts. I don't
really like the custom solution aspect cause that's more overall
maintenance. This is why I like the potential of the sourcehut
suggestion.

Glenn

