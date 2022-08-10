Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oLwWb-0001NL-Lw
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2022 20:58:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60234)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <calvin.ngei@gmail.com>)
 id 1oLubd-0006ju-6R
 for grub-devel@gnu.org; Wed, 10 Aug 2022 18:55:17 -0400
Received: from mail-vs1-xe30.google.com ([2607:f8b0:4864:20::e30]:43003)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <calvin.ngei@gmail.com>)
 id 1oLuba-0003Qd-1k
 for grub-devel@gnu.org; Wed, 10 Aug 2022 18:55:15 -0400
Received: by mail-vs1-xe30.google.com with SMTP id b124so16637862vsc.9
 for <grub-devel@gnu.org>; Wed, 10 Aug 2022 15:55:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:mime-version:from:to:cc;
 bh=ROpBqMWLSj9nG3P8Oa2WoUue9wOWNCYT7FjJUOH5L6Y=;
 b=gaCyH36Q0+ALAUG8vkAIwUpMcQcpIhLEYA4Em52xmtnEIZTa+7FzQT5PQZMDTYhlbZ
 fVnQ8RY4rd8OgJLoKBhJafUTv+R1YcLzRzB59mg/g4BCXPS8YlWzkk6HlohmLyt/Qa3H
 rcS+4NEHLbb9tbovROGdNB+mOQCaWZ6pZELmeFDwdH6rbIeaxkdVhhzpq2N50nvIdIVt
 JWw0T6++NEZFoerHotbv1Lb0LrUnMRAct//J+vMOEcl1eU9dpYWLbunbbYg5w1ON6WLZ
 6K4saMijhK/HcKhVyjf2/1r0/xRRoGgjDlUlgKVqU/f9UTK9pZ6nJWNfnFp5HaDFEvcC
 ehtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc;
 bh=ROpBqMWLSj9nG3P8Oa2WoUue9wOWNCYT7FjJUOH5L6Y=;
 b=cd+bcEdeyuwIqYY6pXqUzkk1rPNBtX5uDouyv0vk80S8zDH7CJkNoSFVpnRSDVcUkl
 LwFRy4+p8fHpFfPpRKXGmqDis8rzieKvYGcdMSQXh0rZW2pVJt1uzeSMMrfypH95fze7
 Z14z/4bO3TJmSqFkOoKlwrdYX2zx5DyjUsAkVXs4EA7ymAphE2vPc9Th5hkx+xLiGGtY
 BpbwjRfZWJKYAbKDftYxzf0HgFENSC4Htz7XwHltHXE52w1Ohoim9TW/EccLCNa0uzh0
 z+fxQ/PiUYM4JLsoFBQKtOdI3MyFLKPU8gdShun+s2t1JYxzV6CNRwmPMXCCzgdNhA9X
 kO2w==
X-Gm-Message-State: ACgBeo3qzNKW6wQQradBHsGdUuIcyW0NtJbSAzsNdx78/J3wsY0iPAGK
 fjrRDjkd3/OJ+loh1NtTR6nUj0Ni1lGT0eQRho5MQ6soVl6ywKCW
X-Google-Smtp-Source: AA6agR5cI1Fng9LJWUnSkm0V/it+223Tgnt9Y2/Kd09xlU9pX1hLhDqHN7ZLTWPKG53tKK1tu2A5Rr202hPuNECIfiY=
X-Received: by 2002:a05:6102:300f:b0:383:c534:a3f2 with SMTP id
 s15-20020a056102300f00b00383c534a3f2mr12578700vsa.60.1660172111153; Wed, 10
 Aug 2022 15:55:11 -0700 (PDT)
MIME-Version: 1.0
From: Calvin Ngei <calvin.ngei@gmail.com>
Date: Thu, 11 Aug 2022 06:55:00 +0800
Message-ID: <CAOaALRft=cxmWGt4SGa2uG_bgcM=47EyQo37YWWmPt6-TrrqPA@mail.gmail.com>
Subject: Request adding support for zstd compressed squashfs files.
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000f38f6b05e5eaf011"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e30;
 envelope-from=calvin.ngei@gmail.com; helo=mail-vs1-xe30.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 10 Aug 2022 20:58:10 -0400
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
X-List-Received-Date: Wed, 10 Aug 2022 22:55:17 -0000

--000000000000f38f6b05e5eaf011
Content-Type: text/plain; charset="UTF-8"

Zstd is well known for its high compression ratio, much faster
decompression speed and lower CPU usage. Squashfs has already supported
zstd compression for several years and now the newly released Linux kernel
5.19 can boot from zstd compressed squashfs firmwares. But GRUB2's squash4
module still does not support reading zstd compressed squashfs files,
making it not possible to load kernels inside zstd-compressed squashfs
files and boot the squashfs compressed live system.

So adding zstd to GRUB2's squash4 module is really important and necessary.
It should not be difficult because GRUB2's Btrfs module already supports
zstd decompression. I don't know C/C++. If I do, I would like to do this
job and contribute my code.

--000000000000f38f6b05e5eaf011
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p dir=3D"auto" style=3D"box-sizing:border-box;margin-bott=
om:16px;color:rgb(221,216,209);font-family:-apple-system,BlinkMacSystemFont=
,&quot;Segoe UI&quot;,Helvetica,Arial,sans-serif,&quot;Apple Color Emoji&qu=
ot;,&quot;Segoe UI Emoji&quot;;font-size:14px;margin-top:0px">Zstd is well =
known for its high compression ratio, much faster decompression speed and l=
ower CPU usage. Squashfs has already supported zstd compression for several=
 years and now the newly released Linux kernel 5.19 can boot from zstd comp=
ressed squashfs firmwares. But GRUB2&#39;s squash4 module still does not su=
pport reading zstd compressed squashfs files, making it not possible to loa=
d kernels inside zstd-compressed squashfs files and boot the squashfs compr=
essed live system.</p><p dir=3D"auto" style=3D"box-sizing:border-box;margin=
-top:0px;color:rgb(221,216,209);font-family:-apple-system,BlinkMacSystemFon=
t,&quot;Segoe UI&quot;,Helvetica,Arial,sans-serif,&quot;Apple Color Emoji&q=
uot;,&quot;Segoe UI Emoji&quot;;font-size:14px;margin-bottom:0px">So adding=
 zstd to GRUB2&#39;s squash4 module is really important and necessary. It s=
hould not be difficult because GRUB2&#39;s Btrfs module already supports zs=
td decompression. I don&#39;t know C/C++. If I do, I would like to do this =
job and contribute my code.</p></div>

--000000000000f38f6b05e5eaf011--

