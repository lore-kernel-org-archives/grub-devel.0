Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0839DC52D7D
	for <grub-devel@archiver.kernel.org>; Sat, 17 Aug 2024 13:44:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sfJiS-00081H-Aq; Sat, 17 Aug 2024 09:43:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sfJiO-00080y-K3
 for grub-devel@gnu.org; Sat, 17 Aug 2024 09:43:33 -0400
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1sfJiM-0006Zy-UU
 for grub-devel@gnu.org; Sat, 17 Aug 2024 09:43:32 -0400
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-69df49d92b8so27134917b3.3
 for <grub-devel@gnu.org>; Sat, 17 Aug 2024 06:43:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723902209; x=1724507009; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=4WB+VdzE8pH4JdhwGxzOFQAfOzpU4TeBd3AC2ZP+UYE=;
 b=DS2Z9rAhO9BYAgCRXwXZnH8ReRdZtuZbETHKos/fPMFWdiuaOX+qWw8TiN9X7t/I7I
 7HGHdp3MmPb+N57wO8xzEw+JhSuuLImo9VjhiwsXppvj+cVV98DEGrerleixxNnxAQ7P
 fPhGlm/8aNLcfPDZsaDCMSMMu9itr5D5F0ygrQBoMQa4CP+3TayCWPVBf1RZQkJhjw4g
 u3pf7TG+aLTIKBKA0TpXg6ZOUu23yZCYXuUmmcpnTrW912VIxxC7TyzFltabgrP+TV+t
 EsF2uTekmlK/g9NJvdEpA3tncGc5l3DcIkIFF3U9rpzm4UIHWNHZBn/ey8Qf81djypI3
 90OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723902209; x=1724507009;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=4WB+VdzE8pH4JdhwGxzOFQAfOzpU4TeBd3AC2ZP+UYE=;
 b=oJGGSBozsRN02ukdm1u3xadt9z4tolh210TLh7iqi1E4qy9jfgYKwqcuqN4s8eVzW+
 bTDG3YzYTJBGh2Nxuvk/fHY12K1/nIdX2uExbGQ6kLG6l1GxR/n+gp5jja8S3gJwk7M2
 NL0P17vLyllR1wAoMOSfWvptJPTvqiuqn18BvU9y29YGN46thmzOxA4x2YfJLUk9rhhi
 oRFsOl0+HKp/G7H0caZFgYQxfm0hayMox1/Sfgoou1PufNWNV9o6Z5v2E9btRN2bEyco
 Qb8w8sPo5h1NCo2RIjq78USsbG/jgtHL59IXbz6K2FLikyxZ5RFkxzXCq5uJqoTDAjjx
 qQZg==
X-Gm-Message-State: AOJu0YzuC07txtfREop7ysvShaIL84F/RQd04NXyIFOYDidhLc6TFYkc
 qIuQIsoiUbDKVDKZJDkKiv02JVUl4KCAF0diouN6aif9rhjC/vpzFh6pUvE3owmxI6XVn0loT3F
 r3ofHe3plshF/OSNBx5wzJMFbkEOIi39K
X-Google-Smtp-Source: AGHT+IHN6AokIUJlPIir9sdNXEExb4BwKUM6iQiIRBsyW74iAb80SO5jcIAOTY6HARW+fQGNlcbblKUCnF+QRRFbe54=
X-Received: by 2002:a05:690c:298:b0:6b0:d9bc:5a29 with SMTP id
 00721157ae682-6b1bb75e66bmr67362937b3.32.1723902208578; Sat, 17 Aug 2024
 06:43:28 -0700 (PDT)
MIME-Version: 1.0
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 17 Aug 2024 08:43:18 -0500
Message-ID: <CA+04=Db6cMxz-Rt01=pgSSD6XN+FUWdnOqT18qhFOi+R9NLpWw@mail.gmail.com>
Subject: Feedback Request: Bug #63894 (2038 issue) Proposed Change
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=adhamilt@gmail.com; helo=mail-yw1-x1130.google.com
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

SGVsbG8sCgpJJ20gdGhpbmtpbmcgdG8gdHJ5IHRvIGFkZHJlc3MgYnVnIDYzODk0IChncnViX2Rh
dGV0aW1lMnVuaXh0aW1lKCkKc3RpbGwgaGFzIHRoZSB5ZWFyIDIwMzggcHJvYmxlbSk6Cmh0dHBz
Oi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82Mzg5NAoKSSBjb25maXJtZWQgdGhlIGlzc3VlIGlz
IHN0aWxsIHBhcnRpYWxseSBwcmVzZW50IGluCmluY2x1ZGUvZ3J1Yi9kYXRldGltZS5oLi4uIHRo
ZSBmb2xsb3dpbmcgY2hlY2tzIGFyZSBzdGlsbCBwcmVzZW50IGFuZAp0aGUgaXNzdWUgbWVudGlv
bmVkIGxvY2FsIHZhcmlhYmxlIGxpbWl0YXRpb25zIGFyZSBhbHNvIHN0aWxsIGFuCmlzc3VlOgoK
Z3J1Yl9kYXRldGltZTJ1bml4dGltZSAoY29uc3Qgc3RydWN0IGdydWJfZGF0ZXRpbWUgKmRhdGV0
aW1lLCBncnViX2ludDY0X3QgKm5peCkKewogIGdydWJfaW50MzJfdCByZXQ7Ci4uLgogIGlmIChk
YXRldGltZS0+eWVhciA+IDIwMzggfHwgZGF0ZXRpbWUtPnllYXIgPCAxOTAxKQogICAgcmV0dXJu
IDA7Ci4uLgoKU2ltcGx5IGNoYW5naW5nIHRoZSBsb2NhbHMgdG8gNjQtYml0IGFuZCByZW1vdmlu
ZyB0aGUgMjAzOCBsaW1pdCBkb2VzCm5vdCBjb21wbGV0ZWx5IHNvbHZlIHRoZSBpc3N1ZSwgYXQg
c29tZSBwb2ludCBwYXN0IDIwMzggdGhlIHJlc3VsdCBvZgp0aGlzIGFsZ29yaXRobSBwcm9kdWNl
cyBpbmNvcnJlY3QgcmVzdWx0cy4KClRvIGNvbXBsZXRlbHkgc29sdmUgdGhlIGlzc3VlLCBJIHdh
bnRlZCB0byB1c2UgdGhlIGFsZ29yaXRobQppbXBsZW1lbnRlZCBieSB0aGUgTGludXgga2VybmVs
IGluIG1rdGltZTY0ICh0aW1lLmMgYXJvdW5kIGxpbmUgNDQ5KToKaHR0cHM6Ly9naXQua2VybmVs
Lm9yZy9wdWIvc2NtL2xpbnV4L2tlcm5lbC9naXQvdG9ydmFsZHMvbGludXguZ2l0L3RyZWUva2Vy
bmVsL3RpbWUvdGltZS5jP2g9djYuMTEtcmMzCgpXb3VsZCBpdCBiZSBhY2NlcHRhYmxlIHRvIGJh
c2UgdGhlIEdSVUIgaW1wbGVtZW50YXRpb24gb24gdGhlIExpbnV4Cktlcm5lbCBhbGdvcml0aG0g
YWJvdmU/CgpUaGFua3MsCkFuZHJldwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
