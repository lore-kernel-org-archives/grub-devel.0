Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 39153C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:43:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWGa-0005oY-1w; Sun, 10 Dec 2023 21:43:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWGX-0005nx-Hg
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:43:29 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWGU-0006qq-RV
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:43:29 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-286ceba3f3eso4180175a91.0
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262605; x=1702867405; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=OBwAc7ad35W6AZ4vWbZ0nb5QmzopVaQnhwD4nmVn+fU=;
 b=GZpodkkLA01ypvhbw2tZCAvOKKdFmXwUoofd7HDtkkTnNW3+oDqYHkHlAgZMdahq3J
 CwItW7zNL51fnM6VxbABqeICFZHgttPtW3Z2xLv6lDtyC1dmrFzK3vwDdX9sJKYHTOcR
 h3CFXrrnexyjYwTzPR5tSEAWKNJhnrKxbzRGPgsu4p3X1xeS4zIVRxVS2TlcKDuecfAb
 mh4wFnzkIzV8NP1fAAvcGMFqje/eD3EyIoTr8l9oOhr0aXPQhJ/i3pXUn35/LdMi4a7M
 +/Gw4/B+GTtlnMSYnW0xPtkBybVxvtXdKuzw+AE00eOqUrRQy+G1dutZtCM50rC8lcc9
 ED5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262605; x=1702867405;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=OBwAc7ad35W6AZ4vWbZ0nb5QmzopVaQnhwD4nmVn+fU=;
 b=wPL9DFTEo4GVpIXCcUOotmCB0E6TGvRyTX2vggvA2AKe1g7bw2pgOgVW6jw7jSsDZP
 YNoIvOBw4+pRH44+CLAvKtengVphWMiUJCCRfPb54mKSGb/CqzT8bB7xlO6VmHnal5cN
 zUzX4Zk1O2R8cwqzSdUyDr7DlPbdLE7zO6DI1nVJKaxwvBLOE3jXe+qRTVzZxZRhkMgJ
 bLg2WMvn/zLV/n/NCWU+F+8dI7rY3LWj7jog6qH87IWwN3/75JOTfAI3Ie6spOZvdcWM
 Rz9ajWFohpvL9byvi8WvpnHDtD0XiahBu2e+TxPVgu+UWXUeeNArhSs4W3qAGWVyrrDC
 2ubA==
X-Gm-Message-State: AOJu0YyQNIRyteNWHuxFmoC5XfcHjZJzpaH3GDUdI0xJF0EKAXm4iNzp
 ztsyfoPRxk5dE38kKMy975dxkVsyyXxBgL/KfiyP0ZYEcUSKWXcy
X-Google-Smtp-Source: AGHT+IG4jQNqDa7mfZNIYX+oRTAHNNUzZB/edN+tMLjs4eABEFQrx0NzEvxSmJFMbrM2B2o1gA+YrPmynE/evbvEnqA=
X-Received: by 2002:a17:90b:d83:b0:286:6cc1:7809 with SMTP id
 bg3-20020a17090b0d8300b002866cc17809mr2582931pjb.76.1702262604839; Sun, 10
 Dec 2023 18:43:24 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:43:12 +0100
Message-ID: <CAEaD8JOmCdHkeD1eQM6g6hT9N21rURZ1=z-CQGqTgcyV8uVdpg@mail.gmail.com>
Subject: [PATCH 10/14] autogen: Accept python3.10 as a python alternative
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000e0523b060c32e5d8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x102f.google.com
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--000000000000e0523b060c32e5d8
Content-Type: text/plain; charset="UTF-8"

NetBSD doesn't provide python or python3

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--000000000000e0523b060c32e5d8
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0010-autogen-Accept-python3.10-as-a-python-alternative.patch"
Content-Disposition: attachment; 
	filename="0010-autogen-Accept-python3.10-as-a-python-alternative.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b70t60>
X-Attachment-Id: f_lq0b70t60

RnJvbSBhMDc1MDhiMGQwZGUwZmY5NzYzNzhjNDc2NWYwYjYxM2VlNDY2N2IxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMzoyNTo0OCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MTAvMTRdIGF1dG9nZW46IEFjY2VwdCBweXRob24zLjEwIGFzIGEgcHl0aG9uIGFsdGVybmF0aXZl
CgpOZXRCU0QgZG9lc24ndCBwcm92aWRlIHB5dGhvbiBvciBweXRob24zCgpTaWduZWQtb2ZmLWJ5
OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiBhdXRvZ2VuLnNo
IHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpk
aWZmIC0tZ2l0IGEvYXV0b2dlbi5zaCBiL2F1dG9nZW4uc2gKaW5kZXggNWE1YzM1NmZkLi4xOTVk
YWE1NDEgMTAwNzU1Ci0tLSBhL2F1dG9nZW4uc2gKKysrIGIvYXV0b2dlbi5zaApAQCAtOSw3ICs5
LDcgQEAgZmkKIAogIyBEZXRlY3QgcHl0aG9uCiBpZiBbIC16ICIkUFlUSE9OIiBdOyB0aGVuCi0g
IGZvciBpIGluIHB5dGhvbjMgcHl0aG9uOyBkbworICBmb3IgaSBpbiBweXRob24zIHB5dGhvbjMu
MTAgcHl0aG9uOyBkbwogICAgIGlmIGNvbW1hbmQgLXYgIiRpIiA+IC9kZXYvbnVsbCAyPiYxOyB0
aGVuCiAgICAgICBQWVRIT049IiRpIgogICAgICAgZWNobyAiVXNpbmcgJFBZVEhPTi4uLiIKLS0g
CjIuMzkuMgoK
--000000000000e0523b060c32e5d8
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000e0523b060c32e5d8--

