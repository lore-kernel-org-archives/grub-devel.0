Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 418D4CA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 06:59:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utKyr-00033S-1m; Tue, 02 Sep 2025 02:59:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKyp-00033F-Mg
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:58:59 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKyn-00038U-HR
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:58:59 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-3cbe70a7923so3914633f8f.2
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 23:58:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756796334; x=1757401134; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=QKt4ZYpkIcAzmqyYbLqnfppQtqUVeOIq1B3WugPjiz4=;
 b=K9d+OTVmaJHbvkl4+P/LlABAcRy6fFh3bKGIbeqxyeCUbNK56t3bRqfs5CB/tHtjtz
 byLqzWoGmNJc37FgQdAcmRpWu9+7YpAzee67r7hNseVt6pLdwj6+N1Y0yuuX7mXI/NgM
 tCmw49FdVFIwJ2nNXUeAod/yNflyjnPfrImGQPGZFHlMmlCjz9zO4Ni+TR/31U2hx11K
 nkd/8RISb+lHlH+yEReeq4O/vrfIGTQgZMUQx8HZMSGt1jBgxfi1S4Nd+Gqf3dCYtZp+
 Uwtu8AKfxgnJ8CGy+K5dL8xwN86kPsNSGLLki3700K5B4VGeg8yUFC5WEFD6VNckTqN2
 RsVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756796334; x=1757401134;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=QKt4ZYpkIcAzmqyYbLqnfppQtqUVeOIq1B3WugPjiz4=;
 b=nTS7G+zUAwy3XF+qZiw7fFihQppZgDSOd/MjyRKoudJ7l8Aiou+KJP6jR9rZ/0teoo
 8F1AQxvl3gWgIIeIJ3rM3WlptlOh2e24ha08F1re8HErMysOkhvfYgehM2OVd9sQjCyj
 wUCi+nEerU9jgBfXdJGCmKUyb6EMVTBz1pWilMiOlYjMLLPK6559C9vGe175PSgiGTCz
 /YcNTZrbLR4aLAyuACNTYeK6UPWWWo56HiqxTjC3iRmqPBtkfVqzRlBtY+DB15q6Ke0K
 eWJZ4kizVx3GKHrAY/AV8Sv+s7Ce4kJvtzYt/RjP19Io7nxpfCpupJMNKKXHCdcoZ14t
 +7+Q==
X-Gm-Message-State: AOJu0YzdaCNFTiIGsPlo0g+wSi6xTNcHtVo0/S1iJXlt3GG58+bmrXgS
 5bdCmeZrrnwgK7eNEfmVmrLaP/3cuWQotKMRTwKBV8cTnMXWIku+EZSTLcpZIgsbzdEgc3oKjh5
 p0ChJ
X-Gm-Gg: ASbGnctVZOZ4RmfSjPnZal/FsLayFujOSDsmPbiJDHa1P8R9W541DDw6p6+D/oul4ig
 4rCnGq3EOxGperxDnTrTYn1Fkqb7m1iq2Ld0ca8I3oIK67V5BZDwoqcEJHoK+szKJCLAUFX8Us6
 zuo9s/w7rp2BCvYh5Jv8iX2+1VPhejCWG4e2R90BUotP4ndiUiN5Woy5CwPWCljGh+Tlou9YgDg
 CdlBlV/5hHY7WF/J3efkZDPy8khw/jS2ZDEJD3sdD2945OGVbnitf+egZ7D4vK4ZymSN/MJKwJu
 fE36iJ5IL9B8fCqK18mU9iQ6E8AE9i78UuGSYMqRm8hgN8jf2cWGlOA5B5YAMEXbFyKGWJqMleK
 gmH6EZUuQuuloOSg+EnPCE3SfFbPtqXkGdgTmV+i3XTa68qjFph4fHBSSCcGS3YbKqX+6ZXQ4tD
 ntpB05EPtsAtmu0T8=
X-Google-Smtp-Source: AGHT+IHc0gckdnX3KIN6Kl3RXP1yrsZbdKIOh7fwc3KGfnJfBhBgwvYCyfgN47p72ZHTa9OSQVGP/g==
X-Received: by 2002:a5d:43c7:0:b0:3d9:f3c3:6b92 with SMTP id
 ffacd0b85a97d-3d9f3c36efbmr641737f8f.17.1756796334326; 
 Mon, 01 Sep 2025 23:58:54 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f28d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f28d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-327daeeca1csm13053859a91.25.2025.09.01.23.58.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 23:58:53 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2] tcp: Fix TCP port number reused on reboot
Date: Tue,  2 Sep 2025 14:58:50 +0800
Message-ID: <20250902065850.222101-1-mchang@suse.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=mchang@suse.com; helo=mail-wr1-x434.google.com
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
Cc: Michael Chang <mchang@suse.com>, Enno Gotthold <egotthold@suse.com>,
 Michal Suchanek <msuchanek@suse.de>, Avnish Chouhan <avnish@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R1JVQidzIFRDUCBzdGFjayBhc3NpZ25zIHNvdXJjZSBwb3J0cyBmb3Igb3V0Z29pbmcgY29ubmVj
dGlvbnMgc3RhcnRpbmcKYXQgMjE1NTAgYW5kIGluY3JlbWVudHMgc2VxdWVudGlhbGx5IGJ5IDEg
KGUuZy4sIDIxNTUwLCAyMTU1MSwgLi4uKS4KV2hpbGUgdGhpcyBnZW5lcmFsbHkgd29ya3MsIGl0
IGNhbiBsZWFkIHRvIGZhaWx1cmVzIGlmIHRoZSBzeXN0ZW0KcmVib290cyByYXBpZGx5IGFuZCBy
ZXVzZXMgdGhlIHNhbWUgc291cmNlIHBvcnQgdG9vIHNvb24uCgpUaGlzIGlzc3VlIHdhcyBvYnNl
cnZlZCBvbiBwb3dlcnBjLWllZWUxMjc1IHBsYXRmb3JtcyB1c2luZyBDQVMgKENsaWVudApBcmNo
aXRlY3R1cmUgU3VwcG9ydCkgcmVib290LiBJbiBzdWNoIGNhc2VzLCBsb2FkaW5nIHRoZSBpbml0
cmQgb3ZlcgpIVFRQIG1heSBmYWlsIHdpdGggY29ubmVjdGlvbiB0aW1lb3V0cy4gUGFja2V0IGNh
cHR1cmVzIHNob3cgdGhlIGZhaWxlZApjb25uZWN0aW9ucyBhcmUgZmxhZ2dlZCBhcyAiVENQIFBv
cnQgTnVtYmVyIFJldXNlZCIgYnkgV2lyZXNoYXJrLgoKVGhlIHJvb3QgY2F1c2UgaXMgdGhhdCBH
UlVCIHJldXNlcyB0aGUgc2FtZSBwb3J0IHNob3J0bHkgYWZ0ZXIgcmVib290LAp3aGlsZSB0aGUg
c2VydmVyIG1heSBzdGlsbCBiZSB0cmFja2luZyB0aGUgcHJldmlvdXMgY29ubmVjdGlvbiBpbgpU
SU1FX1dBSVQuIFRoaXMgY2FuIHJlc3VsdCBpbiB0aGUgc2VydmVyIHJlamVjdGluZyB0aGUgY29u
bmVjdGlvbgphdHRlbXB0IG9yIHJlc3BvbmRpbmcgd2l0aCBhIHN0YWxlIEFDSyBvciBSU1QsIGxl
YWRpbmcgdG8gaGFuZHNoYWtlCmZhaWx1cmUuCgpUaGlzIHBhdGNoIGZpeGVzIHRoZSBpc3N1ZSBi
eSBpbnRyb2R1Y2luZyBhIHRpbWUgYmFzZWQgc291cmNlIHBvcnQKc2VsZWN0aW9uIHN0cmF0ZWd5
LiBJbnN0ZWFkIG9mIGFsd2F5cyBzdGFydGluZyBmcm9tIHBvcnQgMjE1NTAsIEdSVUIgbm93CmNv
bXB1dGVzIGFuIGluaXRpYWwgYmFzZSBwb3J0IGJhc2VkIG9uIHRoZSBjdXJyZW50IFJUQyB0aW1l
LCBkaXZpZGVkCmludG8gNSBtaW51dGUgd2luZG93cy4gVGhlIHB1cnBvc2Ugb2YgdGhpcyB0aW1l
IGJhc2VkIHN0cmF0ZWd5IGlzIHRvCmVuc3VyZSB0aGF0IEdSVUIgYXZvaWRzIHJldXNpbmcgdGhl
IHNhbWUgc291cmNlIHBvcnQgd2l0aGluIGEgNSBtaW51dGUKd2luZG93LCB0aGVyZWJ5IHByZXZl
bnRpbmcgY29sbGlzaW9ucyB3aXRoIHN0YWxlIHNlcnZlciBzaWRlIGNvbm5lY3Rpb24KdHJhY2tp
bmcgdGhhdCBjb3VsZCBpbnRlcmZlcmUgd2l0aCBhIG5ldyBUQ1AgaGFuZHNoYWtlLgoKQSBzdGVw
IHNpemUgb2YgOCBlbnN1cmVzIHRoYXQgdGhlIHNhbWUgcG9ydCB3aWxsIG5vdCBiZSByZXVzZWQg
YWNyb3NzCnJlYm9vdHMgdW5sZXNzIEdSVUIgb3BlbnMgbW9yZSB0aGFuIDggVENQIGNvbm5lY3Rp
b25zIHBlciBzZWNvbmQgb24KYXZlcmFnZSwgc29tZXRoaW5nIHRoYXQgaXMgaGlnaGx5IHVubGlr
ZWx5LiBJbiB0eXBpY2FsIHVzYWdlLCBhIEdSVUIKYm9vdCBjeWNsZSBsYXN0cyBhYm91dCAxNSBz
ZWNvbmRzIGFuZCBtYXkgb3BlbiBmZXdlciB0aGFuIDEwMApjb25uZWN0aW9ucyB0b3RhbCwgd2Vs
bCBiZWxvdyB0aGUgcmV1c2UgdGhyZXNob2xkLiBUaGlzIG1ha2VzIHRoZQphcHByb2FjaCByb2J1
c3QgYWdhaW5zdCBzaG9ydCByZWJvb3QgaW50ZXJ2YWxzIHdoaWxlIGtlZXBpbmcgdGhlIGxvZ2lj
CnNpbXBsZSBhbmQgZGV0ZXJtaW5pc3RpYy4KClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcg
PG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFr
YXJAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvbmV0L3RjcC5jIHwgMzkgKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMzggaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9uZXQvdGNwLmMg
Yi9ncnViLWNvcmUvbmV0L3RjcC5jCmluZGV4IDkzZGVlMGNhYS4uZDBjYzYwMmRjIDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvbmV0L3RjcC5jCisrKyBiL2dydWItY29yZS9uZXQvdGNwLmMKQEAgLTIy
LDYgKzIyLDcgQEAKICNpbmNsdWRlIDxncnViL25ldC9uZXRidWZmLmg+CiAjaW5jbHVkZSA8Z3J1
Yi90aW1lLmg+CiAjaW5jbHVkZSA8Z3J1Yi9wcmlvcml0eV9xdWV1ZS5oPgorI2luY2x1ZGUgPGdy
dWIvZGF0ZXRpbWUuaD4KIAogI2RlZmluZSBUQ1BfU1lOX1JFVFJBTlNNSVNTSU9OX1RJTUVPVVQg
R1JVQl9ORVRfSU5URVJWQUwKICNkZWZpbmUgVENQX1NZTl9SRVRSQU5TTUlTU0lPTl9DT1VOVCBH
UlVCX05FVF9UUklFUwpAQCAtNTUyLDYgKzU1MywzNiBAQCBncnViX25ldF90Y3BfYWNjZXB0IChn
cnViX25ldF90Y3Bfc29ja2V0X3Qgc29jaywKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9CiAK
Ky8qCisgKiBEZXJpdmUgYSB0aW1lLWJhc2VkIHNvdXJjZSBwb3J0IHRvIGF2b2lkIHJldXNpbmcg
dGhlIHNhbWUgcG9ydCBhY3Jvc3MKKyAqIHJlYm9vdHMuIFRoaXMgaGVscHMgcHJldmVudCBmYWls
dXJlcyBjYXVzZWQgYnkgc2VydmVyIHNpZGUgVENQIHN0YXRlIChlLmcuCisgKiBUSU1FX1dBSVQp
IGZyb20gaW50ZXJmZXJpbmcgd2l0aCBuZXcgY29ubmVjdGlvbnMgdXNpbmcgdGhlIHNhbWUgc29j
a2V0LgorICoKKyAqIFRoZSBiYXNlIHBvcnQgc3RhcnRzIGF0IDIxNTUwIGFuZCBpbmNyZW1lbnRz
IGV2ZXJ5IHNlY29uZCBieSA4IGFjcm9zcyBhIDUKKyAqIG1pbnV0ZSB3aW5kb3cgKDMwMCBzZWNv
bmRzKSwgZ2l2aW5nIDI0MDAgcG9zc2libGUgZGlzdGluY3QgYmFzZSBwb3J0cyBwZXIKKyAqIHdp
bmRvdy4gSW4gdHlwaWNhbCBHUlVCIHVzYWdlLCB0aGUgbnVtYmVyIG9mIGNvbm5lY3Rpb25zIHBl
ciBib290IGlzIHNtYWxsLAorICogc28gcmV1c2UgaXMgZWZmZWN0aXZlbHkgYXZvaWRlZC4KKyAq
Lworc3RhdGljIGdydWJfdWludDE2X3QKK2dldF9pbml0aWFsX2Jhc2VfcG9ydCAodm9pZCkKK3sK
KyAgZ3J1Yl9lcnJfdCBlcnI7CisgIHN0cnVjdCBncnViX2RhdGV0aW1lIGRhdGU7CisgIGdydWJf
aW50NjRfdCB0ID0gMDsKKyAgZ3J1Yl91aW50NjRfdCByID0gMDsKKworICBlcnIgPSBncnViX2dl
dF9kYXRldGltZSAoJmRhdGUpOworICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUgfHwgIWdydWJf
ZGF0ZXRpbWUydW5peHRpbWUgKCZkYXRlLCAmdCkpCisgICAgeworICAgICAgZ3J1Yl9lcnJubyA9
IEdSVUJfRVJSX05PTkU7CisgICAgICByZXR1cm4gMjE1NTA7CisgICAgfQorCisgIGdydWJfZGl2
bW9kNjQgKHQsIDMwMCwgJnIpOworCisgIHJldHVybiAyMTU1MCArIChyIDw8IDMpOworfQorCiBn
cnViX25ldF90Y3Bfc29ja2V0X3QKIGdydWJfbmV0X3RjcF9vcGVuIChjaGFyICpzZXJ2ZXIsCiAJ
CSAgIGdydWJfdWludDE2X3Qgb3V0X3BvcnQsCkBAIC01NjksMTMgKzYwMCwxOSBAQCBncnViX25l
dF90Y3Bfb3BlbiAoY2hhciAqc2VydmVyLAogICBzdHJ1Y3QgZ3J1Yl9uZXRfbmV0d29ya19sZXZl
bF9pbnRlcmZhY2UgKmluZjsKICAgZ3J1Yl9uZXRfbmV0d29ya19sZXZlbF9hZGRyZXNzX3QgZ2F0
ZXdheTsKICAgZ3J1Yl9uZXRfdGNwX3NvY2tldF90IHNvY2tldDsKLSAgc3RhdGljIGdydWJfdWlu
dDE2X3QgaW5fcG9ydCA9IDIxNTUwOworICBzdGF0aWMgZ3J1Yl91aW50MTZfdCBpbl9wb3J0Owog
ICBzdHJ1Y3QgZ3J1Yl9uZXRfYnVmZiAqbmI7CiAgIHN0cnVjdCB0Y3BoZHIgKnRjcGg7CiAgIGlu
dCBpOwogICBncnViX3VpbnQ4X3QgKm5iZDsKICAgZ3J1Yl9uZXRfbGlua19sZXZlbF9hZGRyZXNz
X3QgbGxfdGFyZ2V0X2FkZHI7CiAKKyAgaWYgKCFpbl9wb3J0KQorICAgIHsKKyAgICAgIGluX3Bv
cnQgPSBnZXRfaW5pdGlhbF9iYXNlX3BvcnQgKCk7CisgICAgICBncnViX2RwcmludGYgKCJuZXQi
LCAiYmFzZSBwb3J0OiAlZFxuIiwgaW5fcG9ydCk7CisgICAgfQorCiAgIGVyciA9IGdydWJfbmV0
X3Jlc29sdmVfYWRkcmVzcyAoc2VydmVyLCAmYWRkcik7CiAgIGlmIChlcnIpCiAgICAgcmV0dXJu
IE5VTEw7Ci0tIAoyLjUwLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
