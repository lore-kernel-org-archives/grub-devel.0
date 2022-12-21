Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p82sm-00036V-Lr
	for mharc-grub-devel@gnu.org; Wed, 21 Dec 2022 12:27:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p82si-00035w-Lf
 for grub-devel@gnu.org; Wed, 21 Dec 2022 12:27:54 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p82sg-0005Jt-AI
 for grub-devel@gnu.org; Wed, 21 Dec 2022 12:27:52 -0500
Received: by mail-pg1-x52b.google.com with SMTP id v3so10842747pgh.4
 for <grub-devel@gnu.org>; Wed, 21 Dec 2022 09:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=CUE70mhZWHyqLLg1BOVKuMWlIiJI61+WtRFoaRSolTk=;
 b=jTegaon/adlybcJQ72bURJPakSo5cBEpR6lhajjqUNF0Ebki0QtzCTxFjZWsbL6OHt
 IQzqFWq7Hb8AFvICW1qosYzRFhNr7JPbBJ+E4pj8CG4OkhkzFVBZS8v8HetS1koKcEsZ
 RVNMw8+K72Q7gav9yOuB7PmvkeifCeQM/g2/KVYwDDaztk0txsEPMkHxnOswxLz6bB03
 5UjmF2Za2E4CEbeJTzXr2trvNweGIdrSvME+QhyD4AkQShrotElP1oinHlX9QrvlWbTg
 +g6ZyPyPQ1pTWRyEzi5coeBbBJ6X5L2LwP/Ih0lcGMJqK9d7sSmjDEN/gsSY6sgmcrDj
 cO1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=CUE70mhZWHyqLLg1BOVKuMWlIiJI61+WtRFoaRSolTk=;
 b=gJOILbYC25zO9gHDcIHKOHmA16muGTTnnfgFiRfACy8VsyvaZaVjpIj4SWVAdQO1IY
 9IhCuVpb6ha4seRCn2rgDIsU/64xKZXKkWbkNFb3beUGszhL91urz6aJ0loIPUQPY2nA
 4NSwjJ8/bE1tnSLG+CoZf4DhRWv9fWmRf0NLP43WmD0gl4YIu4zyipRuX6PoxoJpM2nt
 smCVR7d4XRtH3WctSZrlVOJurtBXFYGEMwRDD6ui/U9vj4xWFJmeY80T8GSbnX+3NSEF
 BaKc9+MfSdcEQRK6uW6MUnwZ/fg7AT5jQqLEe4Fj6OgHexduyDil72T94H3zaA4Nqgpe
 WEbw==
X-Gm-Message-State: AFqh2kqU94Vb4bQgmwY+QaPLmCPesZwdhOzZjKKEvMqDDmff4GuDdIeb
 EAVA/R0o47/81y8YLCbDjdcsLA==
X-Google-Smtp-Source: AMrXdXuaLi/GPNZ0FcZLOMAKX9DkYY2MNv/B1XAuaWJ0zyf5SBusn5LrW70CE0uBI5thFJ/z5cqKCw==
X-Received: by 2002:a62:15d0:0:b0:56d:370f:1dc3 with SMTP id
 199-20020a6215d0000000b0056d370f1dc3mr17941102pfv.9.1671643668552; 
 Wed, 21 Dec 2022 09:27:48 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([204.13.164.84])
 by smtp.gmail.com with ESMTPSA id
 q9-20020aa78429000000b0057716769289sm10848451pfn.196.2022.12.21.09.27.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 21 Dec 2022 09:27:48 -0800 (PST)
Date: Wed, 21 Dec 2022 11:27:39 -0600
From: Glenn Washburn <development@efficientek.com>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>, Pete Batard <pete@akeo.ie>, Robbie Harwood
 <rharwood@redhat.com>
Subject: Re: [RFC PATCH] kern/dl: Add module version check
Message-ID: <20221221112739.0d2f7a6e@crass-HP-ZBook-15-G2>
In-Reply-To: <8db3949b-5840-3b1d-fc21-af149705cad9@gmail.com>
References: <20221219153329.154238-1-zhangboyang.id@gmail.com>
 <20221220130422.759c3ba1@crass-HP-ZBook-15-G2>
 <8db3949b-5840-3b1d-fc21-af149705cad9@gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=development@efficientek.com; helo=mail-pg1-x52b.google.com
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
X-List-Received-Date: Wed, 21 Dec 2022 17:27:54 -0000

On Wed, 21 Dec 2022 16:07:27 +0800
Zhang Boyang <zhangboyang.id@gmail.com> wrote:

> Hi,
> 
> On 2022/12/21 03:04, Glenn Washburn wrote:
> > On Mon, 19 Dec 2022 23:33:29 +0800
> > Zhang Boyang <zhangboyang.id@gmail.com> wrote:
> > 
> >> This patch add version information to GRUB modules. Specifically,
> >> PACKAGE_VERSION is embedded as null-terminated string in .modver
> >> section. This string is checked at module loading time. That module
> >> will be rejected if mismatch is found. This will prevent loading
> >> modules from different versions of GRUB.
> >>
> >> It should be pointed out that the version string is only consisted
> >> of PACKAGE_VERSION. Any difference not reflected in
> >> PACKAGE_VERSION is not noticed by version check (e.g. configure
> >> options).
> > 
> > Is this solving a real world problem? I've been loading modules from
> > other GRUB versions for years and have yet to notice an issue.
> > Though, I do see where issues could occur.
> > 
> 
> The main purpose is to implement truly loadable modules in secure
> boot environment (please see my reply to Robbie for details, 
> https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00228.html
> ). But I did encountered strange crashes with mismatched modules,
> when using stock debian grub modules with latest git grub, on both
> UEFI and BIOS. If you are interested, here are reproducible steps:
> 
> 1) Please install a fresh Debian (without GUI) into a virtual machine 
> from debian-11.6.0-amd64-netinst.iso (Secure boot need to be disabled
> if using UEFI)
> 
> 2) Build latest GRUB from git using these commands
> sudo apt update
> sudo apt install build-essential git
> sudo apt build-dep grub2
> git clone https://git.savannah.gnu.org/git/grub.git
> cd grub
> ./bootstrap
> ./configure --prefix=/usr/local --with-platform=efi  # or 
> --with-platform=pc if using BIOS
> make -j2
> sudo make install
> 
> 3) Backup stock debian GRUB modules
> sudo mv /boot/grub/x86_64-efi /boot/grub/x86_64-efi.debian  # replace 
> x86_64-efi with i386-pc if using BIOS, the same below
> 
> 4) Install our build
> sudo /usr/local/sbin/grub-install  # add /dev/sda or similar if using
> BIOS
> 
> 5) Replace modules with stock modules
> sudo mv /boot/grub/x86_64-efi /boot/grub/x86_64-efi.mybuild
> sudo mv /boot/grub/x86_64-efi.debian /boot/grub/x86_64-efi
> 
> 6) Reboot. GRUB should crash with messages like this:
> Loading Linux 5.10.0-20-amd64 ...
> 452: out of range pointer: 0x3ff8da10
> 
> Aborted. Press any key to exit.
> 
> 
> I ran `git bisect` and it reports this problem is introduced by 
> 052e6068be62 ("mm: When adding a region, merge with region after as
> well as before"). This commit changed the layout of `struct
> grub_mm_region`, which is both used in main program and
> "relocator.mod", so the module will read the wrong field and crashes
> GRUB.

Yeah, I'm not surprised due to these recent changes. For the last
decade GRUB hasn't had such major changes to the core. So maybe this is
a good time to add a patch like this.

> > There are two use cases that I understand this patch to potentially
> > break, which I think should continue to be supported. The first use
> > case is using isos which support the semi-standard loopback.cfg[1].
> > The vast majority, if not all, of the uses of the loopback.cfg for
> > loopback mounted isos (eg. autoiso.cfg and isodetect.cfg) will
> > create menu entries where $root is set to the loopbacked iso file
> > and then the loopback.cfg is run. This patch could cause these
> > created menu entries to be broken if the modules needed for the
> > commands in the loopback.cfg have not been loaded ahead of time.
> > This is because the $root is now pointing to the iso device and,
> > assuming $prefix has no device component (usually the case), then
> > modules will be attempted to be loaded from the iso, not from the
> > running grub install.
> > 
> > The other use case, which I use to boot my system, is having one
> > GRUB install load the grub.cfg of another GRUB install. Similar to
> > the first use case, the issue is that $root changed from the device
> > of the running GRUB to the device where the grub.cfg to be loaded
> > is located. So module loading, again, will attempted for modules
> > that are not for the running GRUB.
> > 
> 
> There seems no API/ABI compatibility guarantees in GRUB. So I don't 
> think it is a good idea to mix different versions of main program and 
> modules, and it should be consider unsupported (although it works in 
> most situations). It is possible to avoid this by preloading modules 
> before changing $root and/or $prefix (insmod will be no-op if given 
> module name is already exists).

Yep, I agree about the support. I do think behavior that has been
working, even unofficially, for many years, should be have weight to it
when considering changes that will break that behavior.

> > I'm not opposed in principle to adding a module version check, if
> > these issues can be resolved/mitigated. At a minimum it should be
> > easy to disable at build time (ie. a configure option to disable),
> > and perhaps even having it disabled by default for a release cycle.
> > Another, more flexible solution is to allow it to be enabled at
> > runtime through a special variable check (eg. grub_module_check=1).
> > 
> 
> Since this check is mainly designed for secure boot environments, I 
> think the best way to revise this patch is to only enforce this check
> if grub is in lockdown mode (e.g. secure boot enabled). If not in
> lockdown mode, emit a warning but still load such mismatched module.
> Would you mind this solution (a ugly warning will be displayed if
> mismatched module is loaded) ?

This is mostly okay by me. I'll respond more on the v2 patch.

Glenn

> 
> Best Regards,
> Zhang Boyang
> 
> > Glenn
> > 
> > [1] https://www.supergrubdisk.org/wiki/Loopback.cfg

