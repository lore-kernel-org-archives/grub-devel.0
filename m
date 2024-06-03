Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 005AEC25B75
	for <grub-devel@archiver.kernel.org>; Mon,  3 Jun 2024 09:03:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sE3aG-0001Os-UT; Mon, 03 Jun 2024 05:02:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3a9-0001EH-Q8
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:23 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sE3a5-0005Mn-MD
 for grub-devel@gnu.org; Mon, 03 Jun 2024 05:02:21 -0400
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id AF2073F42A
 for <grub-devel@gnu.org>; Mon,  3 Jun 2024 09:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717405333;
 bh=/ePjkpXFJ6EPGIGvcJ8OBWltJiG59hVMqwZGwhfCgnI=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=c4+0o0Wu0mkFVRH6i/DYBFN7aXnY06TW89ao1sHNzIprqes44qX7KA8ji1JUs2ZMl
 4zgXV0ig8/D3nbU6T3uI0w8zXg6MW+FBgzrV3HXghPVQUTrGdNCx8X96E338+LWJQj
 ThKdVPZ+qI006Za8mgPtul72HqAchmN2GMIeuZdjuQF4ZXsQYcK5OTtp4hZ6xMmIdo
 zKcys7QJCrEQWGy0vvaERmfDAP/0mGWt8CoC9rj7VEH60bURtNcVdY7Dcf9haZ4b3w
 rg9cbPp64dkvU56LGCQNlXcKwN5jknUuuEpbx6z7S+eCFXBi4w0Y15Yupes84w3oGi
 MOUTUfHkR9e3A==
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-35dcdb26f5eso2215578f8f.1
 for <grub-devel@gnu.org>; Mon, 03 Jun 2024 02:02:13 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717405333; x=1718010133;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=/ePjkpXFJ6EPGIGvcJ8OBWltJiG59hVMqwZGwhfCgnI=;
 b=QQHYvqXuLMHZYOwsYbLO1JtPbq/5F5yV5wb/McjyXx04pMKcCLSEM+i83VE9lKF3DH
 dlGOiwVzd8qPVTHisWTOTXeEOqKis+Uil5RUdajMetVOaL5W+GmkbG0HeQ3Y5wMCIHMD
 fVj5EN0g0nsOi6k0V9pPQW56bbt6vc0GRU2eb/jaAJaEW353BNVaZQXGETkBXzWQD5Ud
 9Jnrge+4WjPmy4c2rNYH/qwX2lf+toagJ8YscRsc8JbdqDQSnZ/9+5iAVs8+TaG7OMfZ
 Jxrtfgh48swq9cyNGhch9VxFZRC9nQrucuLcdAkMa7fZKgKdArHSh9yhvOSYEygBYmpS
 7neA==
X-Gm-Message-State: AOJu0Yz7TfiDhhS9iY1vgvULu3s+o2EArfGZSX+WF7Tv9VHyPpCjvSWh
 pnJTIvvd6ejhY1WcL8umVXRwpXWAk/1vC8AEOfRT6zFCEQxwohxCPTGedM9rDUC8gqRKxJVNcE6
 SlWiKU/dRhKxne8HEZTUlvgn3JAb+V7l51Xy5+NBEkZT1/RaHVDHRFi+R7NObVXbrG/6cFfc0r7
 4=
X-Received: by 2002:adf:e9d1:0:b0:355:3dc:1f26 with SMTP id
 ffacd0b85a97d-35e0f289290mr6464815f8f.37.1717405333401; 
 Mon, 03 Jun 2024 02:02:13 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHglPV4qhkAWrA7xTGSVu4uEBM6Ez45B59mSMeGlCVkb3AT+CtbvQxobhkhC62Yu7gdkWDMyw==
X-Received: by 2002:adf:e9d1:0:b0:355:3dc:1f26 with SMTP id
 ffacd0b85a97d-35e0f289290mr6464792f8f.37.1717405332909; 
 Mon, 03 Jun 2024 02:02:12 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-35dd062eda6sm8200933f8f.86.2024.06.03.02.02.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 03 Jun 2024 02:02:12 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v3 00/10] UEFI NX support and NX Linux loader using shim
 loader protocol
Date: Mon,  3 Jun 2024 10:01:58 +0100
Message-Id: <20240603090208.337999-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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

Q3VycmVudGx5IHRoZSBwYXRjaHNldCBjb25zaXN0cyBvZjoKLSBSZXdvcmtlZCBGZWRvcmEgTlgg
cGF0Y2hlcyB0byBtYWtlIEdSVUIgaXRzZWxmIHdvcmsgdW5kZXIgTlguCi0gSnVsaWFuIEFuZHJl
cyBLbG9kZSdzIGxvYWRlciBmcmFtZXdvcmsgcGF0Y2ggKHVzZWQgaW4gRGViaWFuIGFuZCBVYnVu
dHUgZm9yIAp0aGUgZG93bnN0cmVhbSBsb2FkZXIpLgotIEltcGxlbWVudGVkIHNoaW0gbG9hZGVy
IHByb3RvY29sIHN1cHBvcnQgdXNpbmcgdGhlIGFib3ZlIGxvYWRlciBmcmFtZXdvcmsuCi0gQWRk
ZWQgcGF0Y2ggdG8gZGlzYWxsb3cgdXNpbmcgdGhlIGxlZ2FjeSBMaW51eCBsb2FkZXIgd2hlbiBO
WCBpcyByZXF1aXJlZC4KCkZ1dHVyZSB3b3JrOgotIEltcGxlbWVudCBOWCBpbiBub24tTGludXgg
bG9hZGVycyB3aGVyZSBhcHBsaWNhYmxlLgogIChOb3RlIHRoYXQgdGhpcyBpcyBub24tY3J0aXRp
Y2FsIGZvciBzZWN1cml0eSwgYXMgbm9uLVVFRkkvTGludXggbG9hZGVycyBhcmUgCmRpc2FibGVk
CiAgIGJ5IFNCIGxvY2tkb3duLCBidXQgd291bGQgYmUgbmljZSB0byBhdm9pZCBjcmFzaGVzIGZv
ciB1bnN1c3BlY3RpbmcgdXNlcnMgb24gCmZ1dHVyZQogICBoYXJkd2FyZSkuCgpKdWxpYW4gQW5k
cmVzIEtsb2RlICgxKToKICBlZmk6IFByb3ZpZGUgd3JhcHBlcnMgZm9yIGxvYWRfaW1hZ2UsIHN0
YXJ0X2ltYWdlLCB1bmxvYWRfaW1hZ2UKCk1hdGUgS3VrcmkgKDYpOgogIG1vZHVsZXM6IGxvYWQg
bW9kdWxlIHNlY3Rpb25zIGF0IHBhZ2UtYWxpZ25lZCBhZGRyZXNzZXMKICBueDogYWRkIG1lbW9y
eSBhdHRyaWJ1dGUgZ2V0L3NldCBBUEkKICBueDogc2V0IHBhZ2UgcGVybWlzc2lvbnMgZm9yIGxv
YWRlZCBtb2R1bGVzLgogIG54OiBzZXQgdGhlIG54IGNvbXBhdGlibGUgZmxhZyBpbiBFRkkgZ3J1
YiBpbWFnZXMKICBlZmk6IFVzZSBzaGltJ3MgbG9hZGVyIHByb3RvY29sIGZvciBFRkkgaW1hZ2Ug
dmVyaWZpY2F0aW9uIGFuZCBsb2FkaW5nCiAgZWZpOiBEaXNhbGxvdyBmYWxsYmFjayB0byBsZWdh
Y3kgTGludXggbG9hZGVyIHdoZW4gc2hpbSBzYXlzIE5YIGlzCiAgICByZXF1aXJlZC4KClBldGVy
IEpvbmVzICgzKToKICBtb2R1bGVzOiBtYWtlIC5tb2R1bGVfbGljZW5zZSByZWFkLW9ubHkKICBt
b2R1bGVzOiBzdHJpcCAubGx2bV9hZGRyc2lnIHNlY3Rpb25zIGFuZCBzaW1pbGFyLgogIG1vZHVs
ZXM6IERvbid0IGFsbG9jYXRlIHNwYWNlIGZvciBub24tYWxsb2NhYmxlIHNlY3Rpb25zLgoKIGRv
Y3MvZ3J1Yi1kZXYudGV4aSAgICAgICAgICAgICAgICAgfCAgIDYgKy0KIGdydWItY29yZS9nZW5t
b2Quc2guaW4gICAgICAgICAgICAgfCAgIDUgKy0KIGdydWItY29yZS9rZXJuL2FybS9kbC5jICAg
ICAgICAgICAgfCAgMTMgKysrCiBncnViLWNvcmUva2Vybi9hcm02NC9kbC5jICAgICAgICAgIHwg
IDEzICsrKwogZ3J1Yi1jb3JlL2tlcm4vZGwuYyAgICAgICAgICAgICAgICB8IDE2MCArKysrKysr
KysrKysrKysrKysrKysrKy0tLS0tLQogZ3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAg
ICB8ICA1NyArKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkvbW0uYyAgICAgICAgICAgIHwg
MTI3ICsrKysrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkvc2IuYyAgICAg
ICAgICAgIHwgIDYwICsrKysrKystLS0tCiBncnViLWNvcmUva2Vybi9lbXUvZnVsbC5jICAgICAg
ICAgIHwgIDEzICsrKwogZ3J1Yi1jb3JlL2tlcm4vaTM4Ni9kbC5jICAgICAgICAgICB8ICAxMyAr
KysKIGdydWItY29yZS9rZXJuL2lhNjQvZGwuYyAgICAgICAgICAgfCAgIDkgKysKIGdydWItY29y
ZS9rZXJuL21pcHMvZGwuYyAgICAgICAgICAgfCAgIDggKysKIGdydWItY29yZS9rZXJuL3Bvd2Vy
cGMvZGwuYyAgICAgICAgfCAgIDkgKysKIGdydWItY29yZS9rZXJuL3Jpc2N2L2RsLmMgICAgICAg
ICAgfCAgMTMgKysrCiBncnViLWNvcmUva2Vybi9zcGFyYzY0L2RsLmMgICAgICAgIHwgICA5ICsr
CiBncnViLWNvcmUva2Vybi94ODZfNjQvZGwuYyAgICAgICAgIHwgIDEzICsrKwogZ3J1Yi1jb3Jl
L2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyB8ICAxMyArLS0KIGdydWItY29yZS9sb2FkZXIvZWZp
L2xpbnV4LmMgICAgICAgfCAgNDAgKysrLS0tLS0KIGluY2x1ZGUvZ3J1Yi9kbC5oICAgICAgICAg
ICAgICAgICAgfCAgNTAgKysrKysrKystCiBpbmNsdWRlL2dydWIvZWZpL2FwaS5oICAgICAgICAg
ICAgIHwgIDMyICsrKysrKwogaW5jbHVkZS9ncnViL2VmaS9lZmkuaCAgICAgICAgICAgICB8ICA0
MiArKysrKysrKwogaW5jbHVkZS9ncnViL2VmaS9wZTMyLmggICAgICAgICAgICB8ICAgMiArCiBp
bmNsdWRlL2dydWIvZWZpL3NiLmggICAgICAgICAgICAgIHwgICA1ICstCiBpbmNsdWRlL2dydWIv
bW0uaCAgICAgICAgICAgICAgICAgIHwgIDMzICsrKysrKwogdXRpbC9ta2ltYWdlLmMgICAgICAg
ICAgICAgICAgICAgICB8ICAgMSArCiAyNSBmaWxlcyBjaGFuZ2VkLCA2NTEgaW5zZXJ0aW9ucygr
KSwgOTUgZGVsZXRpb25zKC0pCgotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
