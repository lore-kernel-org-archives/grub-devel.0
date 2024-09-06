Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41B71CE7AF4
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:12:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV0R-0004j8-VD; Fri, 06 Sep 2024 05:11:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0P-0004i0-Sv
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:11:49 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0O-0002eB-8o
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:11:49 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-371941bbfb0so1122041f8f.0
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:11:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613907; x=1726218707; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=TkPMa4KO7K2u+b+nqW6Ng5Kt6thLuBbUtSRCIWNNYv8=;
 b=LRNdbseWZLN7tXZVUVMVRlIdnoozgyx9bmrhwcTwmvh2OTd/s30bDq4Uxpr9xklTi6
 rLPnWRjlXi2BFOZgHaSH4MFxUyLYlo2ntxZ7qQEghm44GQrmHVNdi8YD+nJXQ6NNEmIU
 yVZNKujQKah/S6meASXRlC5iP+QX1jIUpSyHgBefU3PwISc/vopwXurxb3CU1Qn+Z9rB
 5FYLXtyDUA2wtY6rtlHXAMCa6DQTfyHdQhyIB3Woenz6SZ7LiexJ6w6WzrJniXHcAK/o
 mQ+op8fLeNUmeCe/RbZk6oS/sFK+/wd/Kc7FaAbwMgbgwi9iSdYmAsYLFs8hNHtSUbK8
 H0sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613907; x=1726218707;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=TkPMa4KO7K2u+b+nqW6Ng5Kt6thLuBbUtSRCIWNNYv8=;
 b=PA95pATdmXm/1ofQHPqptxQf1GZY4kVTJEXtkL2Nm37UW2cJJcs1UdYkTEa1qt6OzK
 OtgcdCJJSb2cHBlZipQfrSzOQVUSKb2MpoCyz0IyybkSE2LhWPzahcQjcgb6gFfp61vT
 KGK54kN8qua/e+GRM5Hw6t93j3Ptpn1eO3ObJKm5ohwMeQbsNvgP1U9lPfTPp4cQveqy
 PZ/Cg1MjkvLYKqKtMM0iQQoKRFIK1b46mxLO3kwcXBXX8GpubzlkDNLHoGqoQpxtcNOQ
 FSJVGY0A5UTcQvh7IGqBIOuYtrmEwPfSO/6rciI9ObHyKpsFOk0Ymt39xfuklXif/ylJ
 tCtw==
X-Gm-Message-State: AOJu0YzToVmiOlI6uToeBDBNPobtwco+cZ+f/7QxJGR2z69zV48py5Pe
 DwHZIXZl1lGa+6BSh1FrBfzt+aBA1ZLMXrWcMt7A2dTd68kEXTB6PbN1a0D6Y2x3pRRfMjt/fUH
 biFs=
X-Google-Smtp-Source: AGHT+IGJHwArt44gSSJduHpZw7sKfDAIfreDtSiFwjtBnd2gED/pS40tf2XI+PB22fprDydBKUpmDg==
X-Received: by 2002:a5d:5244:0:b0:374:c1cc:2eb7 with SMTP id
 ffacd0b85a97d-374c1cc2f6cmr13267940f8f.35.1725613906461; 
 Fri, 06 Sep 2024 02:11:46 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-206aea53281sm39314745ad.193.2024.09.06.02.11.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:11:46 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 05/33] libtasn1: replace strcat() with _asn1_str_cat()
Date: Fri,  6 Sep 2024 17:10:57 +0800
Message-Id: <20240906091125.11570-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=glin@suse.com; helo=mail-wr1-x42e.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

c3RyY2F0KCkgaXMgbm90IGF2YWlsYWJsZSBpbiBHUlVCLiBUaGlzIGNvbW1pdCByZXBsYWNlcyBz
dHJjYXQoKSBhbmQKX2FzbjFfc3RyY2F0KCkgd2l0aCB0aGUgYm91bmRzLWNoZWNraW5nIF9hc24x
X3N0cl9jYXQoKS4KClNpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0
PgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KLS0tCiAuLi5uMS1yZXBs
YWNlLXN0cmNhdC13aXRoLV9hc24xX3N0cl9jYXQucGF0Y2ggfCA3MCArKysrKysrKysrKysrKysr
KysrCiAxIGZpbGUgY2hhbmdlZCwgNzAgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0
IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAzLWxpYnRhc24xLXJlcGxhY2Utc3Ry
Y2F0LXdpdGgtX2FzbjFfc3RyX2NhdC5wYXRjaAoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIv
bGlidGFzbjEtcGF0Y2hlcy8wMDAzLWxpYnRhc24xLXJlcGxhY2Utc3RyY2F0LXdpdGgtX2FzbjFf
c3RyX2NhdC5wYXRjaCBiL2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAzLWxpYnRh
c24xLXJlcGxhY2Utc3RyY2F0LXdpdGgtX2FzbjFfc3RyX2NhdC5wYXRjaApuZXcgZmlsZSBtb2Rl
IDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLjE5ZDg2YTM5OQotLS0gL2Rldi9udWxsCisrKyBiL2dy
dWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAzLWxpYnRhc24xLXJlcGxhY2Utc3RyY2F0
LXdpdGgtX2FzbjFfc3RyX2NhdC5wYXRjaApAQCAtMCwwICsxLDcwIEBACitGcm9tIDhhYTA3ZDQy
Nzk2NmZiYjU2MDg3MWEwYTg3ZTBhZjg3NjkyMDAwMmMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAx
CitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KK0RhdGU6IFR1ZSwgMjAgQXVnIDIwMjQg
MTY6MjY6NDUgKzA4MDAKK1N1YmplY3Q6IFtQQVRDSCAwMy8xMl0gbGlidGFzbjE6IHJlcGxhY2Ug
c3RyY2F0KCkgd2l0aCBfYXNuMV9zdHJfY2F0KCkKKworc3RyY2F0KCkgaXMgbm90IGF2YWlsYWJs
ZSBpbiBHUlVCLiBUaGlzIGNvbW1pdCByZXBsYWNlcyBzdHJjYXQoKSBhbmQKK19hc24xX3N0cmNh
dCgpIHdpdGggdGhlIGJvdW5kcy1jaGVja2luZyBfYXNuMV9zdHJfY2F0KCkuCisKK1NpZ25lZC1v
ZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMubmV0PgorU2lnbmVkLW9mZi1ieTogR2Fy
eSBMaW4gPGdsaW5Ac3VzZS5jb20+CistLS0KKyBncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIv
bGliL2RlY29kaW5nLmMgfCA4ICsrKystLS0tCisgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnVi
L2xpYi9lbGVtZW50LmMgIHwgMiArLQorIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIv
aW50LmggICAgICB8IDEgLQorIDMgZmlsZXMgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCA2IGRl
bGV0aW9ucygtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xp
Yi9kZWNvZGluZy5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9kZWNvZGluZy5j
CitpbmRleCBiZjljYjEzYWMuLjUxODU5ZmUzNiAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIv
bGlidGFzbjEtZ3J1Yi9saWIvZGVjb2RpbmcuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS1ncnViL2xpYi9kZWNvZGluZy5jCitAQCAtMjAxNiw4ICsyMDE2LDggQEAgYXNuMV9leHBhbmRf
b2N0ZXRfc3RyaW5nIChhc24xX25vZGVfY29uc3QgZGVmaW5pdGlvbnMsIGFzbjFfbm9kZSAqIGVs
ZW1lbnQsCisgCSAgKHAyLT50eXBlICYgQ09OU1RfQVNTSUdOKSkKKyAJeworIAkgIHN0cmNweSAo
bmFtZSwgZGVmaW5pdGlvbnMtPm5hbWUpOworLQkgIHN0cmNhdCAobmFtZSwgIi4iKTsKKy0JICBz
dHJjYXQgKG5hbWUsIHAyLT5uYW1lKTsKKysJICBfYXNuMV9zdHJfY2F0IChuYW1lLCBzaXplb2Yg
KG5hbWUpLCAiLiIpOworKwkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNpemVvZiAobmFtZSksIHAy
LT5uYW1lKTsKKyAKKyAJICBsZW4gPSBzaXplb2YgKHZhbHVlKTsKKyAJICByZXN1bHQgPSBhc24x
X3JlYWRfdmFsdWUgKGRlZmluaXRpb25zLCBuYW1lLCB2YWx1ZSwgJmxlbik7CitAQCAtMjAzNCw4
ICsyMDM0LDggQEAgYXNuMV9leHBhbmRfb2N0ZXRfc3RyaW5nIChhc24xX25vZGVfY29uc3QgZGVm
aW5pdGlvbnMsIGFzbjFfbm9kZSAqIGVsZW1lbnQsCisgCSAgICAgIGlmIChwMikKKyAJCXsKKyAJ
CSAgc3RyY3B5IChuYW1lLCBkZWZpbml0aW9ucy0+bmFtZSk7CistCQkgIHN0cmNhdCAobmFtZSwg
Ii4iKTsKKy0JCSAgc3RyY2F0IChuYW1lLCBwMi0+bmFtZSk7CisrCQkgIF9hc24xX3N0cl9jYXQg
KG5hbWUsIHNpemVvZiAobmFtZSksICIuIik7CisrCQkgIF9hc24xX3N0cl9jYXQgKG5hbWUsIHNp
emVvZiAobmFtZSksIHAyLT5uYW1lKTsKKyAKKyAJCSAgcmVzdWx0ID0gYXNuMV9jcmVhdGVfZWxl
bWVudCAoZGVmaW5pdGlvbnMsIG5hbWUsICZhdXgpOworIAkJICBpZiAocmVzdWx0ID09IEFTTjFf
U1VDQ0VTUykKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2Vs
ZW1lbnQuYyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvZWxlbWVudC5jCitpbmRl
eCBiYzRjM2M4ZDcuLjg2OTRmZWNiOSAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGlidGFz
bjEtZ3J1Yi9saWIvZWxlbWVudC5jCisrKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIv
bGliL2VsZW1lbnQuYworQEAgLTY4OCw3ICs2ODgsNyBAQCBhc24xX3dyaXRlX3ZhbHVlIChhc24x
X25vZGUgbm9kZV9yb290LCBjb25zdCBjaGFyICpuYW1lLAorICAgICAgICAgICAgICAgICByZXR1
cm4gQVNOMV9NRU1fRVJST1I7IFwKKyAgICAgICAgIH0gZWxzZSB7IFwKKyAgICAgICAgICAgICAg
ICAgLyogdGhpcyBzdHJjYXQgaXMgY2hlY2tlZCAqLyBcCistICAgICAgICAgICAgICAgIGlmIChw
dHIpIF9hc24xX3N0cmNhdCAocHRyLCBkYXRhKTsgXAorKyAgICAgICAgICAgICAgICBpZiAocHRy
KSBfYXNuMV9zdHJfY2F0ICgoY2hhciAqKXB0ciwgcHRyX3NpemUsIChjb25zdCBjaGFyICopZGF0
YSk7IFwKKyAgICAgICAgIH0KKyAKKyAvKioKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xp
YnRhc24xLWdydWIvbGliL2ludC5oIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9p
bnQuaAoraW5kZXggZDk0ZDUxYzhjLi5jYWRkODBkZjYgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUv
bGliL2xpYnRhc24xLWdydWIvbGliL2ludC5oCisrKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24x
LWdydWIvbGliL2ludC5oCitAQCAtMTE1LDcgKzExNSw2IEBAIGV4dGVybiBjb25zdCB0YWdfYW5k
X2NsYXNzX3N0IF9hc24xX3RhZ3NbXTsKKyAjIGRlZmluZSBfYXNuMV9zdHJ0b3VsKG4sZSxiKSBz
dHJ0b3VsKChjb25zdCBjaGFyICopIG4sIGUsIGIpCisgIyBkZWZpbmUgX2FzbjFfc3RyY21wKGEs
Yikgc3RyY21wKChjb25zdCBjaGFyICopYSwgKGNvbnN0IGNoYXIgKiliKQorICMgZGVmaW5lIF9h
c24xX3N0cmNweShhLGIpIHN0cmNweSgoY2hhciAqKWEsIChjb25zdCBjaGFyICopYikKKy0jIGRl
ZmluZSBfYXNuMV9zdHJjYXQoYSxiKSBzdHJjYXQoKGNoYXIgKilhLCAoY29uc3QgY2hhciAqKWIp
CisgCisgIyBpZiBTSVpFT0ZfVU5TSUdORURfTE9OR19JTlQgPT0gOAorICMgIGRlZmluZSBfYXNu
MV9zdHJ0b3U2NChuLGUsYikgc3RydG91bCgoY29uc3QgY2hhciAqKSBuLCBlLCBiKQorLS0gCisy
LjM1LjMKKwotLSAKMi4zNS4zCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
