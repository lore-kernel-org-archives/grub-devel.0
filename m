Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4DB97CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 06:48:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4D5y-00062S-M2; Thu, 02 Oct 2025 02:47:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5i-00060E-3M
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:02 -0400
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5W-0006pe-QG
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:00 -0400
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-3f99ac9acc4so536474f8f.3
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 23:46:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759387602; x=1759992402; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7FsuiYdPKzYagq/jo5wgzDcmjKynZ4EqMCRc/LM1QsI=;
 b=VW3+Dl9bwCiBiiE8p+STRdSfeTSYsPCqg846lSbumxuNEkxe7cNSWkAPdKLjxnIO64
 awkKY3tbScvGb1j4M6bYL+vXvxBdZAE8T9oNnU45NaVsqvfAGBO3ACq3n3munljH3rL/
 AUTBV4Y9sGzNFe+hsnL2/jRIAvrhyu82dw9UmgphpQeCJKwKPJG2SSaRYtGJ79GAzfPb
 OyP0HJEE0dlk1ChvAVnyOLGaaxJK1HRhCxrlQi3oNCmLfi+9rmwMKhSZt+iHyyRitFY8
 ygOxAd0aFKDefMB9V6YApB8KVFUmMElfG1UNfO38cQ/pG4WO4NX4B2ghtKf1SDsi+D+c
 12Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759387602; x=1759992402;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7FsuiYdPKzYagq/jo5wgzDcmjKynZ4EqMCRc/LM1QsI=;
 b=gzUAT1AM4LamMEI21dtPEh5uhwjJzq78Pbc8L49M783LXpYdscrAn4bOGtdINT1/Pe
 at68x6YKYhjryMLkP/WJ+cdFQIrI/ifKrpqrGnzZmkIYEjPVTMP/bN3QwNI5rFnBjda+
 NqtPUE7B4hWmgtK0VDxZSCMq336IxWu/oXNKY46FNXenDjOUyZvufgjPSIGNverMA/hp
 HrH9emWjzcgo3xVDj8pTyls8rEumuQL9GYZEe23/vL1Ixi1ja0Kh4xrM95tLrf9jBUIu
 5uSXLcxjOMccGu5xn63P6GtimNB60BZMr62MP7t2vZbVUpmlg92smmKB0RszrggUqOzz
 PurA==
X-Gm-Message-State: AOJu0YzOSz88gG+6itioIFi+m50aCpq/7PaTDfXwm8OR8FDJVUjj60PZ
 MWb+MvPdMU1NUr2NCugDoJHcH51bDtr1b58Cb+MCQu/3APoiPQhzHOOelbK+dQQhNv3X4nJKFgP
 isu9ouRU=
X-Gm-Gg: ASbGncsCl2k6l3HKzi8PITsPQ2vnCqDmWksgnMZuj4plYSjY+LR8uqEPqxuvhq9ZZIc
 p0tZRoJXMCPkxZfYKCNp9nkNJ3D/SZqr4TLReEZ55w3AUYyVWrR9EWB3KTttoRP6NI+EU+UnM9d
 rKXskbigNOeUnT4e8WN1DOeMvg4ti8gYqcRAbjNqxOjXPbCqMnkY60Cc3WYMaxZIjAhKrkqPIdP
 j7ROlEIroB9S0MQYtwFyw60+9/g52uNzZc5MqyPTR5/xZGQxvp3bf4xBZ2HYA/w99ym3641Qaqd
 8dRV2vJVGAP6RTGO1x891ivWc8W4XNZCXw62bZbgdM1BXNZs1TD9EIt4gztduHj88tpWD9Qf7nD
 Ma65uWguvb4Wizg7YkralNGc4AK5nUhw/RDMDONchHo348zDEcpqIQ/2DSX7ncKqckzu7CcQNS0
 E6Lby3XJ1Kz3TfJC8tJSIX5qI68SukU4HLIvfgLk8=
X-Google-Smtp-Source: AGHT+IEhIc+40w4ZdjrJCISp650ceXQ+QECSiXExyCVSsvSk13QFqYAOLzBbwLsqZtb7DIjNJCHJDw==
X-Received: by 2002:a05:6000:2388:b0:3d4:f5c2:d805 with SMTP id
 ffacd0b85a97d-425577ea471mr4096106f8f.16.1759387601665; 
 Wed, 01 Oct 2025 23:46:41 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-39cc-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:39cc:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-28e8d1b8796sm14568995ad.77.2025.10.01.23.46.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 23:46:41 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 6/9] util/grub-editenv: wire list_variables to optional
 fs_envblk
Date: Thu,  2 Oct 2025 14:46:19 +0800
Message-ID: <20251002064622.154952-7-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251002064622.154952-1-mchang@suse.com>
References: <20251002064622.154952-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=mchang@suse.com; helo=mail-wr1-x429.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCB1cGRhdGVzIGxpc3RfdmFyaWFibGVzIHNvIHRoYXQgaXQgYWxzbyBwcmludHMg
ZW50cmllcyBmcm9tCnRoZSBleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayB3aGVuIG9uZSBpcyBw
cmVzZW50LiBUaGUgZnVuY3Rpb24gZmlyc3QKbGlzdHMgYWxsIHZhcmlhYmxlcyBmcm9tIHRoZSBm
aWxlIGJhc2VkIGVudmJsaywgdGhlbiBpdGVyYXRlcyBvdmVyIHRoZQpleHRlcm5hbCBlbnZibGsg
YW5kIHByaW50cyB0aG9zZSBhcyB3ZWxsLgoKVGhlIG91dHB1dCBmb3JtYXQgcmVtYWlucyB0aGUg
c2FtZSBhcyBiZWZvcmUuIFRoZSBjaGFuZ2UgbWFrZXMgaXQKcG9zc2libGUgdG8gaW5zcGVjdCB2
YXJpYWJsZXMgcmVnYXJkbGVzcyBvZiB3aGV0aGVyIHRoZXkgYXJlIHN0b3JlZCBpbgp0aGUgZmls
ZSBlbnZibGsgb3IgaW4gdGhlIHJlc2VydmVkIGJsb2NrLgoKU2lnbmVkLW9mZi1ieTogTWljaGFl
bCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBh
MTNAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5p
Ym0uY29tPgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5p
Ym0uY29tPgotLS0KIHV0aWwvZ3J1Yi1lZGl0ZW52LmMgfCA3ICsrKysrKysKIDEgZmlsZSBjaGFu
Z2VkLCA3IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVudi5jIGIv
dXRpbC9ncnViLWVkaXRlbnYuYwppbmRleCBhZDMwODg0NzUuLjAxNzQ5MjE0MCAxMDA2NDQKLS0t
IGEvdXRpbC9ncnViLWVkaXRlbnYuYworKysgYi91dGlsL2dydWItZWRpdGVudi5jCkBAIC0zMzUs
MTAgKzMzNSwxNyBAQCBzdGF0aWMgdm9pZAogbGlzdF92YXJpYWJsZXMgKGNvbnN0IGNoYXIgKm5h
bWUpCiB7CiAgIGdydWJfZW52YmxrX3QgZW52YmxrOworICBncnViX2VudmJsa190IGVudmJsa19m
cyA9IE5VTEw7CiAKICAgZW52YmxrID0gb3Blbl9lbnZibGtfZmlsZSAobmFtZSk7CisgIGdydWJf
ZW52YmxrX2l0ZXJhdGUgKGVudmJsaywgJmVudmJsa19mcywgcmVhZF9lbnZibGtfZnMpOwogICBn
cnViX2VudmJsa19pdGVyYXRlIChlbnZibGssIE5VTEwsIHByaW50X3Zhcik7CiAgIGdydWJfZW52
YmxrX2Nsb3NlIChlbnZibGspOworICBpZiAoZW52YmxrX2ZzICE9IE5VTEwpCisgICAgeworICAg
ICAgZ3J1Yl9lbnZibGtfaXRlcmF0ZSAoZW52YmxrX2ZzLCBOVUxMLCBwcmludF92YXIpOworICAg
ICAgZ3J1Yl9lbnZibGtfY2xvc2UgKGVudmJsa19mcyk7CisgICAgfQogfQogCiBzdGF0aWMgdm9p
ZAotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
