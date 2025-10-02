Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2DC4ACAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 06:49:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4D6U-0006Bc-Gp; Thu, 02 Oct 2025 02:47:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5m-00061M-P9
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:11 -0400
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5h-0006u6-UM
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:06 -0400
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-46e29d65728so3833425e9.3
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 23:46:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759387609; x=1759992409; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=LXgWE499MzWOPitHSHEh585Kget3kO16b+A5RYxTWEQ=;
 b=BrmJlfaov437oaIiGistiaI0kWy9NWdkIpdL7ojqG22bvSGtHOpshyyXhgucI+U+3Q
 rWu2RkSrefvvjEj1SxFQPQF81K87MAWzTMheeAB1c1VoaGMaXezEmuSxPid3WBBzRDLK
 i+ODwpQzO9T/2VFs+bdS8mTt3Fa2Cl3c21nPxAOI7Ts/hWPkW3VRMXMvHz93+v30rsmB
 3WBAHumM09QA9U6p7SF70E3JQxTnGFThXAbK1GrPvdb9jzxNQcCRqs+01KHT2E9fO/WH
 q6a6sDahTnhBZG58DtelLeNBaVNDkAtsi+ToMpbasoW5E5PA5YF5T1gidGuooBoV5AbS
 sypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759387609; x=1759992409;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=LXgWE499MzWOPitHSHEh585Kget3kO16b+A5RYxTWEQ=;
 b=raIdv48qPc6ZcjeYWWYEcsZICuqkrAdeHR1A74RaHeegNeTjBHhWbtxPA7jOx7MDYj
 fmb/8tlvp5UF0cI0uQrom2rXGed760QRakCL+czQDbLGXHDuNfSRn8g1VvWccDBprUI5
 gfvkvwzuuzCGha7KO0PL12JQGxk/SJOP+SedS35wr5YZDdzV0n3SHjekE8IhfRbIzMDX
 pCG22OATOyYc9Oox2GrjVs3syV76vVSej+6sASAWWlMBQLW/4RuFMTTjzvC2UCuDR2GH
 DkmXDKQmb1DfFMcY7skIP/n1HPzo6st6uCIc9wTjnBI+aFh2QI9Q6JqyiibFgrWMcxih
 iKGg==
X-Gm-Message-State: AOJu0YwlB5mxiuKdMK8iq7wDcA/sXZvuXKmdibQ5t38rjVUxyR8lnPEZ
 NmjhroYEmJmXTmB4Ts4CjOvIxHKIxlIROoTyY8xPKrOCgPqbhswICfDwoDsC7XjmbaG0Mkld4T9
 6oJcnano=
X-Gm-Gg: ASbGncufIG9bu8S4z14SLVyTGb5OSjbhQVSthMe/8S5aA4ajvGNmZl7J2X0fRBRMNPF
 KcMhIdx71On06Yl6SrjDO72XUU9WeGVzgfVJaWxLvU83NuPv3QJYeSul6/l63WVCO3KgxA9V2D4
 SP+R3DccDrCHCq5IP+mWWz5UQ+xmmANMIqxTMAN0bqi5gfZUXljCQEmOzyxF01GPcYPCdzytiTw
 v059mpSbdP27a7fhmVoUNTVkWe/VpuxdNsATol1gL/JekGRY8WUGpChNTyOIy0tSWA2PmJhKppT
 y7qG6aWa5XKW0WcoAhPu9vm3+XXpK2p4386sVQaOKLA2c73tZWbYb9OyWnt2YxXylvks7YDYyDg
 li38Y2KngShTqkYpRtK00Y8Ih45L5FtjNjzEMq9uJNag1pr+b+3nIaCQFjVM7NoIWJo9774poFq
 srykLGt2BZUhHuT5sk22QWXsfmTxUT7BkAiLJx19g=
X-Google-Smtp-Source: AGHT+IE2N5Aj4g8Gd5HWBgcaOKZYZ7jx4IQDgrQ6T/29xXKEEVFCMb3ic/ANxEXUMR/0NG87+0TQLw==
X-Received: by 2002:a05:6000:2012:b0:406:87ba:997c with SMTP id
 ffacd0b85a97d-4255780bd6amr4786441f8f.40.1759387609299; 
 Wed, 01 Oct 2025 23:46:49 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-39cc-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:39cc:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-78b01f9cd3bsm1503625b3a.4.2025.10.01.23.46.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 23:46:48 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 9/9] docs: add Btrfs env block and special env vars
Date: Thu,  2 Oct 2025 14:46:22 +0800
Message-ID: <20251002064622.154952-10-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251002064622.154952-1-mchang@suse.com>
References: <20251002064622.154952-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXBkYXRlIGdydWIudGV4aSB0byBkZXNjcmliZSB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQgYmxv
Y2sgaW4gdGhlCnJlc2VydmVkIGFyZWEgb2YgQnRyZnMgaGVhZGVyIHVzZWQgZm9yIGdydWItcmVi
b290IGFuZCBzYXZlZGVmYXVsdCwgYW5kCmFkZCBhIHNlY3Rpb24gZG9jdW1lbnRpbmcgdGhlIHNh
dmVkX2VudHJ5LCBuZXh0X2VudHJ5LCBhbmQgZW52X2Jsb2NrCnZhcmlhYmxlcy4KClNpZ25lZC1v
ZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5lYWwg
R29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDYwICsrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hh
bmdlZCwgNjAgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9j
cy9ncnViLnRleGkKaW5kZXggMzRiMzQ4NGRjLi42ZmZiM2EzNzAgMTAwNjQ0Ci0tLSBhL2RvY3Mv
Z3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhpCkBAIC0zMjcxLDYgKzMyNzEsNyBAQCBHUlVC
LiAgT3RoZXJzIG1heSBiZSB1c2VkIGZyZWVseSBpbiBHUlVCIGNvbmZpZ3VyYXRpb24gZmlsZXMu
CiBAbWVudQogKiBTcGVjaWFsIGVudmlyb25tZW50IHZhcmlhYmxlczo6CiAqIEVudmlyb25tZW50
IGJsb2NrOjoKKyogU3BlY2lhbCBlbnZpcm9ubWVudCBibG9jayB2YXJpYWJsZXM6OgogQGVuZCBt
ZW51CiAKIApAQCAtMzg2OCw5ICszODY5LDY4IEBAIEZvciBzYWZldHkgcmVhc29ucywgdGhpcyBz
dG9yYWdlIGlzIG9ubHkgYXZhaWxhYmxlIHdoZW4gaW5zdGFsbGVkIG9uIGEgcGxhaW4KIGRpc2sg
KG5vIExWTSBvciBSQUlEKSwgdXNpbmcgYSBub24tY2hlY2tzdW1taW5nIGZpbGVzeXN0ZW0gKG5v
IFpGUyksIGFuZAogdXNpbmcgQklPUyBvciBFRkkgZnVuY3Rpb25zIChubyBBVEEsIFVTQiBvciBJ
RUVFMTI3NSkuCiAKK09uIEJ0cmZzIGZpbGVzeXN0ZW1zLCBhIHJlc2VydmVkIGFyZWEgaW4gdGhl
IGZpbGVzeXN0ZW0gaGVhZGVyIG1heSBiZSB1c2VkIHRvCitzdG9yZSB0aGUgZW52aXJvbm1lbnQg
YmxvY2suIFRoaXMgc3RhdGljIGJsb2NrIGF2b2lkcyB0aGUgcHJvYmxlbXMgb2YgdXBkYXRpbmcK
K2Egbm9ybWFsIGZpbGUgb24gYSBjb3B5LW9uLXdyaXRlIGZpbGVzeXN0ZW0sIHdoZXJlIHdyaXRp
bmcgcmF3IGJsb2NrIGlzIG5vdAorc3RhYmxlIGFuZCByZXF1aXJlcyBtZXRhZGF0YSB1cGRhdGUu
IFRoZSByZXNlcnZlZCBhcmVhIHByb3ZpZGVzIGEgZml4ZWQKK2xvY2F0aW9uIHRoYXQgR1JVQiBj
YW4gdXBkYXRlIGRpcmVjdGx5LCBhbGxvd2luZyBjb21tYW5kcyBzdWNoIGFzCitAY29tbWFuZHtn
cnViLXJlYm9vdH0gYW5kIEBzYW1we0dSVUJfU0FWRURFRkFVTFR9IHRvIGZ1bmN0aW9uIGNvcnJl
Y3RseSBvbgorQnRyZnMgdm9sdW1lcy4KKwogQGNvbW1hbmR7Z3J1Yi1ta2NvbmZpZ30gdXNlcyB0
aGlzIGZhY2lsaXR5IHRvIGltcGxlbWVudAogQHNhbXB7R1JVQl9TQVZFREVGQVVMVH0gKEBweHJl
ZntTaW1wbGUgY29uZmlndXJhdGlvbn0pLgogCisKK0Bub2RlIFNwZWNpYWwgZW52aXJvbm1lbnQg
YmxvY2sgdmFyaWFibGVzCitAc2VjdGlvbiBTcGVjaWFsIGVudmlyb25tZW50IGJsb2NrIHZhcmlh
YmxlcworCitUaGVzZSBzcGVjaWFsIHZhcmlhYmxlcyBhcmUgdXN1YWxseSB3cml0dGVuIHRvIHRo
ZSBlbnZpcm9ubWVudCBibG9jaworKEBweHJlZntFbnZpcm9ubWVudCBibG9ja30pIHRvIGN1c3Rv
bWl6ZSB0aGUgYmVoYXZpb3Igb2YgQGZpbGV7Z3J1Yi5jZmd9CitnZW5lcmF0ZWQgYnkgQGNvbW1h
bmR7Z3J1Yi1ta2NvbmZpZ30uCisKK0BtZW51CisqIHNhdmVkX2VudHJ5OjoKKyogbmV4dF9lbnRy
eTo6CisqIGVudl9ibG9jazo6CitAZW5kIG1lbnUKKworCitAbm9kZSBzYXZlZF9lbnRyeQorQHN1
YnNlY3Rpb24gc2F2ZWRfZW50cnkKKworVGhlIEB2YXJ7c2F2ZWRfZW50cnl9IHZhcmlhYmxlIHNl
dHMgdGhlIGRlZmF1bHQgYm9vdCBlbnRyeSBpbiBAZmlsZXtncnViLmNmZ30KK2NyZWF0ZWQgYnkg
QGNvbW1hbmR7Z3J1Yi1ta2NvbmZpZ30uIEl0IGNhbiBiZSBzZXQgd2l0aAorQGNvbW1hbmR7Z3J1
Yi1zZXQtZGVmYXVsdH0gdG8gY2hvb3NlIGEgZGVmYXVsdCBlbnRyeSwgb3IgYXQgcnVudGltZSB3
aXRoIHRoZQorQGNvZGV7c2F2ZWRlZmF1bHR9IGZ1bmN0aW9uIGluIGdydWIuY2ZnIHRvIHNhdmUg
dGhlIGN1cnJlbnQgZW50cnkgYXMgdGhlIG5ldworZGVmYXVsdC4gVGhpcyBtYXkgcmVxdWlyZSB3
cml0ZSBhY2Nlc3MgYnkgR1JVQi4KKworCitAbm9kZSBuZXh0X2VudHJ5CitAc3Vic2VjdGlvbiBu
ZXh0X2VudHJ5CisKK1RoZSBAdmFye25leHRfZW50cnl9IHZhcmlhYmxlIHNldHMgdGhlIGJvb3Qg
ZW50cnkgZm9yIHRoZSBuZXh0IGJvb3Qgb25seS4gQWZ0ZXIKK2l0IGlzIHVzZWQsIEdSVUIgY2xl
YXJzIHRoZSB2YWx1ZSBzbyBpdCBpcyBub3QgcmV1c2VkLiBUaGlzIHJlcXVpcmVzIHdyaXRlCith
Y2Nlc3MgdG8gdGhlIGVudmlyb25tZW50IGJsb2NrIChAcHhyZWZ7RW52aXJvbm1lbnQgYmxvY2t9
KSBhdCBydW50aW1lLiBUaGUKK0Bjb21tYW5ke2dydWItcmVib290fSBjb21tYW5kIGlzIHVzdWFs
bHkgdXNlZCBpbnN0ZWFkIG9mIGNoYW5naW5nIHRoaXMgdmFyaWFibGUKK2RpcmVjdGx5LgorCisK
K0Bub2RlIGVudl9ibG9jaworQHN1YnNlY3Rpb24gZW52X2Jsb2NrCisKK0lmIHRoZSBmaWxlc3lz
dGVtIGlzIEJ0cmZzIGFuZCB0aGUgZGlzayBpcyBub3QgYW4gYWJzdHJhY3RlZCBkZXZpY2Ugc3Vj
aCBhcworTFZNLCBSQUlELCBvciBlbmNyeXB0aW9uLCB0aGUgcmVzZXJ2ZWQgc3BhY2UgaW4gdGhl
IEJ0cmZzIGhlYWRlciBjYW4gYmUgdXNlZCBhcwordGhlIGVudmlyb25tZW50IGJsb2NrIChAcHhy
ZWZ7RW52aXJvbm1lbnQgYmxvY2t9KS4gVGhpcyBwcm92aWRlcyBhIGZpeGVkIHJhdworYmxvY2sg
dGhhdCBHUlVCIGNhbiByZWxpYWJseSB3cml0ZSB0by4gVGhlIEB2YXJ7ZW52X2Jsb2NrfSByZWNv
cmRzIHRoaXMKK2xvY2F0aW9uIGluIEdSVUIgYmxvY2tsaXN0IHN5bnRheCAoQHB4cmVme0Jsb2Nr
IGxpc3Qgc3ludGF4fSkgc28gdGhhdAorQGNvbW1hbmR7Z3J1Yi1lZGl0ZW52fSBhbmQgQGZpbGV7
Z3J1Yi5jZmd9IGtub3cgaG93IHRvIGFjY2VzcyBhbmQgdXNlIHRoZQorZXh0ZXJuYWwgcmF3IGJs
b2NrLgorCitUaGlzIHZhcmlhYmxlIGlzIGluaXRpYWxpemVkIHdoZW4gQGZpbGV7Z3J1YmVudn0g
aXMgZmlyc3QgY3JlYXRlZCBieQorQGNvbW1hbmR7Z3J1Yi1lZGl0ZW52fSBhbmQgaXMgdHJlYXRl
ZCBhcyByZWFkLW9ubHkgdG8gYXZvaWQgYmVpbmcgb3ZlcndyaXR0ZW4KK3dpdGggYW4gdW5wcmVk
aWN0YWJsZSB2YWx1ZS4KKworCiBAbm9kZSBNb2R1bGVzCiBAY2hhcHRlciBNb2R1bGVzCiAKLS0g
CjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
