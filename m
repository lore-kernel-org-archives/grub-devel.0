Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kUwrq-00071j-E5
	for mharc-grub-devel@gnu.org; Tue, 20 Oct 2020 15:00:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33170)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1kUwrk-0006xd-Cu
 for grub-devel@gnu.org; Tue, 20 Oct 2020 15:00:13 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:42467)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_CBC_SHA1:128)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1kUwrg-0004nx-Gt
 for grub-devel@gnu.org; Tue, 20 Oct 2020 15:00:11 -0400
Received: from mail-wr1-f71.google.com ([209.85.221.71])
 by youngberry.canonical.com with esmtps
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <julian.klode@canonical.com>) id 1kUwrd-0000ts-EC
 for grub-devel@gnu.org; Tue, 20 Oct 2020 19:00:05 +0000
Received: by mail-wr1-f71.google.com with SMTP id h8so1182559wrt.9
 for <grub-devel@gnu.org>; Tue, 20 Oct 2020 12:00:05 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id
 :accept-language:references:mime-version:content-disposition
 :in-reply-to;
 bh=7RCzmFlHC5aRXiIhKlA8mdbb0+DQ6agiMlCFcCSdVxk=;
 b=Fd9IE2NgaUuz/+za4JRAz6oYixNHmr14YTMrsUhKNjuR3i5Q3RimSVTqVB4Eliveil
 GQuhXH++1aV8HoxJ4kR/W6OrdZx6PcoRWe30CXdMOrkWieLfY2tRO2JWy2JdM1ncJ43f
 7Wcs8w7lO87izUP7khRZsvid73me3ARO2m/IvSFiAUQntApteJSW1lbgMpstGlYDVE2b
 a1reo13ez9c+LXD+0LIIfxkGuJOsZKiReDoMZliW2mf624voEyks62BoPK4CitroPBLn
 4Wq6WsMiJ/RkQz8pQZtEbWmryXpeQct2Fah5zts+4Aq5/AQcO3P9GHFdSK+ajPbLNiy5
 ZEBQ==
X-Gm-Message-State: AOAM531w0HFt+QbHf/XKrdmuVdpksQShQ1I60MBzjnAvnTSJHRcGjldm
 2YbQVvs5+eBFBtCgDc9OPVhbemQaqGSSieVcGxlfjXi8RLHTtQEN7SkiACUUWJ+76YG6bstHHtQ
 L8VqrNX6Phs2cr+G5BUU/fyWjocfw
X-Received: by 2002:adf:e38e:: with SMTP id e14mr5135255wrm.168.1603220404642; 
 Tue, 20 Oct 2020 12:00:04 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJyMerVsXcNot2BbQk5IOLmg870GooZK68woCXALkyFLdDmJ1Tub9OvZrynTSa4sclpA7lnYDQ==
X-Received: by 2002:adf:e38e:: with SMTP id e14mr5135237wrm.168.1603220404363; 
 Tue, 20 Oct 2020 12:00:04 -0700 (PDT)
Received: from jak-t480s ([2a02:908:2814:7e40:c7:11fb:cbbe:68cf])
 by smtp.gmail.com with ESMTPSA id f6sm4216930wru.50.2020.10.20.12.00.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 20 Oct 2020 12:00:03 -0700 (PDT)
Date: Tue, 20 Oct 2020 21:00:02 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: The dtard <pete@akeo.ie>
Cc: Development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB 2.06 release
Message-ID: <20201020190002.24mlo6bt5fiu5q5b@jak-t480s>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20200219150138.sq76t2oyed6xa62y@tomti.i.net-space.pl>
 <20200303172603.2dm67gmy7ga7hj6k@tomti.i.net-space.pl>
 <20200311104735.3kzh5pqtln5h5dxq@tomti.i.net-space.pl>
 <20200316164129.vd2ujvqim3bcnzjt@tomti.i.net-space.pl>
 <20200422102440.jtb2qmvw7zt6t42n@tomti.i.net-space.pl>
 <20200529120729.4qa7bonugkkuannp@tomti.i.net-space.pl>
 <20200729174643.mlv6ip6jcf4bpcde@tomti.i.net-space.pl>
 <1b09ca4d-af2a-ffc3-21e5-cf5ea21d8138@akeo.ie>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1b09ca4d-af2a-ffc3-21e5-cf5ea21d8138@akeo.ie>
Received-SPF: none client-ip=91.189.89.112;
 envelope-from=julian.klode@canonical.com; helo=youngberry.canonical.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/20 15:00:05
X-ACL-Warn: Detected OS   = Linux 3.1-3.10
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 20 Oct 2020 19:00:14 -0000

On Mon, Oct 19, 2020 at 05:30:41PM +0100, Pete Batard wrote:
> Hi Daniel,
> 
> On 2020.07.29 18:46, Daniel Kiper wrote:
> > I think this link [1] will explain my long absence... Sorry about that.
> > 
> > I am going to go back to GRUB work next week. I will triage all the patches
> > and take all (obvious) fixes. Then I will release rc1 ASAP... All new features
> > will be taken after 2.06 release.
> > 
> > Daniel
> > 
> > [1] https://lists.gnu.org/archive/html/grub-devel/2020-07/msg00034.html
> 
> Just wanted to mention that the 2.06 release (btw, is GRUB jumping straight
> from 2.04 [1] to 2.06 then?) delay with the BootHole fixes is starting to
> create some issues as folks (e.g. Rescuezilla) have started to take upon
> themselves to cherry pick from the BootHole patches and apply them to things
> like GRUB 2.02, instead of simply upgrading to a new official release, that
> would include these fixes.

That's a misunderstanding, nobody would upgrade existing OS to 2.06, you
can't just upgrade the entire bootloader in a stable OS. You'd only
upgrade the latest in-development version and cherry-pick fixes to old
releases.

> 
> This has the consequence of actually breaking BIOS boot for ISO -> USB
> conversion utilities like Rufus (disclaimer: I am the author of Rufus),
> since we need to provide a matching core.img during conversion, that doesn't
> exist on the ISO, and obvioulsy the one we provide which was compiled around
> the time of release does not include the BootHole fixes, and will therefore
> typically fail with "symbol 'grub_calloc' not found".

I don't understand. Just compile a new one with the cherry-picks? Sounds
weird though, you need to keep core.img around for every possible ISO
you want to build against?


-- 
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

