Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A450C4167B
	for <grub-devel@archiver.kernel.org>; Wed,  6 Dec 2023 04:06:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rAjAL-00030O-W7; Tue, 05 Dec 2023 23:05:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rAjAC-0002zc-Bx
 for grub-devel@gnu.org; Tue, 05 Dec 2023 23:05:33 -0500
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rAjA8-0007Xj-Lm
 for grub-devel@gnu.org; Tue, 05 Dec 2023 23:05:32 -0500
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2ca2573d132so372791fa.0
 for <grub-devel@gnu.org>; Tue, 05 Dec 2023 20:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1701835523; x=1702440323; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=SYu2H8XoUu6QFd9McgoCYfEqnHPEn7WOiWJ21i72PBM=;
 b=Ule/k4j85RvBONH4QkjfZtKdara1QeIXuRPcKiGZzLBB2ysbDZ/xbY8HjN/TSuOnyF
 8xyD89HQU9IhxwKF/Pjg+cb5ecCYCDjQiXrFSAKhF1iE6Tvmx7ArnGxaXEOwtdp/Yt1m
 sqB4k+fvgqQNVe4V2X8u4uJoGSzd9PBR/wz7cTG9GfImElEJaxJkCCQys2pJGlc3bONK
 ukGY4FZBYnj9uMxpiGjbaORqPwMkSeMMme0mypFxsCyE63n4va8duNoJYit28BS2m1Tu
 FFFepSBwhcUgnDlq+4ZZIvSREygkIqPvEdwg4hBdqbXjLkkTEF9nND75nyMLIUMaU8Fj
 zCsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1701835523; x=1702440323;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=SYu2H8XoUu6QFd9McgoCYfEqnHPEn7WOiWJ21i72PBM=;
 b=IPYX+Zhkxp3gAMHVtgYyoJtWushUSezXh56UBYG80X/7jAvOqvZtHzKv12AeC44LaB
 jbh1ZCkliUfRHdNlJjXorNQ4w2p60Xi2X44GskrtoHEOEnqgvaWQzdcvCdZKxruWaqUJ
 pUp4oZWstpbg1MHbpHT7+CwIeQXk0YpMsMcQT95+hEwt7+Zyw0BdbOP7CTh0Y7v2TWs6
 BgiZBYzaQuDlwheFVCUo6M+sDGwoKwSUOSLoBna+sYy+hL6dTbSC4zUpuMnj/oUbIu57
 ciSXdOn1pRAJJ1h8oBNn1HXW1k1kzE8Orbz/4T4AYT7o7cWrGGovCrUWzzsKUTnpBtAB
 Yu6w==
X-Gm-Message-State: AOJu0YytLbOmPKyWnf5On0kbfI4vbyfhGvfJLqxQImqJczLzUb5VDaN2
 o3zvxVmQCYojyvm17X4kp6sT9a9aXQ1HXb/gFXY=
X-Google-Smtp-Source: AGHT+IHj9KhIILkzJN5Mq5p8Iybt67qiZcC88pLbdBPtymY2vELAz6DMBc9vPhFj2ZHH2KpAcknDkQ==
X-Received: by 2002:ac2:4a8b:0:b0:50b:f5ec:6731 with SMTP id
 l11-20020ac24a8b000000b0050bf5ec6731mr137988lfp.48.1701835522985; 
 Tue, 05 Dec 2023 20:05:22 -0800 (PST)
Received: from localhost (118-168-129-174.dynamic-ip.hinet.net.
 [118.168.129.174]) by smtp.gmail.com with ESMTPSA id
 a18-20020a029f92000000b004667167d8cdsm3444249jam.116.2023.12.05.20.05.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 05 Dec 2023 20:05:22 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Improving grub-mkstandalone for reproducible build
Date: Wed,  6 Dec 2023 11:42:02 +0800
Message-ID: <20231206040517.13234-1-mchang@suse.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::234;
 envelope-from=mchang@suse.com; helo=mail-lj1-x234.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Bernhard Wiedemann <bwiedemann@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RW5jbG9zZWQgaXMgdGhlIGRlc2NyaXB0aW9uIGZyb20gb3BlblNVU0UgYnVnemlsbGEgZW50cnk6
CgpXaGlsZSB3b3JraW5nIG9uIHJlcHJvZHVjaWJsZSBidWlsZHMgZm9yIG9wZW5TVVNFLCBJIGZv
dW5kIHRoYXQgb3VyCmdydWIyIHBhY2thZ2UncyAvdXNyL3NoYXJlL2dydWIyL3g4Nl82NC14ZW4v
Z3J1Yi54ZW4gdmFyaWVzIGFjcm9zcwpidWlsZHMuCgpJIGlkZW50aWZpZWQgMiBpc3N1ZXM6IFRo
ZSB0YXIgY29udGFpbnMgY2hhbmdpbmcgKG9jdGFsKSBtdGltZSB2YWx1ZXMuClRoZSB0YXIgc3Rv
cmVzIGZpbGVzIGluIHJhbmRvbSBmaWxlc3lzdGVtIHJlYWRkaXIgb3JkZXIuCgpUaGUgZmlyc3Qg
aXNzdWUgcHJvZHVjZXMgc3VjaCBkaWZmczoKLS0tIG9sZCAvdXNyL3NoYXJlL2dydWIyL3g4Nl82
NC14ZW4vZ3J1Yi54ZW4gKG9iamR1bXApCisrKyBuZXcgL3Vzci9zaGFyZS9ncnViMi94ODZfNjQt
eGVuL2dydWIueGVuIChvYmpkdW1wKQpAQCAtNDg5Niw3ICs0ODk2LDcgQEAKICAwMTMxOWYgMDAw
MDAwMDAgMzAzMDMwMzAgMzYzMDMwMDAgMzAzMDMwMzEgIC4uLi4wMDAwNjAwLjAwMDEKICAwMTMx
YWYgMzczNTMwMDAgMzAzMDMwMzEgMzczNTMwMDAgMzAzMDMwMzAgIDc1MC4wMDAxNzUwLjAwMDAK
ICAwMTMxYmYgMzAzMDMwMzMgMzQzNTMwMDAgMzEzNDM1MzMgMzEzMjMwMzUgIDAwMDM0NTAuMTQ1
MzEyMDUKLSAwMTMxY2YgMzUzMDMzMDAgMzAzMDMxMzUgMzAzMTMzMjAgMzAwMDAwMDAgIDUwMy4w
MDE1MDEzIDAuLi4KKyAwMTMxY2YgMzYzMTMyMDAgMzAzMDMxMzUgMzAzMTM0MjAgMzAwMDAwMDAg
IDYxMi4wMDE1MDE0IDAuLi4KICAwMTMxZGYgMDAwMDAwMDAgMDAwMDAwMDAgMDAwMDAwMDAgMDAw
MDAwMDAgIC4uLi4uLi4uLi4uLi4uLi4KICAwMTMxZWYgMDAwMDAwMDAgMDAwMDAwMDAgMDAwMDAw
MDAgMDAwMDAwMDAgIC4uLi4uLi4uLi4uLi4uLi4KCgphbmQgdGhlIHNlY29uZCBpc3N1ZSBwcm9k
dWNlZCB0aGlzIGRpZmY6CiAgMDEzMTFmIDAwMDAwMDAwIDAwMDAwMDAwIDAxMDAwMDAwIDAwMDAw
MDAwICAuLi4uLi4uLi4uLi4uLi4uCiAgMDEzMTJmIDAwMDAwMDAwIDAwMDAwMDAwIDAxMDAwMDAw
IDA4YjQyNjAwICAuLi4uLi4uLi4uLi4uLiYuCiAgMDEzMTNmIDYyNmY2Zjc0IDJmNjc3Mjc1IDYy
MmY3ODM4IDM2NWYzNjM0ICBib290L2dydWIveDg2XzY0Ci0gMDEzMTRmIDJkNzg2NTZlIDJmNjQ2
OTczIDZiMmU2ZDZmIDY0MDAwMDAwICAteGVuL2Rpc2subW9kLi4uCisgMDEzMTRmIDJkNzg2NTZl
IDJmNmM3Mzc4IDY1NmUyZTZkIDZmNjQwMDAwICAteGVuL2xzeGVuLm1vZC4uCiAgMDEzMTVmIDAw
MDAwMDAwIDAwMDAwMDAwIDAwMDAwMDAwIDAwMDAwMDAwICAuLi4uLi4uLi4uLi4uLi4uCgpUaGUg
c2Vjb25kIGlzc3VlIHByb2JhYmx5IGNvbWVzIGZyb20gZ3J1Yl91dGlsX2ZkX3JlYWRkaXIgdGhh
dCB3b3VsZApuZWVkIHRvIGNvbGxlY3Qrc29ydCBlbnRyaWVzIGJlZm9yZSBmdXJ0aGVyIHByb2Nl
c3NpbmcuCgpGdXJ0aGVybW9yZSwgYm90aCBwYXRjaGVzIHdlcmUgZGV2ZWxvcGVkIHRvIGFkZHJl
c3MgdGhlIGFmb3JlbWVudGlvbmVkCmlzc3VlcyBpbmRpdmlkdWFsbHkuIFdlIGhvcGUgdG8gY29u
dHJpYnV0ZSB0aGVtIHRvIHVwc3RyZWFtIGlmIHRoZQplbmhhbmNlbWVudCBzb3VuZHMgYXBwZWFs
aW5nIHRvIG90aGVycyBhcyB3ZWxsLgoKVGhhbmtzLgoKTWljaGFlbCBDaGFuZyAoMik6CiAgbWtz
dGFuZGFsb25lOiBlbnN1cmUgc3RhYmxlIHRpbWVzdGFtcHMgZm9yIGdlbmVyYXRlZCBpbWFnZXMK
ICBta3N0YW5kYWxvbmU6IGVuc3VyZSBkZXRlcm1pbmlzdGljIHRhciBmaWxlIGNyZWF0aW9uIGJ5
IHNvcnRpbmcKICAgIGNvbnRlbnRzCgogdXRpbC9ncnViLW1rc3RhbmRhbG9uZS5jIHwgMzYgKysr
KysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjggaW5z
ZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkKCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
