Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 28C5DCCFA03
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 04:05:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vGrF1-0002gP-PH; Wed, 05 Nov 2025 23:04:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGrF0-0002g0-PS
 for grub-devel@gnu.org; Wed, 05 Nov 2025 23:04:54 -0500
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vGrEz-0000hi-E9
 for grub-devel@gnu.org; Wed, 05 Nov 2025 23:04:54 -0500
Received: by mail-qt1-x833.google.com with SMTP id
 d75a77b69052e-4ed811820faso2803621cf.1
 for <grub-devel@gnu.org>; Wed, 05 Nov 2025 20:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762401892; x=1763006692; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Wsinb3kamk9zUKcZBC3RJ9rYUare7EO1AeK34hsoeh4=;
 b=L4oO6ol3n2oyPoIIA/t7/aJkDjq4NaT1wPWiSmqh97nYd0b0K/5G36oKctXmmiJPSY
 sU82i+9JHgsO3mpvSeMk6/xwGjSe4JfLXB7ur19mDGYr0ddfk/jDgRngDk4md1BkAUox
 aIXZ5mW9Y583rfS0Z0M4j/IFQ49/DeCdktoTdTxslU0KA4Fd+w3zC/H4oNNAQmsh3UMe
 ktRdLgeCCmL70jTZSDM2kz9Bx7+JqN+a0bicOsvUbsl2Eqb4Z87StGD/Ut5JdtI8yydQ
 dwRwuUnUVUazHSyRVGMGYRm4lMoWBh6bFrI2TF7yNruj9yUGXCdDIIBHFJg6PT7ZyI8x
 w80A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762401892; x=1763006692;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Wsinb3kamk9zUKcZBC3RJ9rYUare7EO1AeK34hsoeh4=;
 b=C9Bkgj2RmAL/FoAMtmvr0WZMwH7eGb/+2zg8MI+9uTyLcxlJBnxCZc4x42ubrZSRsq
 biXowIe0J7sRCRaUKLv+r3K78HzBfdeE9PDKP/NtJ4InKcH5FOkVR3mZUaeo0crs/Y07
 xNHQNr9Pxq/zocnSLw8r3AAUWjCCp13FbCgnJVd7VWkQ1RZegxmA5M4oh4B9XlSeL1vl
 SDvRIScDcCLMOnuTo3Zx0nvpLwnr1qj5RlkfJshp8uIZYN8o6z2XmU3OKb+t5hJR1kOB
 yt+RL/6c1veWa6XBTzJEm++KNq+sILZC62FuWzxF5lJrLrzfpFa2mFRX05yw0a7tGNFw
 shiQ==
X-Gm-Message-State: AOJu0Yxt22ZlN8DAlUKP3DL0HUhnC66GQD0VsduZP8i30wxcV1mU+Sbu
 VDJ9vN6t5Txhxj/RV1Vd10N642DJ+G8l+NXRBbzclJSTwdr219ges6L9Cs/sjCh3
X-Gm-Gg: ASbGncu/dmbL+vR77EeatciuGIhXoNJwFU5oJ9QKPuFKcOf/tvmXaEyq+z6qvQv6Lga
 E76/MOevmTsaqDJ5IwR/g4M67SEf+zjjRRhRj+SfHtIvB99m1KKN5whfbxSo1f9j0AEbgiAOi+3
 BGnWzeS44mpb3MN8euWXcHIvxVq7/UL8kp+vAFZn41AxVWcGAgSiUkmcmXPdvkY2PuHhgI9ONSI
 wi8X27QFRLSbR0TolkgSi1FDrPTqmpM3rbBZn2BCAe3FWaABhHebL9sHGhMdQJTrvviQgKQKupZ
 WNsjazhbW91E6GnDyZBVRw4nSg07w0JVfcmCa3EmdkGjrpV2uGEiem4cyYdx66tzHAg+84DDrOC
 2QVofCYsn5sKf/pCsH9JSYOKnyw+XbZoIbqZbSVk118/SoKtDJ7gngLr5pVbww78Jn1Gmcj7+A/
 INyJ+KOGuSOHR26+jCVNZO2YKC+hLZDSC4RdVt6oKU3wI9OI/Bv6yCP+Zi
X-Google-Smtp-Source: AGHT+IFfok8ln2BXx4W9oXla2BcIB2YooFhqxPwxSm2n5062T6ISPdF87ENeFD70rfDpBBylknmHPA==
X-Received: by 2002:a05:622a:447:b0:4ed:608f:b08f with SMTP id
 d75a77b69052e-4ed723475a6mr68577661cf.11.1762401891858; 
 Wed, 05 Nov 2025 20:04:51 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-4.cgn.imoncommunications.net. [204.144.198.4])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-880829f7a3asm11293346d6.40.2025.11.05.20.04.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 05 Nov 2025 20:04:51 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v4 2/3] tests: Avoid Test Failure in erofs for label length
Date: Wed,  5 Nov 2025 22:04:26 -0600
Message-ID: <20251106040435.146539-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251106040435.146539-1-adhamilt@gmail.com>
References: <20251106040435.146539-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::833;
 envelope-from=adhamilt@gmail.com; helo=mail-qt1-x833.google.com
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
dXRpbC9ncnViLWZzLXRlc3Rlci5pbgppbmRleCAxMjZmMTlhN2UuLjIyZTgzODY0YiAxMDA2NDQK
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
LSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
