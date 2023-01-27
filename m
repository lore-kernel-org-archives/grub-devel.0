Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pLWDR-0005yY-RZ
	for mharc-grub-devel@gnu.org; Fri, 27 Jan 2023 16:24:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pLWDP-0005yG-UF
 for grub-devel@gnu.org; Fri, 27 Jan 2023 16:24:55 -0500
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pLWDN-0008GK-Ox
 for grub-devel@gnu.org; Fri, 27 Jan 2023 16:24:55 -0500
Received: by mail-qv1-xf31.google.com with SMTP id k2so4751876qvd.12
 for <grub-devel@gnu.org>; Fri, 27 Jan 2023 13:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=y9FeaWWuaTdAxzlhruB+AcZnP+ouGtVATZhmKUKbWfI=;
 b=DRmx4kCnaNHUNsdBM4r8pLxxUxtBvBxj+un7JClXjrUSGuB0e7Fj1BHv6v4nZtEdGf
 ONVoRMyFqfT8Z9SAhRvmpU7YouT1hOrbeTC/rl8WDjF4cTQrak5VPpSgopub2BvBzI0V
 wU2x2Idh3o6GvbFS4vxXdGxZH+I+5My4IppL6yLQI/WSb+D05qqh7mGGHj3M/L5+oxSu
 CI5iTIbRxepGKaJQ56/mMg7gE6ia7KIU/JeOPQWCH9Z7mKoF9XoWNMl4s+FXdeUwJeQj
 JAqYAir04n6EoibDMMliaC2kdt6ix9YNKdpHENWdVBg6E4g/KJ3/HKk2eJD4s38I20Cp
 ZfYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=y9FeaWWuaTdAxzlhruB+AcZnP+ouGtVATZhmKUKbWfI=;
 b=5HmwhHKTBBuUtExNQOeJfA3eKp5KlfvCLJhcpmFinHEttGm/PDXq/NHKQ0Bm0y4Ahv
 Bg2nEO85L8jTulqvetaX9/1WymtlJWyuR2lZkJr/OOvrKK792HK6TWmIxSVubs4KvUIq
 vNdxwac1Ig5oDLHJTMj3AMF2Pg+J1c/dO3BOL7Xzkgf6SmLVqwQLmK3Ju31SORJ+lK9S
 Xupr8Hn4JIoAyipvCC5J49MdS7yiUDqsClKo0wheFb30tzgnZnfgKwyOvPTM3FK9B23t
 MW2YfB6K2tWPXP0B3+nxlxHnCg2ksqqgffHIygCjfL18eSMARfPrHKylihW+mvJB81u0
 /u8Q==
X-Gm-Message-State: AFqh2kox49OvGhvRmERpq5DvIXnDFzQWoSUKIdjPyjJ6hys75/fxpRw6
 4OKlL6/97wRYT1T3KlOOzeMEVw==
X-Google-Smtp-Source: AMrXdXtg2Mye3Bt/4rjh0vL+tNN7lXuIcu+utQr0tCgpaBTXA2vkqKV5wQJI+2pdrLL0aqpoi+j2Mg==
X-Received: by 2002:a05:6214:3006:b0:535:2256:a47f with SMTP id
 ke6-20020a056214300600b005352256a47fmr79130094qvb.49.1674854692002; 
 Fri, 27 Jan 2023 13:24:52 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 l25-20020a37f519000000b006bb82221013sm3598005qkk.0.2023.01.27.13.24.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 27 Jan 2023 13:24:51 -0800 (PST)
Date: Fri, 27 Jan 2023 15:24:42 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, lidong.chen@oracle.com, fengtao40@huawei.com,
 yanan@huawei.com, daniel.kiper@oracle.com, lichenca2005@gmail.com
Subject: Re: [PATCH v3 0/5] fs/iso9660: Fix out-of-bounds read
Message-ID: <20230127152442.7edf7af9@crass-HP-ZBook-15-G2>
In-Reply-To: <25439393643726147911@scdbackup.webframe.org>
References: <20230126160557.04885985@crass-HP-ZBook-15-G2>
 <25439393643726147911@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf31.google.com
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
X-List-Received-Date: Fri, 27 Jan 2023 21:24:56 -0000

On Fri, 27 Jan 2023 11:56:50 +0100
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
> 
> i wrote:
> > > So it would be better to add one or two canned images:
> > >   897 bytes of http://scdbackup.webframe.org/ce_loop.iso.gz
> > >   904 bytes of http://scdbackup.webframe.org/ce_loop2.iso.gz
> 
> Glenn Washburn wrote:
> > These are small, I'm good with adding these images to the
> > repository.
> 
> After the fixes about CE, one of them would suffice.
> ce_loop.iso is the easier hack and thus more probable to be created
> by some hoaxer. It does not loop endlessly with GRUB before the fixes.
> ce_loop2.iso loops endlessly already with the older GRUB versions.

I'm not sure I completely understand. Why does only one suffice? It
sounds like they test different code paths. Is it possible that there
is a future code regression such that one iso succeeds and the other
fails? Doing both isn't a problem for me.

> 
> 
> > > I would want to run
> > >   gunzip <ce_loop.iso.gz >ce_loop.iso
> > >   run_grubfstest ls /
> > > in the neighborhood of the xorriso runs and then bail out
> > > immediately.
> 
> > Why do you want to bail out at this point? I think what the case
> > statements should look like is:
> >
> >                    x"iso9660_ce_loop")
> >                        gunzip <"@srcdir@"/tests/ce_loop.iso.gz
> > >"${FSIMAGEP}0.img" ;;
> 
> The hoax ISOs do not contain the files which the further tests in
> grub-fs-tester obviously expect. Like:
> 
>             if [ x$NOHARDLINK != xy ]; then
>                 if run_grubfstest cmp "$GRUBDIR/$BASEHARD"
> "$MNTPOINTRO/$OSDIR/$BASEFILE"  ; then
> 
> So i thought that a single test should be done immediately after
> unpacking the iso.gz and then all other tests should be skipped.
> 
> 
> > You were talking about the test endlessly looping above, since these
> > are native tests we'd put a timeout in the wrapper script that calls
> > grub-fs-tester. That would look like adding the following line to
> > the end of tests/iso9660_test.in:
> > timeout -s KILL "3600" "@builddir@/grub-fs-tester" iso9660_ce_loop
> 
> I was not aware of the timeout command.
> 
> 
> > A better timeout value could probably be selected. It should be as
> > short as possible, but also accounting for the fact that the tests
> > may be run on slower machines or in virtual machines.
> 
> I think 60 seconds of timeout should suffice for 100000 loop cycles
> in C with a function call and repeated reading of the same disk block.
> If this lasts longer than a minute, then we should reduce the limit of
> 100,000 loop hops.
> 
> After applying Lidong Chen's patches i get on a 4 GHz Xeon with nvme
> disk:
> 
>   $ time ./grub-fstest /u/test/ce_loop.iso ls /
> 
>   real    0m0.086s
>   ...
>   $ time ./grub-fstest /u/test/ce_loop2.iso ls /
> 
>   real    0m0.088s
>   ...
> 
> Regrettably there is no error message to see.
> But the fact that grub-fstest neither loops endlessly nor shows a file
> named "x" indicates that our intention is fulfilled by the patches.

Ok, so there should be no output on success then for both ce_loop and
ce_loop2, correct? (for "grub-fstest <iso> ls /" )

Glenn

> 
> 
> > I see some other modifications that I'd like to
> > make to grub-fs-tester, so I could make the changes to add this as
> > well with your guidance.
> 
> I would be happy if you create the new test.
> The only guidance i can offer are the download addresses and the
> SHA256s:
> 
>   http://scdbackup.webframe.org/ce_loop.iso.gz
>   d86b73b0cc260968f50c30a5207b798f5fc2396233aee5eb3cedf9cef069f3c2
> 
>   http://scdbackup.webframe.org/ce_loop2.iso.gz
>   a6bde0c1562de8959d783bca0a79ad750da2bc129bdea2362b4a7c3e83426b2c
> 
> If only one of them shall be tested, then i propose ce_loop2.iso .
> 
> 
> Have a nice day :)
> 
> Thomas
> 

