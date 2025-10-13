Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E547CCD183
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 19:42:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8OR4-00074H-OZ; Mon, 13 Oct 2025 15:42:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andrea.postiglione@gmail.com>)
 id 1v8LGI-0002oh-Lt
 for grub-devel@gnu.org; Mon, 13 Oct 2025 12:19:02 -0400
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <andrea.postiglione@gmail.com>)
 id 1v8LGG-0003s5-6S
 for grub-devel@gnu.org; Mon, 13 Oct 2025 12:19:02 -0400
Received: by mail-qk1-x72b.google.com with SMTP id
 af79cd13be357-86278558cdeso595134485a.1
 for <grub-devel@gnu.org>; Mon, 13 Oct 2025 09:18:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1760372337; x=1760977137; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=QvdnAIIjlhZH6EeMyvaVc3IVNCe3JZBHbDpzGppzW0M=;
 b=L5Ybhy+M0XzlOB09fKl1PTpnX2YI6E+6psZwY8aDgE6SQE6Mzq1C6x+iDUadxgYFq9
 XH4fELGg7yI/i24C4NtXv+zYeVoBmxR35Neti0iYdEwZY4NJWD0V9oeX8Z9jxwtUneaM
 sk6/ds38K7luJ40PxuqXzbuyPY2pFedk8/eiIp4IBv71NpZbCvFRlW7uXN+3jINDz4ja
 TTr2PH/8DF3Ay54z8uBF30n9h8UyZkTBlaXMW89HuEIm+dGG3VFc8bTfCLtaM2fu5UwG
 gGNjDIJVpV4bhSx1mwEDlo641UFeGbSIN/b+8AwkYUH1hjTyqcVuzFMMvDEeZXOBKB6F
 diow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760372337; x=1760977137;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=QvdnAIIjlhZH6EeMyvaVc3IVNCe3JZBHbDpzGppzW0M=;
 b=hi3ZtxjDqODwENWJEyeP+nCJgignV012rOszfHbHiIK7XjJJEibsZ5fepIs0KZZreN
 xnqIqEK8i/ppcL7L8+warwX9c2CC6DtijaWHVHg4e30NEouSkU2Pn1zKqx8GtgK6pMjU
 K4TG738rvaJTZ9U3kWYCoNhDa1Oj/5vIuAvwYsX1/rZzAtnfcJP5mr8c6qkmilcCzNOw
 pgPqnl8ITwohsghUOxGG93hE5MICilIPoCmXD5WJzXQjfz1nTWkPNzo6m7zkLoOUmYKM
 8GLBnpN+fNUE5bAVJ/8fVOoZTJVQggLVhBevVvrgEAydc37dUSsOy+qX1zXdfO0NAe98
 YYHw==
X-Gm-Message-State: AOJu0YyhhyuaRy4fHU2zavdVZAJy+DegsOgOwcMCGFAgDtEEqSItrPHX
 XFlK+a95mOSkr3Cd641OoLRiGF/Yn+KD0w3Rb8gdH6z2/efenSiKDutexcTFtwxZsvWHH9U26PM
 +3w/DTxMREhlQpBtNSRS5HcN8GJAoynYwIPVGawI=
X-Gm-Gg: ASbGncuPrDnJ5Hd4XioveUb7c8x1aHikqMs1QQkf1LW6OkDx/tkknBxMh5t7N+b7r2X
 2O27Zh9lbw+q/n0NvEJgMA44hAtkkOQKndIlLzZHaD+PiWtA0vUIK9ZF3c1GE+MCYxI2IIyFF/J
 baiAiFm1yWi7Nf8/c1PW21OL1FFEpQ3CsoRIC43N1DGCQMaC6wrREjRqiXge7Z7F590iFFwwgOd
 K96fdeaFZNUdu0ar7wOJInrCic9F8hjcl7dwoUw2uebIg==
X-Google-Smtp-Source: AGHT+IETmhR4E9pXVV6a59gqUU76Lx9cNakwdIdB9RNFOtcUuVTu/CEf4TqrMLz4Y2CZo9lz7Q3TxHtDrVZE61guUgc=
X-Received: by 2002:ac8:5acc:0:b0:4d5:d752:74e1 with SMTP id
 d75a77b69052e-4e6eacdacdemr355764371cf.13.1760372335466; Mon, 13 Oct 2025
 09:18:55 -0700 (PDT)
MIME-Version: 1.0
From: Andrea Postiglione <andrea.postiglione@gmail.com>
Date: Mon, 13 Oct 2025 18:18:38 +0200
X-Gm-Features: AS18NWChzBGkhtzL17HeGtyxHrkkS9ljLV_yFa17U0DkC8gsFaJaMnCrQrVcn14
Message-ID: <CAC276c=G6TS7kOB=3O4Pz8q8M4rFHaw21YKQ+o3_PWsLzzoGWQ@mail.gmail.com>
Subject: grub argon2 gpl rewrite
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="000000000000bb0dc006410c9f95"
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=andrea.postiglione@gmail.com; helo=mail-qk1-x72b.google.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_05=-0.5, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 13 Oct 2025 15:42:18 -0400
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

--000000000000bb0dc006410c9f95
Content-Type: multipart/alternative; boundary="000000000000bb0dbf06410c9f93"

--000000000000bb0dbf06410c9f93
Content-Type: text/plain; charset="UTF-8"

Hi,
please can you try these patch if it can help you


Thanks
Andrea Postiglione

--000000000000bb0dbf06410c9f93
Content-Type: text/html; charset="UTF-8"

<div dir="ltr"><div>Hi,</div><div>please can you try these patch if it can help you</div><div><br></div><div><br></div><div>Thanks</div><div>Andrea Postiglione</div></div>

--000000000000bb0dbf06410c9f93--

--000000000000bb0dc006410c9f95
Content-Type: application/x-xz; name="grub-gpl-argon2-v1.tar.xz"
Content-Disposition: attachment; filename="grub-gpl-argon2-v1.tar.xz"
Content-Transfer-Encoding: base64
Content-ID: <f_mgpc7gcr0>
X-Attachment-Id: f_mgpc7gcr0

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
jrHEZ/sCAAAAAARZWg==
--000000000000bb0dc006410c9f95
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000bb0dc006410c9f95--

