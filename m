Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9B49CCD3420
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 00:23:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skuqc-000121-Qu; Sun, 01 Sep 2024 20:23:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqb-00011f-9E
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:09 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuqZ-0005aV-Ne
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:23:08 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-5334fdabefbso3875568e87.1
 for <grub-devel@gnu.org>; Sun, 01 Sep 2024 17:23:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725236584; x=1725841384; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=iYe/QmTjZIpMmVwnIzMLR4aMMmnAlgkCj1PnTjH57qI=;
 b=KuMXqG/iQaJu/LgSfwGrHWjOfwGRETQ+JjIguuYZLcPkFwzdqO8h8gN4+EHQbVWG72
 6/L/G/wBL+DrT7oCY4bsPQGZmFxOvzyNvzcdZ/FnV/BSIV2fhJuHuZciw0giU9H8qOfd
 qvsvYm6/DRE5UA7d2mdVJwaLC/SJuVAeb6NfSVG0za5h+n5iQcULWpS0p8wiAxgBedpo
 GjOnwkPd/pmBIPnJUHLZJJwFj1BzUTNsDySTHN3iABsmFSIS+UpQ2t3fmNublAHKcNQ/
 WcULBsHy59v82gMnh63M6yPHn8oNhjsqvUW43xOv1dQPXACxQAZJigOJhKRQ81eNDKFz
 W5aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725236584; x=1725841384;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=iYe/QmTjZIpMmVwnIzMLR4aMMmnAlgkCj1PnTjH57qI=;
 b=qY7deCNgXmGW3vbHcly9AUGtgW8i7FnmhdQnoRwyz6TcspxrbT82FZmsO9poJiK7Us
 LpKkQ33PSwm+xLEvTl+7MoYWp1JwkNdLdCN0wDKJiJLqMx63+hHGCa63imE/hNx0KZle
 88SMGsHULxuqwX1KE7iiFT9v0zMFegH+lMeNtmDlX2Yl5JdS+fGGgRzPX9SMwFg9Odr+
 XfZkjj6QEaCO30B1LHguROvxj4odL/5oa69H4B/knJ4gOTzUuACG6N4tef4v3hrr7chT
 pVWpz7srPZuVjpbcRh2fG/AsYtNF42hOPD9hnpNyFgQSj5LmitLNxIjBxtGse+JGEP3G
 OGJQ==
X-Gm-Message-State: AOJu0YxSphVcRFJ/Or9mraeXOu5bTcOGeQDBgLM6EHClltzs9qUQloRX
 PnavDsRJzlyhB5a5fEKIPTO+5Qa+lgxYAtBrzU0yg3GEQvEHxKsezfvD8w==
X-Google-Smtp-Source: AGHT+IE3GAtblXkEjdx+l/3nzHsN+1llI3+m0AJvPYoo1RpEnQzhUfLit6S/W4vmJPJ/ULN7mbqgLQ==
X-Received: by 2002:a05:6512:15a5:b0:530:ae99:c850 with SMTP id
 2adb3069b0e04-535462ed7femr2991262e87.1.1725236583730; 
 Sun, 01 Sep 2024 17:23:03 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5354084ca10sm1391174e87.246.2024.09.01.17.23.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 01 Sep 2024 17:23:03 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 5/6] mkimage: Fix section_align for Loongson
Date: Mon,  2 Sep 2024 03:22:53 +0300
Message-Id: <20240902002254.1008-5-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240902002254.1008-1-phcoder@gmail.com>
References: <20240902002254.1008-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29ycmVjdCB2YWx1ZSBoYXMgYmVlbiA0IGZyb210aGUgYmVnaW5uaW5nIGJ1dCBpdCBzdGFydGVk
IG1hdHRlcmluZyBvbmx5CnJlY2VudGx5IHdoZXRoZXIgYmVjYXVzZSBvZiBjb21waWxlciBvciBi
ZWNhdXNlIG9mIGNvZGUgcmVzaHVmZmxpbmcKLS0tCiB1dGlsL21raW1hZ2UuYyB8IDIgKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBh
L3V0aWwvbWtpbWFnZS5jIGIvdXRpbC9ta2ltYWdlLmMKaW5kZXggOGM1NjYwODI1Li5kNzczOTk3
NzggMTAwNjQ0Ci0tLSBhL3V0aWwvbWtpbWFnZS5jCisrKyBiL3V0aWwvbWtpbWFnZS5jCkBAIC0z
MzUsNyArMzM1LDcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFy
Z2V0X2Rlc2MgaW1hZ2VfdGFyZ2V0c1tdID0KICAgICAgIC5kZWNvbXByZXNzb3JfY29tcHJlc3Nl
ZF9zaXplID0gR1JVQl9ERUNPTVBSRVNTT1JfTUlQU19MT09OR1NPTl9DT01QUkVTU0VEX1NJWkUs
CiAgICAgICAuZGVjb21wcmVzc29yX3VuY29tcHJlc3NlZF9zaXplID0gR1JVQl9ERUNPTVBSRVNT
T1JfTUlQU19MT09OR1NPTl9VTkNPTVBSRVNTRURfU0laRSwKICAgICAgIC5kZWNvbXByZXNzb3Jf
dW5jb21wcmVzc2VkX2FkZHIgPSBHUlVCX0RFQ09NUFJFU1NPUl9NSVBTX0xPT05HU09OX1VOQ09N
UFJFU1NFRF9BRERSLAotICAgICAgLnNlY3Rpb25fYWxpZ24gPSAxLAorICAgICAgLnNlY3Rpb25f
YWxpZ24gPSA0LAogICAgICAgLnZhZGRyX29mZnNldCA9IDAsCiAgICAgICAubGlua19hZGRyID0g
R1JVQl9LRVJORUxfTUlQU19MT09OR1NPTl9MSU5LX0FERFIsCiAgICAgICAuZWxmX3RhcmdldCA9
IEVNX01JUFMsCi0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
