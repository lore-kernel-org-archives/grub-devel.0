Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 73086C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 11:14:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHLul-0003w0-Cj; Wed, 12 Jun 2024 07:13:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1sHLui-0003v9-Ha
 for grub-devel@gnu.org; Wed, 12 Jun 2024 07:13:12 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1sHLug-00041o-Lt
 for grub-devel@gnu.org; Wed, 12 Jun 2024 07:13:12 -0400
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id A9DEE3F63C
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 11:13:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718190786;
 bh=aiH110MQmGwvu0xSJHGfl7nhmNVbL/BGSS3Y80+7GpY=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=U9wicWGw2iJe6SRPkIGzH5+1ppVRy1Y8IINg+hX+1d92KRmby3J8iD9NHee2onfLH
 bUf1HLjhMqe3lbIv3evlKFya6q5Tq3zJJhun6WvVGq5jQmQMCka0n1Tiqx3zaa2Ll8
 UPoK0eHuSuOKvnrpSm7gYHgyDvWV/D2ijtSs+fRtWmGFK085yDRE1wEm88pPNBoTH6
 Py/23n2RDSATaNOuaOZQz+iqopzhoAGmpWInxoIF/09UPFJf5CyOU0lYNG1QiDwpnK
 dfXaxI/DdFNZ4YJo+vpEk72ijS8Fdq64garGAbzpyM8NpGteNTlZKyu0LZPZteE9jP
 IA2NFKntr327g==
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-a6ef4489474so265223166b.0
 for <grub-devel@gnu.org>; Wed, 12 Jun 2024 04:13:06 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718190786; x=1718795586;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=aiH110MQmGwvu0xSJHGfl7nhmNVbL/BGSS3Y80+7GpY=;
 b=eS+278lIz17dk8/DFl+hb1UAxW0vKx4+pam/Vx6cF5/nFwPv502Utz0sW9fUfUnqsY
 ipOKI/2muLU8GEiOWkE0cKNCHBIp8Thrq57Nv/U+WvlZNgzGJ2FKs20gskWYE4r9DcKV
 mDKt7BAnCN3y4ck0KORjbTGMA+PTD9A6z663dvNj826aRQt5IBlLrDCB3kmNyWfm5CU8
 xk0XQzuQ88gRLoy9FUEIJyehA6tDfTY7wuP2P9tVQsGcrSzlFIVFCIM6QTBkM+JI+Uyi
 rkGosQoerla/6O8UXZHnFHesl74mtKP5mTH2ggv/Tw4f1PrcYFRDOpbdT7kww/R4NI+n
 WvQw==
X-Gm-Message-State: AOJu0YxCfqRDDx7FsZ51tM9mXsfsrBM27+sbyQmcaSOir1v736V7/VJe
 xM7aZTfA1ts70v31sxOAOr3MN+GfyHrC2Aa+0N1iSgqaXBWdFm97zgVLVtRPPL47azlNBc0+u47
 MGPQTNksFS475o/aFC7YxOid5Qdj/EEM0nmVlATa/9wOPNO65Tw09DbFB2ZSMwAYaIENfSq0h
X-Received: by 2002:a17:907:868d:b0:a58:e8c7:c0b8 with SMTP id
 a640c23a62f3a-a6f47d35904mr115153266b.7.1718190785965; 
 Wed, 12 Jun 2024 04:13:05 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFj/Tw7gBnOI/p6Cvn6WVrmNDOwrb0t0BxdEk7vOhISoMpz4qbLd5sAU6XhoOPtOeCIUAoI6A==
X-Received: by 2002:a17:907:868d:b0:a58:e8c7:c0b8 with SMTP id
 a640c23a62f3a-a6f47d35904mr115151466b.7.1718190785643; 
 Wed, 12 Jun 2024 04:13:05 -0700 (PDT)
Received: from shodan.fritz.box
 (p200300eeaf23e70020261b4817626650.dip0.t-ipconnect.de.
 [2003:ee:af23:e700:2026:1b48:1762:6650])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a6f188a5162sm436378266b.81.2024.06.12.04.13.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Jun 2024 04:13:05 -0700 (PDT)
From: Tobias Heider <tobias.heider@canonical.com>
To: grub-devel@gnu.org
Cc: Tobias Heider <tobias.heider@canonical.com>
Subject: [PATCH 2/2] docs: document fdtdump command
Date: Wed, 12 Jun 2024 13:12:29 +0200
Message-ID: <20240612111229.737034-2-tobias.heider@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20240612111229.737034-1-tobias.heider@canonical.com>
References: <20240612111229.737034-1-tobias.heider@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=tobias.heider@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.141,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

U2lnbmVkLW9mZi1ieTogVG9iaWFzIEhlaWRlciA8dG9iaWFzLmhlaWRlckBjYW5vbmljYWwuY29t
PgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMjYgKysrKysrKysrKysrKysrKysrKysrKysrKysKIDEg
ZmlsZSBjaGFuZ2VkLCAyNiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRl
eGkgYi9kb2NzL2dydWIudGV4aQppbmRleCBmM2JkYzI1NjQuLmEwNTBkYzBmYyAxMDA2NDQKLS0t
IGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTQzNzMsNiArNDM3Myw3
IEBAIHlvdSBmb3JnZXQgYSBjb21tYW5kLCB5b3UgY2FuIHJ1biB0aGUgY29tbWFuZCBAY29tbWFu
ZHtoZWxwfQogKiBldmFsOjogICAgICAgICAgICAgICAgICAgICAgICBFdmFsdWF0ZSBhZ3J1bWVu
dHMgYXMgR1JVQiBjb21tYW5kcwogKiBleHBvcnQ6OiAgICAgICAgICAgICAgICAgICAgICBFeHBv
cnQgYW4gZW52aXJvbm1lbnQgdmFyaWFibGUKICogZmFsc2U6OiAgICAgICAgICAgICAgICAgICAg
ICAgRG8gbm90aGluZywgdW5zdWNjZXNzZnVsbHkKKyogZmR0ZHVtcDo6ICAgICAgICAgICAgICAg
ICAgICAgUmV0cmlldmUgZGV2aWNlIHRyZWUgaW5mb3JtYXRpb24KICogZndzZXR1cDo6ICAgICAg
ICAgICAgICAgICAgICAgUmVib290IGludG8gdGhlIGZpcm13YXJlIHNldHVwIG1lbnUKICogZ2Ri
aW5mbzo6ICAgICAgICAgICAgICAgICAgICAgUHJvdmlkZSBpbmZvIGZvciBkZWJ1Z2dpbmcgd2l0
aCBHREIKICogZ2V0dGV4dDo6ICAgICAgICAgICAgICAgICAgICAgVHJhbnNsYXRlIGEgc3RyaW5n
CkBAIC00OTA0LDYgKzQ5MDUsMzEgQEAgc3VjaCBhcyBAY29kZXtpZn0gYW5kIEBjb2Rle3doaWxl
fSAoQHB4cmVme1NoZWxsLWxpa2Ugc2NyaXB0aW5nfSkuCiBAZW5kIGRlZmZuCiAKIAorQG5vZGUg
ZmR0ZHVtcAorQHN1YnNlY3Rpb24gZmR0ZHVtcAorCitAZGVmZm4gQ29tbWFuZCBmZHRkdW1wIEAK
KyBbQG9wdGlvbnstLXByb3B9IEB2YXJ7cHJvcH1dIEAKKyBbQG9wdGlvbnstLXNldH0gQHZhcnt2
YXJpYWJsZX1dCitSZXRyaWV2ZSBkZXZpY2UgdHJlZSBpbmZvcm1hdGlvbi4KKworVGhlIEBjb21t
YW5ke2ZkdGR1bXB9IGNvbW1hbmQgcmV0dXJucyB0aGUgdmFsdWUgb2YgYSBwcm9wZXJ0eSBpbiB0
aGUgZGV2aWNlCit0cmVlIHByb3ZpZGVkIGJ5IHRoZSBmaXJtd2FyZS4gIFRoZSBAb3B0aW9uey0t
cHJvcH0gb3B0aW9uIGRldGVybWluZXMgd2hpY2gKK3Byb3BlcnR5IHRvIHNlbGVjdC4KKworVGhl
IGRlZmF1bHQgYWN0aW9uIGlzIHRvIHByaW50IHRoZSB2YWx1ZSBvZiB0aGUgcmVxdWVzdGVkIGZp
ZWxkIHRvIHRoZSBjb25zb2xlLAorYnV0IGEgdmFyaWFibGUgbmFtZSBjYW4gYmUgc3BlY2lmaWVk
IHdpdGggQG9wdGlvbnstLXNldH0gdG8gc3RvcmUgdGhlIHZhbHVlCitpbnN0ZWFkIG9mIHByaW50
aW5nIGl0LgorCitGb3IgZXhhbXBsZSwgdGhpcyB3aWxsIHN0b3JlIGFuZCB0aGVuIGRpc3BsYXkg
dGhlIG1vZGVsIHN0cmluZy4KKworQGV4YW1wbGUKK2ZkdGR1bXAgLS1wcm9wIG1vZGVsIC0tc2V0
IG1hY2hpbmVfbW9kZWwKK2VjaG8gJG1hY2hpbmVfbW9kZWwKK0BlbmQgZXhhbXBsZQorQGVuZCBk
ZWZmbgorCisKIEBub2RlIGZ3c2V0dXAKIEBzdWJzZWN0aW9uIGZ3c2V0dXAKIAotLSAKMi40My4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
