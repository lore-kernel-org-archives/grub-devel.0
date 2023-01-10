Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFKWC-0001nq-9a
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 14:42:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFKWA-0001ni-Si
 for grub-devel@gnu.org; Tue, 10 Jan 2023 14:42:43 -0500
Received: from mail-il1-x133.google.com ([2607:f8b0:4864:20::133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFKW8-0003Mr-E8
 for grub-devel@gnu.org; Tue, 10 Jan 2023 14:42:42 -0500
Received: by mail-il1-x133.google.com with SMTP id m15so6943120ilq.2
 for <grub-devel@gnu.org>; Tue, 10 Jan 2023 11:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=D5d64gKSPMNCWI6cEg3i9+pSIJzhATnPxKr+JsA/04U=;
 b=2U1jBws/vXtfTMr9G5JPqEGEyvvB0u5x/6HyAr1omvJF9KMBrnpQgIz7+YqyMI8qzg
 OJfcYiv4D3aTBJG700bmYf6mTcG2vVMnCISqwtP7VLEp6YpFjzZ0HRhRlTdotzZZFCOM
 xQVdZJEiUw0PeGgpiGZYeAxUVT6wkVC/Go72rsm9xoG68DEOJCnvTL0/ZzsrdoQcTiqG
 7E86opG2Jyhtn4S5n2WR11iAWTdgFR9yfR1KQd7CvzbfaS1A0uzBwkmzSEiFo2mpi0Zc
 A/14hnkQonJn3duqCe9wRuXeBTh9RG8WlIHifS9OhzwFIx/hzLv135elIjFC2iyAq9iz
 JQ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=D5d64gKSPMNCWI6cEg3i9+pSIJzhATnPxKr+JsA/04U=;
 b=voOdGEavH7049xNwsutHmOU2s9BJvsd5XocH6v1qfJheockuXJezkVe6Ioo+VLoAqh
 LRU4l88J6WRY9vPAJ64M+YVfhxF5hdhkBxKNqPNyFMI/weTO304aKTZks3kOOOI7p6do
 5Q/zbIGEZyg6iOEFdGsTvDZdak66YejowruwJ0KM3p+rRmJmq7TYgZ18yuTszcg1CzYJ
 PXEzu5coTmgLyPztDPYGXrYgWJpMUIo93U2emTAG+UcohxJ8RB7bg5hiYG15StabngEt
 MfBKD7w/JdCtMKTQOvJBYukG8uOD+N4Gqn6cZir0F9j1kMrZ+sZqwYU2VCjQr5Jd0Y+9
 yDQw==
X-Gm-Message-State: AFqh2kp2qCSPj+veDSHRXlicbgGsoe0J8JTZFHrX1WOSoK2K6CtElKQF
 4RuSz32F5j+41FZ1ywe+uWxKCg==
X-Google-Smtp-Source: AMrXdXu4zpqMynWOKYpIE2t8Ov+iEBRdREUSKq6dhj6I3Yxcs4A/cA34YLecmlgfpILpHxZnwz+/IA==
X-Received: by 2002:a92:1e04:0:b0:30d:1415:aee8 with SMTP id
 e4-20020a921e04000000b0030d1415aee8mr20514569ile.6.1673379758677; 
 Tue, 10 Jan 2023 11:42:38 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 b4-20020a92c844000000b002f4d91546fbsm3805354ilq.6.2023.01.10.11.42.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jan 2023 11:42:38 -0800 (PST)
Date: Tue, 10 Jan 2023 13:42:29 -0600
From: Glenn Washburn <development@efficientek.com>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl, rharwood@redhat.com,
 pete@akeo.ie, scdbackup@gmx.net, didier@slint.fr
Subject: Re: [RFC PATCH v2 1/1] kern/dl: Add module version check
Message-ID: <20230110134229.2a32a0aa@crass-HP-ZBook-15-G2>
In-Reply-To: <788ab27b-e708-8de4-a980-20b9e612af7a@gmail.com>
References: <20221221121157.121707-1-zhangboyang.id@gmail.com>
 <20221222003142.7f6b96d0@crass-HP-ZBook-15-G2>
 <788ab27b-e708-8de4-a980-20b9e612af7a@gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::133;
 envelope-from=development@efficientek.com; helo=mail-il1-x133.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 10 Jan 2023 19:42:43 -0000

On Fri, 23 Dec 2022 16:18:43 +0800
Zhang Boyang <zhangboyang.id@gmail.com> wrote:

> Hi,

Hi, sorry I missed this til now.

> On 2022/12/22 14:31, Glenn Washburn wrote:
> > On Wed, 21 Dec 2022 20:11:57 +0800
> > Zhang Boyang <zhangboyang.id@gmail.com> wrote:
> >> +      grub_printf_ (N_("warning: module %.63s has incorrect
> >> version: %.63s != %s\n"),
> >> +		    mod->name, modver, PACKAGE_VERSION);
> > 
> > I don't quite like this, but I could live with it. I mostly don't
> > like it because I don't want to get spammed with a lot of these
> > warning messages. But maybe this is the best of the bad set of
> > options.
> > 
> 
> I sent a V3 patch at 
> https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00280.html ,
> in which can disable this warning at build time, however I personally
> don't like it.
> 
> I think preloading modules is a good solution for you. e.g. run
> `insmod foobar` before switching $root/$prefix. This also eliminate
> the possibility of GRUB crashing because of mismatched modules. For a 
> comprehensive list of modules, please see $GRUB_MODULES in 
> https://salsa.debian.org/grub-team/grub/-/blob/master/debian/build-efi-images
> 
> If you think this solution is good to you, I want to drop V3 and
> submit a improved V2 as V4, because it's cleaner.

I don't like that because it requires a priori knowledge of what
modules are being loaded in the sourced config file. However, I do
already preload some modules. Perhaps out of scope for this
patch, but I've been thinking about have a variable modules_prefix,
which is used only to load modules, or some way of decoupling the
module load path from $root. Then I can set that and not worry about how
$root is changed in the script.

> > One thing to note is I believe that this will take GRUB out
> > of graphical mode and put it into text mode. This doesn't affect me
> > (right now) though.
> > 
> 
> I tested on i386-pc and x86_64-efi and there is no such behavior.

Your test was with loading a mismatched module, where the warning is
triggered?

> > Another thing is that, for the use case of loading a grub.cfg from a
> > different GRUB installation, this message from version mismatched
> > modules loaded in the sourcing of the script will be displayed for a
> > fraction of a second until the menu from the sourced grub.cfg is
> > displayed. So it may not be helpful for the user.
> > 
> 
> What about adding a 100ms sleep when the warning is displayed? By the 
> way, this can also be workaround by preloading modules.

Is that long enough to make it readable? It would be nice if GRUB had
a log buffer for the debug log messages. Then it could be put in the
debug log and the user could see that there was a version mismatch.

Anyway, since its just a warning message an doesn't prevent the module
from loading (when not in lockdown), its not really worse than the
current state. Except for getting spammed, which isn't a huge deal. So I
can live with this implementation.

Glenn

> 
> > This isn't likely an issue for loopback.cfg because usually the
> > module loading is done implicitly and all the commands are
> > generally inside the menu entries. In this case, printing to the
> > screen seems like a good idea because directly after the module
> > loading the commands will run, which might crash GRUB. So if the
> > crash hangs the machine the user will see this message and have a
> > clue.
> >
> 
> Best Regards,
> Zhang Boyang
> 
> > Glenn
> > 

