Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mVSnM-0005Sn-HZ
	for mharc-grub-devel@gnu.org; Wed, 29 Sep 2021 02:10:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59852)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mVSnI-0005Rf-6j
 for Grub-devel@gnu.org; Wed, 29 Sep 2021 02:10:16 -0400
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033]:46977)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1mVSnF-0006GQ-JC
 for Grub-devel@gnu.org; Wed, 29 Sep 2021 02:10:15 -0400
Received: by mail-pj1-x1033.google.com with SMTP id
 lb1-20020a17090b4a4100b001993f863df2so1037331pjb.5
 for <Grub-devel@gnu.org>; Tue, 28 Sep 2021 23:10:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:in-reply-to:references:date:message-id
 :mime-version; bh=HeFALDmLRqLdf6DO7VE+A0PqbEa69EvicgzLCuW8C8U=;
 b=dQHbE+QUMVJzwEGSnxsUs++cydupOWOd1nXnEQMTRlmtFXLlMeoblHeryRFVdn12vP
 ++Oa7TQ3yjYkqLVZ4RgSvVqLhNnlMoQLr80DY5vjYK3JACRmbcC44YmKgelj6KJMu2iV
 A9pnNSY60/GI4nz7cANAlHD/FT8l6RZhNXR1k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=HeFALDmLRqLdf6DO7VE+A0PqbEa69EvicgzLCuW8C8U=;
 b=tTuHYSSfx45wgeWWsK7bWZ6IvvVqOsb+ZHt9UUIkOKnHkhbR5U8219jLpuX9OfOsQk
 pCcaOSJJ/2czfg2mnEsT6D+4rIf2F/Awngk4VDusVk1GGX0VJtslmWAYmYSVGDfpM0Ea
 FgpuJ/JESOaeD+JJFaFwRzR5BDG3pPIjFrTo25lIWkk0GLJd1SIzMZcbPK61wX3FVyOy
 Y0MHIMbB7tF89Jqgwz5QiZHK4n2rKfYU0rhW34LEp8GeubuGx3lqtYXmtfwMmlooL2yY
 vaPOauTdWqjBF8+L86bVW6sZb4W83KbIm/8JcF6khGCyN/495wJYckocBVChuU2LDVVY
 aLxQ==
X-Gm-Message-State: AOAM533AHyt30X3PEdtXKXwKux/prY3uSxZxgsG61sNkag06+RNTvmc6
 +DKlNV1sbNSPBshoFPVi89gCFw==
X-Google-Smtp-Source: ABdhPJxqWbSgSbiRRi+SzpPZDPeOrbBXcf7AtcR/GTej90LhOvOsPLIyBs6vpY6msNRy1GV/2i0dpA==
X-Received: by 2002:a17:90a:e003:: with SMTP id
 u3mr4499829pjy.137.1632895807747; 
 Tue, 28 Sep 2021 23:10:07 -0700 (PDT)
Received: from localhost ([2001:4479:e200:df00:d5fe:1184:e72f:2c2a])
 by smtp.gmail.com with ESMTPSA id m20sm1271138pgc.25.2021.09.28.23.10.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 28 Sep 2021 23:10:07 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: The development of GNU GRUB <grub-devel@gnu.org>, Grub-devel@gnu.org,
 "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
Cc: Qu Wenruo <wqu@suse.com>
Subject: Re: About the code style requirement
In-Reply-To: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
Date: Wed, 29 Sep 2021 16:10:04 +1000
Message-ID: <87ee976hfn.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=dja@axtens.net; helo=mail-pj1-x1033.google.com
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
X-List-Received-Date: Wed, 29 Sep 2021 06:10:16 -0000

Qu Wenruo via Grub-devel <grub-devel@gnu.org> writes:

> Hi,
>
> I'm recently considering to cross-port btrfs-progs/U-boot btrfs code to 
> GRUB, so that we can have more unified code base, with more features 
> (and of-course bug fixes)
>
> But the first blockage I'm hitting is the code style.
>
> It looks like GRUB is using its own code style which is not found in 
> kernel/btrfs-progs/U-boot.
>
> But I didn't find where the code style doc is, so is it a hard 
> requirement to follow the existing style even we're cross-porting most 
> code unmodified from other projects?

It's largely based on the GNU coding style. The `indent` program can do
most of the work for you.

Certain parts of grub that are imported more-or-less unmodified do
follow their own style, e.g. grub-core/lib/json/jsmn.h

I'm not a maintainer so I can't tell you how hard the style requirement
is.

Kind regards,
Daniel

> Thanks,
> Qu
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

