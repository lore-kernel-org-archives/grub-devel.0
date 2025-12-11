Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5A8CD3E79A
	for <grub-devel@archiver.kernel.org>; Thu, 11 Dec 2025 06:57:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vTac5-0000Ko-CQ; Thu, 11 Dec 2025 01:57:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vTac2-0000IE-5M
 for grub-devel@gnu.org; Thu, 11 Dec 2025 01:57:19 -0500
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vTabz-0002th-SL
 for grub-devel@gnu.org; Thu, 11 Dec 2025 01:57:17 -0500
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-8b1e54aefc5so55027085a.1
 for <grub-devel@gnu.org>; Wed, 10 Dec 2025 22:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1765436234;
 x=1766041034; darn=gnu.org; 
 h=mime-version:reply-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kSZidYRMxTQ6f7YUy5elbGMVhoVtxH1m6MCEnUBwrRc=;
 b=rtJz8v3jJgyUJdprqFfufvR+575icuiz6D5cODBTaBBhNC2u/KLWiQCSCNC55/Ifke
 XSDD6kpNu0eTdc/Ie3kY+WXPkE63Q8qOVM9O2afFKCj2xojLgW5VSTQuQjnuKTWobVdZ
 mg/zZV/sJsdtBc5LuRaFObwVSb58yI+7Gf4pIm02H3wYZkbKlXY3Qly9DmaIFBCYJHzx
 g2izoJ9fcuMobYh2eRlOE1B1deIbMMluOnwDFQ9hEDbRkoOQcWnIaLl2L2gXejBHXZAn
 rDXcCPMx7IlPEejN569EcCHqKOL8mIAqRtT5CFwLIgOv+NNLMR/OGJtxcTvEgUKWDHtH
 7vIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765436234; x=1766041034;
 h=mime-version:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=kSZidYRMxTQ6f7YUy5elbGMVhoVtxH1m6MCEnUBwrRc=;
 b=rS7bIcDmeO4dY+eLr7/p+5q1J4YF4v/zfTFkfclmQ0HlZ6OEUeqYyu4uw08nSs3Mfu
 wi8CpkObKQVX8U3HVFmYQaihMLK/P4l+G5uzV+OskQR6QK1M+c2RnGxNgVbPNpiXrL88
 nsJ/ULokbLEhh1lvC79hCVXwTmM3DaaBkLX/xHSsnKbi5GuuEQpQAR3vOKrCimsjwfHg
 KgU4Jtyu7W42d/a3TAhugwqNEnUu0tC71CdZK3mXyAv9dHaB6FxXKnGTRnXhQsY7iFU4
 m/g0TQr64L+FEgAmUqf3xgOik9HClLOiZ4OQTLWnqVxfAnCwim5d3Jd9XDl0iLbiHJSA
 bNlQ==
X-Gm-Message-State: AOJu0YwjKfrBIUP8jpRKlH5VbkFUUWcNW2QyczT50EMl7FzjO7Ki1GmW
 hF0VA/IgjvPaWs4izXdZ4o9qNJ1OkeXtiB8QVNEXL0Si4h5u/5wG8ptNWjLZrNt8HIaeXNIddBr
 GIvw=
X-Gm-Gg: AY/fxX61O7BIfsRa/jplLgq4iNXh7LT5PBOmDzBa4nNUyil1KOh+Twrezdk9SSbWoqP
 hx6usVANEfJGRRbkHphrPa0VZBF+Rci6I1SQKSdZaw3xwpsaz0CztkvvAfHUPrXhZg0MgQclQ5v
 5zt/iLR1FGjW4Mr/BDllX68s1M3eU778sOLlSF/WM2kRH1KZnrgRO3kCGQAp2q3QBZCf3YaFnux
 880NrTTHNFEfjtRa69u1ENXD0jPScfBmF+iZlQ3OXw4xFJb71W/slbLwSfhbex+7CseEvaYvcai
 bUztZxpU11182VIvapW74IxS97xRe5UN8LhpBcGF2IVv72Aptq7MD7Rczw3RDjtCbkGBjF9n1n3
 qgcUaLcIkozaXX8/rlbY+wowGc2tzRp9lBYU7QPFHuOaRpz8D6k1lyax3vAPwiF/7W3h6KGbUR3
 lMd95sNyaNTqO5bfv0Arna1o5ohU2IlM7hUNLTKl8O
X-Google-Smtp-Source: AGHT+IFTRcTK9KvQfHb644p5UN1zgBBci2yTLqJicx5JY9vkTwXkYS1XkuA0bYgleR+rdMRwgwrxQA==
X-Received: by 2002:a05:620a:29c7:b0:8b2:e1bc:f27c with SMTP id
 af79cd13be357-8ba39f4c999mr806653085a.68.1765436232560; 
 Wed, 10 Dec 2025 22:57:12 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8bab566612esm150708085a.20.2025.12.10.22.57.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 10 Dec 2025 22:57:11 -0800 (PST)
Date: Thu, 11 Dec 2025 00:56:57 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Vladimir 'phcoder' Serbinenko
 <phcoder@gmail.com>
Subject: ZFS failures using ZoL kernel module
Message-ID: <20251211005657.53edad98@crass-HP-ZBook-15-G2>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="MP_/=NOWATkp=.pf1d/o+dBSpRW"
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--MP_/=NOWATkp=.pf1d/o+dBSpRW
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Daniel, Vladimir,

To start, when running the zfs_test tests with the zfs-fuse backend,
the tests all complete successfully. But when using the ZFS on Linux[1]
kernel module built using debian's zfs-dkms package on Debian 13, there
are several failing tests. The tests that fail produce the following
error messages: TIME FAIL, LONG TIME FAIL, LONG SYMLINK FAIL and PATH
LONG SYMLINK FAIL.

In order to catch all the errors, I commented out the "exit 1" from
each failure to allow the testing to continue. Attached is a log file
with shell tracing on. The zfs filesystem image file is 2.1M, which is
maybe too big for the list. I can send it offlist if needed.

I noticed for the time failures that the time difference is around 1
second. I thought this could be an off-by-one in either zfs-fuse or
ZoL, but then I saw a run with a difference of 2 seconds. So it might
be more complicated.

With the symlink failures, grub-fstest outputs the following:
  ./grub-fstest: error: cannot open `(loop0)/grub fs@/psym':
/home/build/grub/grub-core/fs/zfs/zfs.c:grub_zfs_open:3965:not a
regular file.

Glenn

[1] https://zfsonlinux.org/

--MP_/=NOWATkp=.pf1d/o+dBSpRW
Content-Type: application/x-xz
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename=zfs_test.log.xz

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

--MP_/=NOWATkp=.pf1d/o+dBSpRW
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--MP_/=NOWATkp=.pf1d/o+dBSpRW--

