Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kq7Yn-0001y5-ES
	for mharc-grub-devel@gnu.org; Thu, 17 Dec 2020 23:40:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:40624)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kq7Yj-0001xm-HR
 for grub-devel@gnu.org; Thu, 17 Dec 2020 23:40:07 -0500
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832]:36273)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kq7Yh-0007rs-FT
 for grub-devel@gnu.org; Thu, 17 Dec 2020 23:40:05 -0500
Received: by mail-qt1-x832.google.com with SMTP id z20so545657qtq.3
 for <grub-devel@gnu.org>; Thu, 17 Dec 2020 20:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=oe3iqHgQlDAaBZlKefu7+hCHR3JAR+6f9y7BO03uxgU=;
 b=aEIpo3CRcs2tWRpmdj2Xt0Jy1aZE8uj36qwQQtYkXnNXT0ygBLJkCeqDDick7xNuzv
 H21sumNpZAI2gSniyUA6hUZo2PpU7A87hIcVDGgWugFCpWQere3oErMEYbtfNWT0bfId
 z/nx3+Fx71sA+PNdCEkQFs/SY8fefAgOnm9139/JnIa+T+tGoPv1X3qY1GquXkTgthIb
 XlJTUOIO+0TzwhAnlBeyAiUCwg2WRQ97tml0dVxrclfh1zttVId2tfBdNlSqJiFLJgaL
 K53GsP6JJ5FoRDOpJZarh8wPCV58MuukNkvrA6Cqwr0cUrRLJgPsTH//bFyeIEQuePlv
 KqNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=oe3iqHgQlDAaBZlKefu7+hCHR3JAR+6f9y7BO03uxgU=;
 b=OdIRygtX3mv8biyJy/XQiWO/TY/MMLV2LwlhGadQz/oRV2X4z5hqyzAdG8Nuz9Ne3h
 wx6eoSG4/RiwragHryV8zJiWRPvmozaTCrs4WandEHlX7AuNw6mznNpFHBLnhBbBnp+W
 iXBVvVJUyRrMZLus2ZtU+12k32vAWr1AROQHnKCigg+QvMkYGWVBvygb/7TSXCzZ5CsH
 UpPuqW1mhlG55HUjfYPdu8GFX253anSIvPEqZ+MQe2+L1eF9scq5lIsiUwKlaLND1Z8n
 eg5JyXV246PNq55Mjg2bXpKUmx0wY6FnKlaA09krJ4xY5s/DscG/hKiglp2b63TLKq0P
 FCFg==
X-Gm-Message-State: AOAM533rn61G3hFzkQrtCy+qKxXxGvaurspEgyO3lEbL6f0jUnFthyh1
 1ehXqZx+Uwe6cS+Ppedf5482uflU5+jGsA==
X-Google-Smtp-Source: ABdhPJx7gSp3YiW62donV/lDKdxe17CtrnR811vIgZJ23Cafuvr8OMdLm/DCcZQwXNvKiNrsLBxrMQ==
X-Received: by 2002:ac8:4545:: with SMTP id z5mr2186377qtn.356.1608266401038; 
 Thu, 17 Dec 2020 20:40:01 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id t3sm5484653qkj.27.2020.12.17.20.40.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2020 20:40:00 -0800 (PST)
Date: Thu, 17 Dec 2020 22:39:51 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Petr Vorel
 <pvorel@suse.cz>, agraf@csgraf.de
Subject: Re: [PATCH 4/4] travis: Remove riscv32 build
Message-ID: <20201217223951.4774212b@crass-HP-ZBook-15-G2>
In-Reply-To: <20201027200645.n2trkxnk4gqnkwd6@tomti.i.net-space.pl>
References: <20200909200221.410705-1-pvorel@suse.cz>
 <20200909200221.410705-5-pvorel@suse.cz>
 <20200922092012.GA47995@x230>
 <20201027200645.n2trkxnk4gqnkwd6@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=development@efficientek.com; helo=mail-qt1-x832.google.com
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
X-List-Received-Date: Fri, 18 Dec 2020 04:40:07 -0000

On Tue, 27 Oct 2020 21:06:45 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> Adding Alex...
> 
> On Tue, Sep 22, 2020 at 11:20:12AM +0200, Petr Vorel wrote:
> > Hi Daniel,
> >
> > > To fix travis error:
> > > grub-mkimage: error: target 1036 not reachable from pc=ba.
> >
> > https://travis-ci.org/github/pevik/grub/jobs/729143844
> > $ for target in $GRUB_TARGETS; do grub-mkimage -c grub.cfg -p / -O
> > $target -o grub-$target echo reboot normal; done grub-mkimage:
> > error: target 1036 not reachable from pc=ba.
> >
> > I found error messages in util/grub-mkimagexx.c, but I have no idea
> > what is missing in the test which causes grub-mkimage to fail. Any
> > idea? I doubt it's a real bug.
> >
> > Kind regards,
> > Petr

Did anyone have a chance to look at this? I'm also seeing this with
this target when trying to run the tests, which are failing.

Glenn

