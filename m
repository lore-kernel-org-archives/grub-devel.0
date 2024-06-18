Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5275CC27C4F
	for <grub-devel@archiver.kernel.org>; Tue, 18 Jun 2024 04:15:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJQFY-0003Hu-M4; Tue, 18 Jun 2024 00:15:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kyle.bader94@gmail.com>)
 id 1sJQFQ-0003GM-HL
 for grub-devel@gnu.org; Tue, 18 Jun 2024 00:15:09 -0400
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kyle.bader94@gmail.com>)
 id 1sJQFO-0004Mf-Pm
 for grub-devel@gnu.org; Tue, 18 Jun 2024 00:15:08 -0400
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-7041ed475acso3885966b3a.2
 for <grub-devel@gnu.org>; Mon, 17 Jun 2024 21:15:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718684104; x=1719288904; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sm6rtrII3veL1RVDmGyqXdoF2wqWhG49T3xAiZi9L5k=;
 b=C3tQOuSh8r92dteYdNqrcoJMb7CC8P75fsdgnlorGRa6rZkRplcqA9ojc3IOoY+p1q
 E/Sun81UtJ1qFhR4JyRm0ydGRv5OVqnd8MshFdSaoe0gk1lyS5XQ0gWo210rkrY9E1oe
 vLYdubx3XFn2YBNWyq5Il0uoUcRAN8hFIA6RFewk70/wrq9pDTot0H/3Q+Km/9wBaFzj
 TIHuHRi3QwYFsd1kLXQdRQOftRVntbyhCRxywW84l698/yFfa1E1JuciOtrrrMAyHGf4
 xOckAvyeDfedq37jqxWIJWMap8yI6Zgpbz69XmH+WDlAGTC7rDGr9DrNkNEVIptAbXpn
 eJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718684104; x=1719288904;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sm6rtrII3veL1RVDmGyqXdoF2wqWhG49T3xAiZi9L5k=;
 b=We3ijCOqCHf1QM1V85SU48asXi1pQbgONQUcxiq/1pzrsqVomYp+EY+uHXyb+d2fnl
 JFG6rkBElmAaZkqI5NWtYfRlKP7iBSBgj/VwMT6+EwlYyta7cFVUlGllJ+B8OiqTApo+
 JmZLXXZuvKVgD85yCgc8rzla6Rpt/fMB+slum4vb+ClVtWtx4vjXb7unAfLB9IuRYWjv
 cnFfKpSfMxUK0hWtZIhIBNemEOFBRDjVxs3IxLCIWLAZuOAZ15mncZddbNP/YcHvyIp3
 R2GdpBw7HA0M+zI1DciOK6+pEdkYloo3p5q6ebnyCLPVoU1MmmCM8mippoor+INxHbfM
 QBOQ==
X-Gm-Message-State: AOJu0YwbTHGYkwHi8UEezc1JzCUk4knex8omAzcrbB9JuuR+B4SaiBov
 rXP9VuIxLum6HxuSq+X+s/W2YXgF0PNxp0KyhpuPJyIJCuVLj+GTEkI5eA==
X-Google-Smtp-Source: AGHT+IF8fP9lHGsRzzoTeuJ0lvGuL2g1PN3QZavLPqg83ksWAeHhPFc7XUf0rI8ppJW3MY5GpqTj5Q==
X-Received: by 2002:a05:6a00:2716:b0:704:20b3:fe21 with SMTP id
 d2e1a72fcca58-705d714b66dmr10364330b3a.11.1718684103781; 
 Mon, 17 Jun 2024 21:15:03 -0700 (PDT)
Received: from bader-gaming-server.. ([2001:56a:7349:9800:ced8:4280:dd3a:228])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-705ccb6b27dsm8429011b3a.146.2024.06.17.21.15.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jun 2024 21:15:03 -0700 (PDT)
From: kbader94 <kyle.bader94@gmail.com>
To: grub-devel@gnu.org
Cc: kbader94 <kyle.bader94@gmail.com>
Subject: [PATCH v1 3/3] fb rotation - Add config option to grub-mkconfig to
 enable setting GRUB_FB_ROTATION in grub's config file. Setting
 GRUB_FB_ROTATION to 90, 180, 270, 'left', 'right',
 or 'inverted' will set the rotation for both grub AND linux. For linux,
 the changes are passed on to linux kernel entries if GRUB_GFXPAYLOAD_LINUX =
 'keep'.
Date: Mon, 17 Jun 2024 22:14:45 -0600
Message-Id: <20240618041445.12362-4-kyle.bader94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20240618041445.12362-1-kyle.bader94@gmail.com>
References: <20240618041445.12362-1-kyle.bader94@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=kyle.bader94@gmail.com; helo=mail-pf1-x42d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

Q2hhbmdlcyB0byBiZSBjb21taXR0ZWQ6Cgltb2RpZmllZDogICB1dGlsL2dydWItbWtjb25maWcu
aW4KCW1vZGlmaWVkOiAgIHV0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgoJbW9kaWZpZWQ6ICAgdXRp
bC9ncnViLmQvMTBfbGludXguaW4KClNpZ25lZC1vZmYtYnk6IGtiYWRlcjk0IDxreWxlLmJhZGVy
OTRAZ21haWwuY29tPgotLS0KIHV0aWwvZ3J1Yi1ta2NvbmZpZy5pbiAgICB8ICAxICsKIHV0aWwv
Z3J1Yi5kLzAwX2hlYWRlci5pbiB8IDE2ICsrKysrKysrKysrKysrKysKIHV0aWwvZ3J1Yi5kLzEw
X2xpbnV4LmluICB8IDMyICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAzIGZpbGVz
IGNoYW5nZWQsIDQ5IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25m
aWcuaW4gYi91dGlsL2dydWItbWtjb25maWcuaW4KaW5kZXggMzJjNDgwZGFlLi5iOTE1ZmNmMDAg
MTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgorKysgYi91dGlsL2dydWItbWtjb25m
aWcuaW4KQEAgLTI0Nyw2ICsyNDcsNyBAQCBleHBvcnQgR1JVQl9ERUZBVUxUIFwKICAgR1JVQl9E
SVNBQkxFX1JFQ09WRVJZIFwKICAgR1JVQl9WSURFT19CQUNLRU5EIFwKICAgR1JVQl9HRlhNT0RF
IFwKKyAgR1JVQl9GQl9ST1RBVElPTiBcCiAgIEdSVUJfQkFDS0dST1VORCBcCiAgIEdSVUJfVEhF
TUUgXAogICBHUlVCX0dGWFBBWUxPQURfTElOVVggXApkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQv
MDBfaGVhZGVyLmluIGIvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCmluZGV4IGY4NmI2OWJhZC4u
OTkwZmNlOWVkIDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KKysrIGIvdXRp
bC9ncnViLmQvMDBfaGVhZGVyLmluCkBAIC00Nyw2ICs0NywyMiBAQCBpZiBbIC1zIFwkcHJlZml4
L2dydWJlbnYgXTsgdGhlbgogICBsb2FkX2VudgogZmkKIEVPRgorCisjIFNldCBmYiByb3RhdGlv
biBmb3IgZ3J1YgoraWYgWyAieCRHUlVCX0ZCX1JPVEFUSU9OIiAhPSB4IF07IHRoZW4KKyAgICBj
YXNlICIke0dSVUJfRkJfUk9UQVRJT059IiBpbgorICAgICAgICBpbnZlcnRlZCB8IDE4MCkKKyAg
ICBlY2hvIHNldCByb3RhdGlvbj0xODAKKyAgICAgICAgICAgIDs7CisgICAgICAgIGxlZnQgfCA5
MCkKKyAgICBlY2hvIHNldCByb3RhdGlvbj05MAorICAgICAgICAgICAgOzsKKyAgICAgICAgcmln
aHQgfCAyNzApCisgICAgZWNobyBzZXQgcm90YXRpb249MjcwCisgICAgICAgICAgICA7OworICAg
IGVzYWMKK2ZpCisKIGlmIFsgIngkR1JVQl9CVVRUT05fQ01PU19BRERSRVNTIiAhPSAieCIgXTsg
dGhlbgogICAgIGNhdCA8PEVPRgogaWYgY21vc3Rlc3QgJEdSVUJfQlVUVE9OX0NNT1NfQUREUkVT
UyA7IHRoZW4KZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIGIvdXRpbC9ncnVi
LmQvMTBfbGludXguaW4KaW5kZXggY2MzOTNiZTdlLi42NzEzNzM4MzcgMTAwNjQ0Ci0tLSBhL3V0
aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCisrKyBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCkBAIC0x
MjAsMTAgKzEyMCw0MiBAQCBsaW51eF9lbnRyeSAoKQogCSAgJiYgZ3JlcCAtcXggIkNPTkZJR19W
VF9IV19DT05TT0xFX0JJTkRJTkc9eSIgIiR7Y29uZmlnfSIgMj4gL2Rldi9udWxsOyB0aGVuCiAJ
ICBlY2hvICIJc2V0IGdmeHBheWxvYWQ9a2VlcCIgfCBzZWQgInMvXi8kc3VibWVudV9pbmRlbnRh
dGlvbi8iCiAgICAgICBmaQorCisgICAgIyBTZXQgZmIgcm90YXRpb24gYnkgZGVmYXVsdAorICAg
IGNhc2UgIiR7R1JVQl9GQl9ST1RBVElPTn0iIGluCisgICAgaW52ZXJ0ZWQgfCAxODApCisgICAg
ICBhcmdzPSIkYXJncyBmYmNvbj1yb3RhdGU6MiIKKyAgICAgIDs7CisgICAgbGVmdCB8IDkwKQor
ICAgICAgYXJncz0iJGFyZ3MgZmJjb249cm90YXRlOjMiCisgICAgICA7OworICAgIHJpZ2h0IHwg
MjcwKQorICAgICAgYXJncz0iJGFyZ3MgZmJjb249cm90YXRlOjEiCisgICAgICA7OworICAgIGVz
YWMKKwogICBlbHNlCiAgICAgICBpZiBbICJ4JEdSVUJfR0ZYUEFZTE9BRF9MSU5VWCIgIT0geHRl
eHQgXTsgdGhlbgogCSAgZWNobyAiCWxvYWRfdmlkZW8iIHwgc2VkICJzL14vJHN1Ym1lbnVfaW5k
ZW50YXRpb24vIgogICAgICAgZmkKKworICAgIGlmIFsgIngkR1JVQl9HRlhQQVlMT0FEX0xJTlVY
IiA9ICJ4a2VlcCIgXTsgdGhlbgorCisgICAgICAjIFNldCBmYiByb3RhdGlvbiBpZiBnZnhwYXls
b2FkID09IGtlZXAKKyAgICAgIGNhc2UgIiR7R1JVQl9GQl9ST1RBVElPTn0iIGluCisgICAgICBp
bnZlcnRlZCB8IDE4MCkKKyAgICAgICAgYXJncz0iJGFyZ3MgZmJjb249cm90YXRlOjIiCisgICAg
ICAgIDs7CisgICAgICBsZWZ0IHwgOTApCisgICAgICAgIGFyZ3M9IiRhcmdzIGZiY29uPXJvdGF0
ZTozIgorICAgICAgICA7OworICAgICAgcmlnaHQgfCAyNzApCisgICAgICAgIGFyZ3M9IiRhcmdz
IGZiY29uPXJvdGF0ZToxIgorICAgICAgICA7OworICAgICAgZXNhYworCisgICAgZmkKKwogICAg
ICAgZWNobyAiCXNldCBnZnhwYXlsb2FkPSRHUlVCX0dGWFBBWUxPQURfTElOVVgiIHwgc2VkICJz
L14vJHN1Ym1lbnVfaW5kZW50YXRpb24vIgogICBmaQogCi0tIAoyLjM0LjEKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
