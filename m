Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 24591CA0FE9
	for <grub-devel@archiver.kernel.org>; Tue, 26 Aug 2025 00:29:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqhYW-0007u5-8v; Mon, 25 Aug 2025 20:28:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqhYT-0007tJ-IR
 for grub-devel@gnu.org; Mon, 25 Aug 2025 20:28:53 -0400
Received: from mail-il1-x132.google.com ([2607:f8b0:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uqhYK-0002hh-Bt
 for grub-devel@gnu.org; Mon, 25 Aug 2025 20:28:52 -0400
Received: by mail-il1-x132.google.com with SMTP id
 e9e14a558f8ab-3eb6da24943so27817585ab.3
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 17:28:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756168118; x=1756772918; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=QkW+veI6XtP5Ibw9Kw2xVVtYBthbbDj5STFX32jKO48=;
 b=bE1Ii3plzK5XWhsm/ELn+RRuapi4EN+Q7+WRtJX7wBfAMl4eraFZprd4F+GFUVT0tl
 U7XyxAuLDVFE2jYVbhK2EWJhHzxjD/cA1S8vn4ICa8QLRu+LQtuywSIiZcqUTkOdVSZ1
 mSwGxpq2BMLn6RMjvTtJ1Wkk8/qwu4gSpyIzD8nl3awGtjEXxauvhXbJ5vCVZHUbJR4L
 qfwy9yIjPCGT0toO/QRmTTrn2Vx1ckRO5YewvcVzcoyojjHuxz3FLh5+tRx8HKiZN2tz
 ylzHV7+7zsCdM59G38t2muoIOHzVaVaVmLtuTM1e42VY9rNwQWnUfWwKuHAoCp9L1oXP
 fKew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756168118; x=1756772918;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=QkW+veI6XtP5Ibw9Kw2xVVtYBthbbDj5STFX32jKO48=;
 b=JGMtz4ltryEavtWcTP3PUvgxmdiHjleaF+2rkVIOnsKiOKD1tRUIWgD83RWkwXJRfO
 o6PIHp4RhSdtfrQVhPsc9K460d1gyD+ccgKzvG/lT0QY6NxjrS35ZY01nKrSlHa5MCbk
 BRhjp0S0bqh9K1etrx0EvlxRIi4sHn0VS8OpjStg40hgFFNbdPUSimR4nf5Dy1tqzrzp
 0OJpJwOZRWgqnhp+z5Hz8/BSdrg6T7GFIFy09XbSBKnfTBCAqqn7zT88n81eKvtH2I2C
 TaoRNMPbCuMN36VgcQTbEgJ+2M5wLUup4aTUuJVyWhKCbsg/pQhSdrklK+EnkwcBA6g1
 6Xlg==
X-Gm-Message-State: AOJu0YxIr9DeqtYezBktutnUVeSbjJjEoOvVVbpSkU/yuV6pxlKHywGL
 2RwPPXxo2nU9YbJuTBlHJ68lx/b+Bnj/PzmpxeeBrEIIquIxwdX0isdRv115y5uW
X-Gm-Gg: ASbGncu7mH7Rsu6Rygb4mvKoWahoXJIqOXsvy1ZUekBiAXmPvhIQ0kOobrDiXZHJ6av
 m6QhXlnL5tHGwqqcCtCyeDANW9JV++XKokbfDM5k7OCEfzkAZnBAxng3lv3sw6Pw+NcFhEQikdO
 UygxHSGWrWxH+QF5P54z1fhI2CaW3y/1qDRHaDqD3Z4/toRSqbdYEDPh2iPUisMhVp1mXCcK/Mb
 Mm4gr7zYwTjVogi7nfv/6NlM+h7OjE1/fDasKOurfmPaoMJ7LXNIq/ldCPGt4tY5DFi81Y9zdur
 uU50+hx3MAYKIQLaDUMqduIfLMX0Jox4UavpeLv4QDMNrr/Ef81dd6ZlbLCnjvDMFvS8NthkxZj
 AqQ6J3ZLGJHJhK6Zn9NDSKsOOlzEI64K2LL5CeM/FxW5WNQMYD2FcHmLi1EVkRNFqVud1ws88Gq
 6IJeXFYtiNYK1T7j+CVzuGU/2qswBWIgo=
X-Google-Smtp-Source: AGHT+IHjWQ/Rv8gQ6W/4il35yYSg/KcDobBuhAFBEWOUZcXen4Z/4Wdl5po9ylaAjLIYPs4MYOdIeA==
X-Received: by 2002:a05:6e02:9a:b0:3e9:e509:110f with SMTP id
 e9e14a558f8ab-3e9e509121amr126696065ab.25.1756168118133; 
 Mon, 25 Aug 2025 17:28:38 -0700 (PDT)
Received: from a9342.home.local (204-144-198-4.cgn.imoncommunications.net.
 [204.144.198.4]) by smtp.gmail.com with ESMTPSA id
 ca18e2360f4ac-886cf7a8c82sm460611939f.16.2025.08.25.17.28.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 17:28:37 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 2/3] tests: Avoid Test Failure in erofs for label length
Date: Mon, 25 Aug 2025 19:28:25 -0500
Message-Id: <20250826002826.51477-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250826002826.51477-1-adhamilt@gmail.com>
References: <20250826002826.51477-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::132;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x132.google.com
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

UmVjZW50bHksIG1rZnMuZXJvZnMgYmVnYW4gdG8gZW5mb3JjZSB0aGF0IHRoZSBmaWxlIHN5c3Rl
bQpsYWJlbCBpcyAxNSBjaGFyYWN0ZXJzIG9yIGxlc3MgKGV4bHVkaW5nIE5VTEwgdGVybWluYXRv
cikuClRoaXMgY2F1c2VzIHRoZSBjdXJyZW50IGVyb2ZzIHRlc3QgaW4gR1JVQiB0byBmYWlsLiBS
ZWR1Y2UKdGhlIHRlc3QgbGFiZWwgdXNlZCB0byBmaXQgaW4gdGhpcyBsaW1pdCBhbGxvd2luZyB0
aGUgdGVzdAp0byB3b3JrIGFzIGV4cGVjdGVkLgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWls
dG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5p
biB8IDcgKysrKystLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlv
bnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIvdGVzdHMv
dXRpbC9ncnViLWZzLXRlc3Rlci5pbgppbmRleCBjYWM1OGRhZmEuLjIzZjcyZGQzNSAxMDA2NDQK
LS0tIGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dydWIt
ZnMtdGVzdGVyLmluCkBAIC0zODYsOSArMzg2LDEyIEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFu
Z2UgIiRNSU5MT0dTRUNTSVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQkgICAgRlNMQUJF
TD0iZzsvX8Op5I+M5JCT5I+V5I6b5I6+5I+00LrQuNGCIHUiCiAJCSAgICAjRlNMQUJFTD0iZzsv
X8Op8K+mm/Cvpp3wn5iB0LrQuNGCIHUiCiAJCSAgICA7OwotCQkjIEZTIExJTUlUQVRJT046IHJl
aXNlcmZzLCBleHROLCBqZnMgYW5kIGVyb2ZzIGxhYmVsIGlzIGF0IG1vc3QgMTYgVVRGLTggY2hh
cmFjdGVycwotCQl4InJlaXNlcmZzX29sZCIgfCB4InJlaXNlcmZzIiB8IHgiZXh0IiogfCB4Imx2
bSIqIHwgeCJsdWtzIiogfCB4Im1kcmFpZCIqIHwgeCJqZnMiIHwgeCJqZnNfY2FzZWlucyIgfCB4
ImVyb2ZzXyIqKQorCQkjIEZTIExJTUlUQVRJT046IHJlaXNlcmZzLCBleHROLCBhbmQgamZzIGxh
YmVsIGlzIGF0IG1vc3QgMTYgVVRGLTggY2hhcmFjdGVycworCQl4InJlaXNlcmZzX29sZCIgfCB4
InJlaXNlcmZzIiB8IHgiZXh0IiogfCB4Imx2bSIqIHwgeCJsdWtzIiogfCB4Im1kcmFpZCIqIHwg
eCJqZnMiIHwgeCJqZnNfY2FzZWlucyIpCiAJCSAgICBGU0xBQkVMPSJnOy/DqdGCIPCvppvwn5iB
Ijs7CisJCSMgRlMgTElNSVRBVElPTjogZXJvZnMgbGFiZWwgaXMgYXQgbW9zdCAxNSBVVEYtOCBj
aGFyYWN0ZXJzCisJCXgiZXJvZnNfIiopCisJCSAgICBGU0xBQkVMPSJnOy/DqSDwr6ab8J+YgSI7
OwogCQkjIEZTIExJTUlUQVRJT046IE5vIHVuZGVyc2NvcmUsIHNwYWNlLCBzZW1pY29sb24sIHNs
YXNoIG9yIGludGVybmF0aW9uYWwgY2hhcmFjdGVycyBpbiBVRlMqIGluIGxhYmVsLiBMaW1pdGVk
IHRvIDMyIFVURi04IGNoYXJhY3RlcnMKIAkJeCJ1ZnMxIiB8IHgidWZzMV9zdW4iIHwgeCJ1ZnMy
IikKIAkJICAgIEZTTEFCRUw9ImdydWJ0ZXN0IiJpZXVycnVjbmVucmVlaXVydWV1cmV3ZiI7Owot
LSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
