Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A3B3CC2D0CD
	for <grub-devel@archiver.kernel.org>; Mon, 19 May 2025 18:29:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uH5Ei-0002JO-41; Mon, 19 May 2025 14:29:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uH5Ef-0002Ii-Tt
 for grub-devel@gnu.org; Mon, 19 May 2025 14:29:13 -0400
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uH5Ed-0001WP-RM
 for grub-devel@gnu.org; Mon, 19 May 2025 14:29:13 -0400
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-309fac646adso5623970a91.1
 for <grub-devel@gnu.org>; Mon, 19 May 2025 11:29:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747679349; x=1748284149; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tnALKgJ4OKYrOv8wX89lFilSQ5khWw9ao2W2mit6Mwk=;
 b=STmYG56AkX7SES8hFTvtDlm1yMjf9KmRBI3OdUa8joux24WIcDZBCA0acA8DZR+Puy
 tmbOJvfoTtCQ5uaUR9exlUMrXvjvhAMrrxObiW4QT7HIqZjuRuzMPwkM5oqF3P+GFmQf
 2z3a4oWfqL6wlom0Yguoa639xIGIPlyF/nZpZbkVtMOYn4omVayuH1lxWhYa75eMteDT
 VVFbFkW6UMUTGDfrc3zX87mbd/LOQGwdkvw1mZBYpWfxuQndhANxKzlVqOOnvv3ioUFO
 EIAnoCiYsso2iMfIBxapV/lZmacU2Clqh3IFM+5zPqaqTYhKTpxpxuUHLnRz+VL2ffE7
 StOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747679349; x=1748284149;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tnALKgJ4OKYrOv8wX89lFilSQ5khWw9ao2W2mit6Mwk=;
 b=Qi+tFYKxk32Z+z2qlQdsiG+Yx8twHGL4lw7Z7YWbloSA5lIQuDjDQM3AmR+Q+hPW8/
 2XdvWfhD2bylKgXhtUMyL1/grIqDwUthfkpk+aJgwuFoIIYZjPWocyokUyIp1VDd2iif
 MueEAJwt8e07Rp7eUgqQ2U8hIyTVGWgw/pI8PGtWqcTTO/FoMLtYedOy/TvvPErbLqef
 BbwU5XIlm1fZ+RsEgdqlftb0kLVv1rRN47R+DdjsWIx85vLlXwogq4HIQ1nlYrFdXoVC
 T9M2/OhdyIyfTl8mFDH4q7wkKeezI7SsTA8QynXpCIeBk6brI58G3aIqkn9CWpVj0Wqb
 0TOw==
X-Gm-Message-State: AOJu0YxG/soeGvE6dRygwTduWYLOY17yTFlJOwk5CbtrcDNM2IJOGi2i
 2xLFM2Y1P2xLtbr/TqFFva8s5rvCruQNSd10/5gkSRGVpeyExbe6fR/8K9KmfDgj
X-Gm-Gg: ASbGnct2sixCqWtOm4qYShkWILKFp+WUuM4b3nA03E6aRdgOyB1jLkNpk8ZE7zhblMg
 NxFgeyQj4NajPHBNRQ8IYg6m9ktNSuh9CpLHfYCybCi6GC88Mx5t18Rj53FCtCRdFUWn6oYg1WN
 YnmvJ5ivY39Dx4+WoduoU7Au7w+25Nvmcjs1wrCp0pjZ3wsdXzULHxtawRQIhmycQMWC8v16w6U
 pPNzUEATUkEkp0vXUtatxGE9OHtK/myxfHgpfZVwrswV3WN3Wf8jCLQtGHa6d4cYJb23A6CjEb2
 ZbfncEZclIXRSjxfDUtNmL8Ir5cF1XPnv7YBPsHUSPm+6NVAC9YMxQyx8O/PrGVR1ZP2IE9Q0la
 eLxiNaDg5
X-Google-Smtp-Source: AGHT+IFYPZfq5GF2mhnP+donElbm6T9NUI4bvziyQThenWJggxFgJbCswP/DWW3H9n1mPbLOFiop0w==
X-Received: by 2002:a17:90a:e183:b0:30c:4bac:1da1 with SMTP id
 98e67ed59e1d1-30e4dccbb35mr27443135a91.17.1747679349105; 
 Mon, 19 May 2025 11:29:09 -0700 (PDT)
Received: from f42.lvn.broadcom.net ([192.19.161.250])
 by smtp.googlemail.com with ESMTPSA id
 98e67ed59e1d1-30e7d46f494sm7018656a91.9.2025.05.19.11.29.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 19 May 2025 11:29:08 -0700 (PDT)
From: Shreenidhi Shedi <yesshedi@gmail.com>
To: grub-devel@gnu.org
Cc: yesshedi@gmail.com, alexey.makhalov@broadcom.com, daniel.kiper@oracle.com,
 Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
Subject: [PATCH v2 2/2] cmdline: fix command line parsing in grub
Date: Mon, 19 May 2025 23:49:55 +0530
Message-ID: <20250519181955.94588-3-yesshedi@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250519181955.94588-1-yesshedi@gmail.com>
References: <20250519181955.94588-1-yesshedi@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=yesshedi@gmail.com; helo=mail-pj1-x102c.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RnJvbTogU2hyZWVuaWRoaSBTaGVkaSA8c2hyZWVuaWRoaS5zaGVkaUBicm9hZGNvbS5jb20+CgpQ
cmV2aW91c2x5LCB0aGUgY29tbWFuZCBsaW5lIGNvbnN0cnVjdGlvbiBmdW5jdGlvbgooZ3J1Yl9j
cmVhdGVfbG9hZGVyX2NtZGxpbmUpIGVzY2FwZWQgc2luZ2xlIGFuZCBkb3VibGUgcXVvdGVzLCB3
aGljaCBpcwp1bm5lY2Vzc2FyeSBhbmQgcG90ZW50aWFsbHkgcHJvYmxlbWF0aWMgc2luY2UgdGhl
IGtlcm5lbCBjb21tYW5kIGxpbmUKaGFuZGxlciBkb2VzIG5vdCBzdXBwb3J0IGVzY2FwZWQgcXVv
dGVzLiBUaGlzIHBhdGNoIHJlbW92ZXMgdGhlIGVzY2FwaW5nCm9mIHRoZXNlIGNoYXJhY3RlcnMs
IGVuc3VyaW5nIHRoYXQgdGhlIGNvbnN0cnVjdGVkIGNvbW1hbmQgbGluZSBpcwpwYXNzZWQgdG8g
dGhlIGtlcm5lbCBhcyBpbnRlbmRlZC4KCkZvciBleGFtcGxlOgoKSW4gL2Jvb3QvZ3J1Yi9ncnVi
LmNmZwouLi4Kc2V0IHVzZXJfY21kbGluZT0iZHluZGJnPScrcDsgZnVuYyBzbXBfY2FsbGluIC1w
JyIKLi4uCm1lbnVlbnRyeSAiUGhvdG9uIiB7CiAgbGludXggL2Jvb3QvJHBob3Rvbl9saW51eCBy
b290PSRyb290cGFydGl0aW9uICRwaG90b25fY21kbGluZSAkc3lzdGVtZF9jbWRsaW5lICR1c2Vy
X2NtZGxpbmUKICBpZiBbIC1mIC9ib290LyRwaG90b25faW5pdHJkIF07IHRoZW4KICAgIGluaXRy
ZCAvYm9vdC8kcGhvdG9uX2luaXRyZAogIGZpCn0KLi4uCgpQb3N0IHJlYm9vdCwKCiQgY2F0IC9w
cm9jL2NtZGxpbmUKLi4uIGR5bmRiZz1cJytwOyBmdW5jIHNtcF9jYWxsaW4gLXBcJwoKU2lnbmVk
LW9mZi1ieTogU2hyZWVuaWRoaSBTaGVkaSA8c2hyZWVuaWRoaS5zaGVkaUBicm9hZGNvbS5jb20+
ClJldmlld2VkLWJ5OiBBbGV4ZXkgTWFraGFsb3YgIDxhbGV4ZXkubWFraGFsb3ZAYnJvYWRjb20u
Y29tPgotLS0KIGdydWItY29yZS9saWIvY21kbGluZS5jIHwgMTcgKysrLS0tLS0tLS0tLS0tLS0K
IDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDE0IGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9saWIvY21kbGluZS5jIGIvZ3J1Yi1jb3JlL2xpYi9jbWRsaW5lLmMK
aW5kZXggZWQwYjE0OWRjLi41N2M5NmExNTEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvY21k
bGluZS5jCisrKyBiL2dydWItY29yZS9saWIvY21kbGluZS5jCkBAIC0yMiw3ICsyMiw2IEBACiAK
IHN0YXRpYyB1bnNpZ25lZCBpbnQgY2hlY2tfYXJnIChjaGFyICpjLCBpbnQgKmhhc19zcGFjZSkK
IHsKLSAgaW50IHNwYWNlID0gMDsKICAgdW5zaWduZWQgaW50IHNpemUgPSAwOwogCiAgIHdoaWxl
ICgqYykKQEAgLTUxLDE1ICs1MCw5IEBAIHVuc2lnbmVkIGludCBncnViX2xvYWRlcl9jbWRsaW5l
X3NpemUgKGludCBhcmdjLCBjaGFyICphcmd2W10pCiAgIHVuc2lnbmVkIGludCBzaXplID0gMDsK
IAogICBmb3IgKGkgPSAwOyBpIDwgYXJnYzsgaSsrKQotICAgIHsKICAgICAgIHNpemUgKz0gY2hl
Y2tfYXJnIChhcmd2W2ldLCAwKTsKLSAgICAgIHNpemUrKzsgLyogU2VwYXJhdG9yIHNwYWNlIG9y
IE5VTEwuICAqLwotICAgIH0KLQotICBpZiAoc2l6ZSA9PSAwKQotICAgIHNpemUgPSAxOwogCi0g
IHJldHVybiBzaXplOworICByZXR1cm4gc2l6ZSA/IHNpemUgOiAxOwogfQogCiBncnViX2Vycl90
CkBAIC03Myw4ICs2Niw4IEBAIGdydWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lIChpbnQgYXJnYywg
Y2hhciAqYXJndltdLCBjaGFyICpidWYsCiAgIGZvciAoaSA9IDA7IGkgPCBhcmdjOyBpKyspCiAg
ICAgewogICAgICAgYyA9IGFyZ3ZbaV07CisgICAgICBzcGFjZSA9IDA7CiAgICAgICBhcmdfc2l6
ZSA9IGNoZWNrX2FyZyhhcmd2W2ldLCAmc3BhY2UpOwotICAgICAgYXJnX3NpemUrKzsgLyogU2Vw
YXJhdG9yIHNwYWNlIG9yIE5VTEwuICAqLwogCiAgICAgICBpZiAoc2l6ZSA8IGFyZ19zaXplKQog
CWJyZWFrOwpAQCAtODYsMTEgKzc5LDcgQEAgZ3J1Yl9jcmVhdGVfbG9hZGVyX2NtZGxpbmUgKGlu
dCBhcmdjLCBjaGFyICphcmd2W10sIGNoYXIgKmJ1ZiwKIAogICAgICAgd2hpbGUgKCpjKQogCXsK
LQkgIGlmICgqYyA9PSAnXFwnIHx8ICpjID09ICdcJycgfHwgKmMgPT0gJyInKQotCSAgICAqYnVm
KysgPSAnXFwnOwotCi0JICAqYnVmKysgPSAqYzsKLQkgIGMrKzsKKwkgICpidWYrKyA9ICpjKys7
CiAJfQogCiAgICAgICBpZiAoc3BhY2UpCi0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
