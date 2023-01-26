Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pLANt-0007oB-4J
	for mharc-grub-devel@gnu.org; Thu, 26 Jan 2023 17:06:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pLANq-0007nq-60
 for grub-devel@gnu.org; Thu, 26 Jan 2023 17:06:14 -0500
Received: from mail-yb1-xb2a.google.com ([2607:f8b0:4864:20::b2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pLANn-00085H-92
 for grub-devel@gnu.org; Thu, 26 Jan 2023 17:06:13 -0500
Received: by mail-yb1-xb2a.google.com with SMTP id d132so3830718ybb.5
 for <grub-devel@gnu.org>; Thu, 26 Jan 2023 14:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=BUh8mfOvRDPnfLPU8F5xFmEts8HcfViYx2ccP8q2/no=;
 b=7BJvlnBNvsea+M2Ugv53reB2+PGdeigLQ3py9S2WKKzs15kxZOU5iXoFNMRj8/nEQg
 vLRSNpyp50OyUORLKK+fwqRmYe3dOxyIdBeXv+3y3jEwBigrnCctAIEqTcWjGOSMj7Mz
 qhE2Mfxe+C4JVQz8wVkn+3meyI6JDLF0zcEsKpJ2hgyFJdHAxnby8v/WgpF8MOHDgCbu
 dstgtYyvxESuT/sV+9G4bW89UvIYvnPIIKjAem3qRtA5F/LGQB3JwvVmE/ufKLmsJNSu
 92RD9xXxnO6IOfPeT8Js9GNpPI9YxC0rUErG05X0h1YcHpuzTwWTmwUH7XHUjEaCK4Lh
 mTSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=BUh8mfOvRDPnfLPU8F5xFmEts8HcfViYx2ccP8q2/no=;
 b=dvCaUcSmZbAWhpCz9QJbo7MxavxmbP7jc74AdRGq+s86iNwsBWskvx9bo4OTaWo3cq
 Jsnh1XMBwmv41LStcvTAj2wxrgwdxgBBoBQn9v55HTmQWGXb8QSHlL1IwnPJwj5JnnUx
 GiTmkxgxrhD2VoZMG7T/GlgF9FzCVKWfu3hFbf5lB63zhT9ZBxHzZGdGt8xSsItLNNSH
 f7+C8dXnrwGYvU726NXnKV3pjvFo+YV88RgnaHPTpyfFVG5qaJkwg2XBLpRYQaPFdlg8
 dqHuN2rC1p0k/6/dBZkjC1eoh6INGYPwllfBp+O9fYQOr/FGz/+5o/R3u49/7Kf3hxKl
 +3aw==
X-Gm-Message-State: AO0yUKWGLF0WyctLJNfr2q4zIu4UQW/qj+708+9k+L++pNq1+Z6FtR/N
 3AevsT9+5wVZdaIF4Y8E9oFY9L6DwlPScm52
X-Google-Smtp-Source: AK7set/430wJlfNMEJ8jy5psPamTLriC93CfWIW2QXjadtsgxywj+nSCUNde0WIdRBNpypOd0fz0WA==
X-Received: by 2002:a25:ced1:0:b0:80b:838a:4fc3 with SMTP id
 x200-20020a25ced1000000b0080b838a4fc3mr7239872ybe.33.1674770769907; 
 Thu, 26 Jan 2023 14:06:09 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 dy31-20020a05620a60df00b0070531c5d655sm1666095qkb.90.2023.01.26.14.06.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Jan 2023 14:06:09 -0800 (PST)
Date: Thu, 26 Jan 2023 16:05:57 -0600
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org, lidong.chen@oracle.com, fengtao40@huawei.com,
 yanan@huawei.com, daniel.kiper@oracle.com, lichenca2005@gmail.com
Subject: Re: [PATCH v3 0/5] fs/iso9660: Fix out-of-bounds read
Message-ID: <20230126160557.04885985@crass-HP-ZBook-15-G2>
In-Reply-To: <7405393520348946132@scdbackup.webframe.org>
References: <Y9FiQYVVJ1VEMve6@tomti.i.net-space.pl>
 <7405393520348946132@scdbackup.webframe.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::b2a;
 envelope-from=development@efficientek.com; helo=mail-yb1-xb2a.google.com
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
X-List-Received-Date: Thu, 26 Jan 2023 22:06:14 -0000

On Wed, 25 Jan 2023 21:24:00 +0100
"Thomas Schmitt" <scdbackup@gmx.net> wrote:

> Hi,
> 
> Daniel Kiper wrote:
> > Thomas, it would be nice if you could add the broken ISOs images
> > which you used for tests to the tests in the GRUB. If you do that
> > please CC Glenn.
> 
> Is it wise to have a test which will loop endlessly in case of
> failure ? Is there a way to let a test time out ?

If the test is a non-native one, ie. uses QEMU, there is a timeout, so
it would be fine. For native tests we'd want to write the test to be
stopped and fail after a certain amount of time.

> 
> Whatever:
> 
> After poking in my memory and GRUB's tests directory i came to
> tests/util/grub-fs-tester.in which produces its ISOs as needed.
> It could be appropriate to create one or both CE loop ISOs there.
> But this might become a problem in the future, because the
> post-production hacks depend on correct byte addresses in the ISO
> image.
> 
> So it would be better to add one or two canned images:
>   897 bytes of http://scdbackup.webframe.org/ce_loop.iso.gz
>   904 bytes of http://scdbackup.webframe.org/ce_loop2.iso.gz

These are small, I'm good with adding these images to the repository.

> 
> Next problem is that these images do not go well with the other tests
> in grub-fs-tester.in. I would want to run
> 
>   gunzip <ce_loop.iso.gz >ce_loop.iso
>   run_grubfstest ls /
> 
> in the neighborhood of the xorriso runs and then bail out immediately.
> But i don't yet fully understand what the for-loops around the xorriso
> runs mean:
> 
>   for LOGSECSIZE in $(range "$MINLOGSECSIZE" "$MAXLOGSECSIZE" 1); do
>       ...
>       for BLKSIZE in $blksizes; do
>           ...
>           for NDEVICES in $(range "$MINDEVICES" "$MAXDEVICES" 1); do
>                   ...
>                   x"ziso9660")
>                       FSUUID=$(date -u +%Y-%m-%d-%H-%M-%S-00);
>                       xorriso ...
> 
> So how to bail out properly at this point after e.g.
> 
>                   x"iso9660_ce_loop")
>                       gunzip <ce_loop.iso.gz >ce_loop.iso
>                       run_grubfstest ls /
> 
> ?

I'm not sure I completely understand the question. The grub-fs-tester
script runs a series of tests for various filesystems varying the block
size, sector size and number of devices. In this case ISO, that I'm
aware of, is not a multidevice filesystem/block device (unlike LVM, ZFS
or BTRFS). So I believe it would have MAXDEVICES == MINDEVICES == 1, which is default. For the *iso9660*, those 3 nested loops above only have one iteration each, so you can effectively ignore them.

Why do you want to bail out at this point? I think what the case
statements should look like is:

                   x"iso9660_ce_loop")
                       gunzip <"@srcdir@"/tests/ce_loop.iso.gz >"${FSIMAGEP}0.img" ;;

Then need to add "iso9660_ce_loop" to all the tests that it should be in, which I'm guessing would be the same ones that ziso9660 is in. Also I'd rather have @srcdir@ be $srcdir and have 'srcdir = "@srcdir@"' near the beginning of the script.

You were talking about the test endlessly looping above, since these
are native tests we'd put a timeout in the wrapper script that calls
grub-fs-tester. That would look like adding the following line to the end of tests/iso9660_test.in:

timeout -s KILL "3600" "@builddir@/grub-fs-tester" iso9660_ce_loop

A better timeout value could probably be selected. It should be as short as possible, but also accounting for the fact that the tests may be run on slower machines or in virtual machines. Maybe see how long the test takes to successfully run on your machine and double that for the timeout value.

> And why do the ls tests in grub-fs-tester.in look like
>    run_grubfstest ls -- -la
> which i cannot decipher by help of the options[]-list in
> grub-fstest.c ?

IIRC, every "command" for grub-fstest, which is the first arg to grub-fstest, can interpret its args differently. In the case of the ls command, GRUB's ls command is executed natively and provided as an argument list all args after the '--'. So the above is like running "ls -la" in grub, but for the architecture of the build machine, not the target machine.

> 
> I CC Glenn Washburn already now, in the hope that he can point me to
> examples or states that these ISOs should not become part of the
> tests. (Crossing fingers for the latter case ... ;-)

I'm generally for more tests, especially since you've got some corner cases that we've broken on before. I see some other modifications that I'd like to make to grub-fs-tester, so I could make the changes to add this as well with your guidance. Or if the above info is enough for you to get the tests running, send a patch to the list and I'll review it.

Glenn

