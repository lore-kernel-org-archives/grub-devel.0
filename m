Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0B27CEACFB
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 23:43:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vK3S8-0002yu-Mh; Fri, 14 Nov 2025 18:43:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vK3P4-0001UQ-89
 for grub-devel@gnu.org; Fri, 14 Nov 2025 18:40:30 -0500
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vK3P1-0006l6-RL
 for grub-devel@gnu.org; Fri, 14 Nov 2025 18:40:29 -0500
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-9486696aafeso201894939f.3
 for <grub-devel@gnu.org>; Fri, 14 Nov 2025 15:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763163624; x=1763768424; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JaMoFITufK00axnH0lWQZRqme6aABdPZCpaqMGs64fo=;
 b=cDVUxhVNATtmBYBRqfPf22VnqcKgO/GjubCooMPPoVL2AQDyDuG+Znj/H8h1rJJCb5
 pZnWAl7Okmde//bFISp2SMrJblAvgjLaxkk6RSyzbJyNt4vZEb6N/jIEl+TVSkVFaV6d
 kuaYpvX+8KbKxrMm5BW/G5dh9Vmoh4GRDHOw9ec1+NpWYEEevYfIrQFaeRA+ZPipQ1Dy
 4dA5l+WwUXE6wt0ZN+iIysQBi8tIbUaINTkYvb72ZHPG2gtxwayh1KVpblLsaxFCMnuC
 PM6IrubA5JKLKOONLDfYduVAs4oCJO6t3hYvaedThO0Ah1+MqZTXYt1NkZQNCs8XDuXo
 JOzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763163624; x=1763768424;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=JaMoFITufK00axnH0lWQZRqme6aABdPZCpaqMGs64fo=;
 b=Mi12NMLqFwKJkIiU4oIHtLdATGsW5iLjBRezsPv2OVHDgWR02ueCjyKYGwlMNIEk5N
 qj8qGzsyDukFpI8AkNdPYgZumjmCvnqQ6EAP0GGhAjvaTpaUVYBhI9J2JkKOq/mOptHC
 9FHPf2j+rBZXuyr3axl/0/KRhGgyUF03c+tJqFA7r/TACOAggG9+WKscAYM+fVliy3Ff
 9gHlelp24DybNcNQVCorRH7kwCEjf7Q9zcSTC5goPh1EVWcAj8rIZ75CxpC28o/qkyHK
 erDiEA8dU9sJtjpfpsxQPMuSqucNumz6yevyBjF0ImTvc1vy913WairgA7UpV7r5EAXc
 6r3g==
X-Gm-Message-State: AOJu0YwDpxQq6ixKmhWBo1GezNDI1ai7Xpcg8yczF0h8b2rOpvtsDwro
 zM8xoMuS+W62l4zvsBg87gxOoYR8g96iljWLiAqp9Es/onUU6VzjJoa7URr9eWOt
X-Gm-Gg: ASbGncusXRWWo3u0TxN0AfsxwzfdQC1ZwMkSNwFt+6yrqu2s4Zgq0lQigqDDXAlTGq5
 D4tbK23ZtEQP6sQk28UfGJEig18S0WBQbjAmmwM6gvUfsRVObbu2hg2WFtgYcDpmAk7292fsfJ3
 wkCPJDhsGVyzBTmYZZZGGX2FdIfxJ/sq7su0frRzVhO/HrZfj1Axaz1mqpE3mkT/+qYyNRJUrb0
 jPTAcVJ+G9Ng3ub4Bh/sWAB96b5xOSuPL4fudN4KC+Q+8AVzJmmYEPBH+Nv3cu5NYhzobsefSrA
 rHSHWrvgd51QAvX46sGkZUKfTotmkiwbqPGGlfWhp82+aD/p+5q8KGrSE8iMwE6gQdNtHvh5z0b
 OTfk9J+M0L/zTLQB8vyKNswYN4GYsuGsolysSO0lc79d5GH0Qwffp0XyEFguvHU2KeQCSSj0rgb
 fzbHZK9UU4WAPfasCo7mCm8sxCEaShXon1apQx19UzLriDsQdKVkgYzn8opVFEZA==
X-Google-Smtp-Source: AGHT+IGimE2vj1WiPzMioZTIx44oGJiUt198OXZq7dBLxYeChUkWPYHDUwcNhdOfmg5pS/ObUecsbQ==
X-Received: by 2002:a05:6638:c78c:10b0:5ab:c842:4922 with SMTP id
 8926c6da1cb9f-5b7c9c45ce8mr607904173.1.1763163624145; 
 Fri, 14 Nov 2025 15:40:24 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-199.cgn.imoncommunications.net. [204.144.198.199])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-5b7bd3113c3sm1443680173.34.2025.11.14.15.40.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Nov 2025 15:40:22 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v7 2/3] tests: Avoid Test Failure in erofs for label length
Date: Fri, 14 Nov 2025 17:40:09 -0600
Message-ID: <20251114234012.32925-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251114234012.32925-1-adhamilt@gmail.com>
References: <20251114234012.32925-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd36.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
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

UmVjZW50bHksIG1rZnMuZXJvZnMgYmVnYW4gdG8gZW5mb3JjZSB0aGF0IHRoZSBmaWxlIHN5c3Rl
bQpsYWJlbCBpcyAxNSBjaGFyYWN0ZXJzIG9yIGxlc3MgKGV4bHVkaW5nIE5VTEwgdGVybWluYXRv
cikuClRoaXMgY2F1c2VzIHRoZSBjdXJyZW50IGVyb2ZzIHRlc3QgaW4gR1JVQiB0byBmYWlsLiBS
ZWR1Y2UKdGhlIHRlc3QgbGFiZWwgdXNlZCB0byBmaXQgaW4gdGhpcyBsaW1pdCBhbGxvd2luZyB0
aGUgdGVzdAp0byB3b3JrIGFzIGV4cGVjdGVkLgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWls
dG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmll
bC5raXBlckBvcmFjbGUuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCA3
ICsrKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rlc3RzL3V0aWwv
Z3J1Yi1mcy10ZXN0ZXIuaW4KaW5kZXggMjMwMmMyYWIxLi41NGFkZDNiNzMgMTAwNjQ0Ci0tLSBh
L3Rlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRl
c3Rlci5pbgpAQCAtMzg2LDkgKzM4NiwxMiBAQCBmb3IgTE9HU0VDU0laRSBpbiAkKHJhbmdlICIk
TUlOTE9HU0VDU0laRSIgIiRNQVhMT0dTRUNTSVpFIiAxKTsgZG8KIAkJICAgIEZTTEFCRUw9Imc7
L1/DqeSPjOSQk+SPleSOm+SOvuSPtNC60LjRgiB1IgogCQkgICAgI0ZTTEFCRUw9Imc7L1/DqfCv
ppvwr6ad8J+YgdC60LjRgiB1IgogCQkgICAgOzsKLQkJIyBGUyBMSU1JVEFUSU9OOiByZWlzZXJm
cywgZXh0TiwgamZzIGFuZCBlcm9mcyBsYWJlbCBpcyBhdCBtb3N0IDE2IFVURi04IGNoYXJhY3Rl
cnMKLQkJeCJyZWlzZXJmc19vbGQiIHwgeCJyZWlzZXJmcyIgfCB4ImV4dCIqIHwgeCJsdm0iKiB8
IHgibHVrcyIqIHwgeCJtZHJhaWQiKiB8IHgiamZzIiB8IHgiamZzX2Nhc2VpbnMiIHwgeCJlcm9m
c18iKikKKwkJIyBGUyBMSU1JVEFUSU9OOiByZWlzZXJmcywgZXh0TiwgYW5kIGpmcyBsYWJlbCBp
cyBhdCBtb3N0IDE2IFVURi04IGNoYXJhY3RlcnMKKwkJeCJyZWlzZXJmc19vbGQiIHwgeCJyZWlz
ZXJmcyIgfCB4ImV4dCIqIHwgeCJsdm0iKiB8IHgibHVrcyIqIHwgeCJtZHJhaWQiKiB8IHgiamZz
IiB8IHgiamZzX2Nhc2VpbnMiKQogCQkgICAgRlNMQUJFTD0iZzsvw6nRgiDwr6ab8J+YgSI7Owor
CQkjIEZTIExJTUlUQVRJT046IGVyb2ZzIGxhYmVsIGlzIGF0IG1vc3QgMTUgVVRGLTggY2hhcmFj
dGVycworCQl4ImVyb2ZzXyIqKQorCQkgICAgRlNMQUJFTD0iZzsvw6kg8K+mm/CfmIEiOzsKIAkJ
IyBGUyBMSU1JVEFUSU9OOiBObyB1bmRlcnNjb3JlLCBzcGFjZSwgc2VtaWNvbG9uLCBzbGFzaCBv
ciBpbnRlcm5hdGlvbmFsIGNoYXJhY3RlcnMgaW4gVUZTKiBpbiBsYWJlbC4gTGltaXRlZCB0byAz
MiBVVEYtOCBjaGFyYWN0ZXJzCiAJCXgidWZzMSIgfCB4InVmczFfc3VuIiB8IHgidWZzMiIpCiAJ
CSAgICBGU0xBQkVMPSJncnVidGVzdCIiaWV1cnJ1Y25lbnJlZWl1cnVldXJld2YiOzsKLS0gCjIu
NDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
