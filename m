Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D9677CCFA13
	for <grub-devel@archiver.kernel.org>; Fri,  7 Nov 2025 03:42:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vHDMR-0001Ao-Pm; Thu, 06 Nov 2025 22:42:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHDMN-0001AA-Jq
 for grub-devel@gnu.org; Thu, 06 Nov 2025 22:41:59 -0500
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vHDML-0007Jj-Gl
 for grub-devel@gnu.org; Thu, 06 Nov 2025 22:41:59 -0500
Received: by mail-qk1-x729.google.com with SMTP id
 af79cd13be357-8b13120ed52so27174485a.1
 for <grub-devel@gnu.org>; Thu, 06 Nov 2025 19:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762486910; x=1763091710; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=o1H9K2POHkTFyJTgMcT9xw1cbaWRCL4hGDouuKf3OvU=;
 b=bRb9kjn/hGEttoWX+oot0cnsEWSDgfHkHcJXXwM9DWk5RX14OClLMIGwDaF9XZFuKB
 tjXzo1TpU87P8QDGw24cU0SfVvQkeJkYHtnv5PzrmQz5OKNCHyhEwUwhwzQ3/uzq93Jm
 3Jze8kjnTHIkaRfeYlx8Ryy8h/q6dDmLGMtd3Kfu64uceJURq3LCm71wO4BQnDvfu4M2
 l9WxDwN++kc8W011/3M7f3iZ70B4iSbvUDCbwefHTtnWf4uDADmYRlnPm9skXuk82MRp
 PY84jk8gQKT39zeVsXkx9qvyPfzoy3iKsqi08cKdblqJ62WlhDc+r3cJYViHtdFbxVO/
 A16w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762486910; x=1763091710;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=o1H9K2POHkTFyJTgMcT9xw1cbaWRCL4hGDouuKf3OvU=;
 b=j9/DuWUtBjQ0HAb9vG2XAH01FjShISEfbsKvv9oycKomENUOs1wZ7egz5zPkmIGt25
 aVSHO06L2NE7lMhibJVdKpHmydsGTWqdHw/XlauQyvp6Bm7F40meTuLBU8g3iQXkvY5h
 ijAPAGkEuDm+3Y3m4VStEhRc6zG4domuN8c7iMSp1e/ub15aQLcZwUfzdbcUmrF3SiCb
 3yQn1g0oaGwSUMdaOTOcpSmUMyuF3IXchR+IgV+wCrXRuOfDVJKBF1iqdhm2NsiKMDxe
 lylE6yiU8PHUEqNlFlzM1uJW3JD1pMQrlN6HjwODPEs5qH1ZNuIWJw2KxjEyjHkSWGAk
 eugA==
X-Gm-Message-State: AOJu0YwodLOtuLgMTb8JBwp/VUSXGFhLRb2HigiprztPHc3Y8QLRtaZJ
 OAJuduOf6HWPpFDxsGwp9/d+Si2a2xQ7kGKhEUi8crO1oR3kcWrV9dMS+b9DWoWV
X-Gm-Gg: ASbGnctFmlqbu+2Tt3iPkSiF4s1BMO84pKgQgFBdBvWHlPlF4MbuYX2U6cuDoUpVNV6
 X6ITwwKrF8/34cm7RdzVe8GT+ytN/xTgiH4hJSrAIsWaSMdx6H7spk/9wWkGVSbbcjoLAqvBn4N
 EVBtk4Wn6Ehlp6ZAENN0x6UUPxzBpI0IkEu3cB5qm1A1HUSz+LGlx8HorYe0pJirm+nvVjQXp7e
 oYRlgxNspPHHRLYLF542ccs5u+iOUjduXs07scZ8aRa4ol3ONj+3Xml2SSFxn0vaPXT/ITr/rS3
 pmZz6QL0ZNk9+DCOgCJXkwYk20WALTnlVisa3/KXX6lr7nWW45sNTuKUQYA64C+RB4uqkLbzU0f
 lNjLeCWo/3TXFFqBAcgP/oJhJwmLiR9kozH4dLc7a66o5Oj6UUI/k+jHC62L4VZiv7ZqYYuk4OT
 X0tP79lAXoLRQFOvYkppa88G7sbxaO2o5rolWrVkbzeABUSwwZbTga43fd
X-Google-Smtp-Source: AGHT+IGcP9gJqSZHrEj0KK2t9Wix2W28uOf3XIUrgYkwTyeQR8eqrDS2tFeqQxN+te0bpr9pgC6uDw==
X-Received: by 2002:a05:620a:4482:b0:891:e10a:9d3f with SMTP id
 af79cd13be357-8b24d6bcf12mr26271285a.10.1762486909693; 
 Thu, 06 Nov 2025 19:41:49 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b2358224d2sm329270885a.49.2025.11.06.19.41.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 06 Nov 2025 19:41:49 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v5 3/3] tests: Support Changed mkfs.ext2 Behavior for -r Flag
Date: Thu,  6 Nov 2025 21:41:39 -0600
Message-ID: <20251107034141.578535-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251107034141.578535-1-adhamilt@gmail.com>
References: <20251107034141.578535-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::729;
 envelope-from=adhamilt@gmail.com; helo=mail-qk1-x729.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29ycmVjdCBudWlzYW5jZSBleHQyMzRfdGVzdCBmYWlsdXJlIG9uIG5ld2VyIExpbnV4CmRpc3Ry
b3MuCgpSZWNlbnRseSwgdGhlIG1rZnMuZXh0MiB1dGlsaXR5IHJlbW92ZWQgc3VwcG9ydCBmb3Ig
dGhlCi1yIGZsYWcgdG8gc3BlY2lmeSBvbGQgKHZlcnNpb24gMCkgZm9ybWF0cyBvZiBleHQyLiBB
Cm5ldyBmbGFnIHdhcyBhZGRlZCB0byBhbGxvdyB0aGUgc2FtZSBiZWhhdmlvci4gU3VwcG9ydApi
b3RoIHdheXMgb2Ygc3BlY2lmeWluZyB2ZXJzaW9uIDAgZXh0MiBmaWxlIHN5c3RlbXMKd2hlbiB0
ZXN0aW5nIGV4dDIgaW4gR1JVQi4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRo
YW1pbHRAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KLS0tCiB0ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgNiArKysrKy0K
IDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1n
aXQgYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRl
c3Rlci5pbgppbmRleCA1NGFkZDNiNzMuLjg3ZmY4YmM2ZiAxMDA2NDQKLS0tIGEvdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluCkBA
IC04ODAsNyArODgwLDExIEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNT
SVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQl4bmlsZnMyKQogCQkgICAgIm1rZnMubmls
ZnMyIiAtTCAiJEZTTEFCRUwiIC1iICRCTEtTSVpFICAtcSAiJHtNT1VOVERFVklDRX0iIDs7CiAJ
CXhleHQyX29sZCkKLQkJICAgIE1LRTJGU19ERVZJQ0VfU0VDVFNJWkU9JFNFQ1NJWkUgIm1rZnMu
ZXh0MiIgLXIgMCAtYiAkQkxLU0laRSAtTCAiJEZTTEFCRUwiIC1xICIke01PVU5UREVWSUNFfSIK
KyAgICAgICAgICAgICAgICAgICAgaWYgIm1rZnMuZXh0MiIgLXIgMCAyPiYxIHwgZ3JlcCAtRiAi
dGhlIC1yIG9wdGlvbiBoYXMgYmVlbiByZW1vdmVkIjsgdGhlbgorICAgICAgICAgICAgICAgICAg
ICAgICAgTUtFMkZTX0RFVklDRV9TRUNUU0laRT0kU0VDU0laRSAibWtmcy5leHQyIiAtRSByZXZp
c2lvbj0wIC1iICRCTEtTSVpFIC1MICIkRlNMQUJFTCIgLXEgIiR7TU9VTlRERVZJQ0V9IgorICAg
ICAgICAgICAgICAgICAgICBlbHNlCisgICAgICAgICAgICAgICAgICAgICAgICBNS0UyRlNfREVW
SUNFX1NFQ1RTSVpFPSRTRUNTSVpFICJta2ZzLmV4dDIiIC1yIDAgLWIgJEJMS1NJWkUgLUwgIiRG
U0xBQkVMIiAtcSAiJHtNT1VOVERFVklDRX0iCisgICAgICAgICAgICAgICAgICAgIGZpCiAJCSAg
ICBNT1VOVEZTPWV4dDIKIAkJICAgIDs7CiAJCXhleHQ0X21ldGFiZykKLS0gCjIuNDMuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
