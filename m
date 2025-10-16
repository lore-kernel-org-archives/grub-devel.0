Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2CA62CCD183
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 06:53:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Hqi-0006JH-EY; Thu, 16 Oct 2025 02:52:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hqa-0006En-LM
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:24 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9HqY-0007Ea-6V
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:24 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-427007b1fe5so113305f8f.1
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 23:52:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760597539; x=1761202339; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=MWfD6Bx2040SBkc+EwY15e7ax8g5+wyqAfxUncReB88=;
 b=Gmf6iwDED9gn0pYRCYzyt/rwY5eSnihwQCDauCZjWOejVGqGabD1xEJdIi4RVSBguC
 u6ej0S+oFZkXiDe7K3AhQ2MeXix+9rI3I7k73VD0wNXtGMLw38e6ngIfvVZkTVgLu2XP
 SFs2Cc3C2CFna7ow8M3Llit9CN6UQPs2Pb8qC2+tUI9/KB2ijTIWNobR4uhyrCYqjLtJ
 QQKYr8o+DqgW8OXJ4lSogd0tDNG6bcV6iGBT39cd8K+8c/dB6q/TatLm4ZRLA3WWaUeU
 wT5fQP+TMXU+Hshf7Svy0wjJdXBDzJIND3lE9/mgDIgsPvfo2aO3NswILtfDYBnlxFr0
 SAPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760597539; x=1761202339;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=MWfD6Bx2040SBkc+EwY15e7ax8g5+wyqAfxUncReB88=;
 b=HSgwBJYgZ6OvFrScpGzw31GcPP098dPyOWDAz0M2RGAR85b/z/ujezrdA5QdHJI1u/
 a8KEZXRsegm0OkFAdr5yYOhQT1OC2u6y+E40HxAOJYIHSi/D6RyiUMUApF9l6KHaIeGJ
 bz4aFJ3zP8Pw8kpxaoujwlQJ8grxij9+0MTPfvPDl23XATV9xuxNG79+65XXFi/2s7Qu
 6pAN3yEd8hH9tEEk3m/Ovh7SQblcNFZFJ02h0YXoVXZFnjhXlvSp0BahOxSENSImmUyU
 KC5OjWlHWh5knVu4jj5SKCIt8D+X1rwP57zUqW/CBYmIluaYi7caRQ5BDm6lBPKSDzsh
 ygKA==
X-Gm-Message-State: AOJu0YxVqLXKY9aZpDfjNn6aHlbD6s/7LZH9I4MFqtatiYY4lj19+EYa
 LaWBaaGWr5JxRa09A9NUSuRiU/1jTIc0QTxSq4OoMLkoZSwhvt/KlT0FelPxgHY00IK417NKiBA
 HTF27
X-Gm-Gg: ASbGnctve3fxbSzIrIuT40Io4jrl8LSgFysMkiPtjWrk6ebk1heQ/4MP2EhXKsUr4bh
 FCsqsD4I2JeQcpF9Yn4nA46i8TbzuvRZi63FXaDLUNgEE3qEcycPVX9CxCemDKm1H2Gm/RO/RMP
 SDKObXZCssLdBt2ep7k2vcaZzVefE/1LkfJgPpoqWO4Fjbt6ynamip/JbEkY39V0SiWsm3CFbRj
 +oOCsUKcNum0PxPQtYdUx6Xa59dy73dyyaHPHBzZS+Pi4fqPSEjSz6PPRaMQlBbIxAjLp0LNd8x
 wizd6l2sahRvkDVCqYL27MtKvbIaeF0ALWvX5ju7x/+j8gGoV96zS1tNSLZWzeRorzQKhQ+IXWM
 iGfmv3JqAsEg3aE19EquEM8g075T1PLChJP7dI18GpsZgJYU4gSdKJEOk41rdCqXiU3vmEl0n/0
 aFTWEqECMjCSfqS/0h9rS2lyZxQ4hP2ES7ECKlbxN1W54FaU0CveKnm5PfCbeATU1+NvLXn3pBF
 w7APzM=
X-Google-Smtp-Source: AGHT+IE4MUp9TSisJwb+93qtBOweSuTwZLVQTYRUyOXihirR310wq+v7TixuGedtavMHEXRbU+5uiA==
X-Received: by 2002:a05:6000:1842:b0:3eb:2428:4a05 with SMTP id
 ffacd0b85a97d-42666ac470dmr21084611f8f.3.1760597538966; 
 Wed, 15 Oct 2025 23:52:18 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29099348f97sm18493385ad.27.2025.10.15.23.52.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Oct 2025 23:52:18 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 06/12] util/grub-editenv: wire set_variables to optional
 fs_envblk
Date: Thu, 16 Oct 2025 14:51:51 +0800
Message-ID: <20251016065157.370313-7-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016065157.370313-1-mchang@suse.com>
References: <20251016065157.370313-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42d.google.com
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

VGhpcyBwYXRjaCBjaGFuZ2VzIHNldF92YXJpYWJsZXMoKSBzbyB0aGF0IGl0IGNhbiB1c2UgYW4g
ZXh0ZXJuYWwKZW52aXJvbm1lbnQgYmxvY2sgd2hlbiBvbmUgaXMgcHJlc2VudC4gVGhlIHZhcmlh
YmxlIG5leHRfZW50cnkgaXMKd3JpdHRlbiBpbnRvIHRoZSBleHRlcm5hbCBibG9jaywgZW52X2Js
b2NrIGlzIHRyZWF0ZWQgYXMgcmVhZCBvbmx5LCBhbmQKYWxsIG90aGVyIHZhcmlhYmxlcyBhcmUg
d3JpdHRlbiBpbnRvIHRoZSBub3JtYWwgZmlsZSBiYXNlZCBlbnZibGsuCgpBIGNsZWFudXAgc3Rl
cCBpcyBhZGRlZCB0byBoYW5kbGUgY2FzZXMgd2hlcmUgR1JVQiBhdCBydW50aW1lIHdyaXRlcwp2
YXJpYWJsZXMgaW50byB0aGUgZXh0ZXJuYWwgYmxvY2sgYmVjYXVzZSBmaWxlIGJhc2VkIHVwZGF0
ZXMgYXJlIG5vdApzYWZlIG9uIGEgY29weSBvbiB3cml0ZSBmaWxlc3lzdGVtIHN1Y2ggYXMgQnRy
ZnMuIEZvciBleGFtcGxlLCB0aGUKc2F2ZWRlZmF1bHQgY29tbWFuZCBjYW4gdXBkYXRlIHNhdmVk
X2VudHJ5LCBhbmQgb24gQnRyZnMgR1JVQiB3aWxsIHBsYWNlCnRoYXQgdXBkYXRlIGluIHRoZSBl
eHRlcm5hbCBibG9jayBpbnN0ZWFkIG9mIHRoZSBmaWxlIGVudmJsay4gSWYgYW4Kb2xkZXIgY29w
eSByZW1haW5zIGluIHRoZSBleHRlcm5hbCBibG9jaywgaXQgd291bGQgb3ZlcnJpZGUgdGhlIG5l
d2VyCnZhbHVlIGZyb20gdGhlIGZpbGUgZW52YmxrIHdoZW4gR1JVQiBmaXJzdCBsb2FkcyB0aGUg
ZmlsZSBhbmQgdGhlbgphcHBsaWVzIHRoZSBleHRlcm5hbCBibG9jayBvbiB0b3Agb2YgaXQuIFRv
IGF2b2lkIHRoaXMsIHdoZW5ldmVyIGEKdmFyaWFibGUgaXMgdXBkYXRlZCBpbiB0aGUgZmlsZSBl
bnZibGssIGFueSBzYW1lIG5hbWVkIGtleSBpbiB0aGUKZXh0ZXJuYWwgYmxvY2sgaXMgZGVsZXRl
ZC4KClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3
ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlz
aCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogdXRpbC9ncnViLWVkaXRlbnYuYyB8IDU4
ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLQogMSBmaWxlIGNo
YW5nZWQsIDU2IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRp
bC9ncnViLWVkaXRlbnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKaW5kZXggYzg4OTczY2Y4Li42
ZWJmYWM0M2YgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKKysrIGIvdXRpbC9ncnVi
LWVkaXRlbnYuYwpAQCAtNDE4LDEyICs0MTgsMzUgQEAgZnNfZW52YmxrX3dyaXRlIChncnViX2Vu
dmJsa190IGVudmJsaykKICAgZmNsb3NlIChmcCk7CiB9CiAKK3N0cnVjdCB2YXJfbG9va3VwX2N0
eCB7CisgIGNvbnN0IGNoYXIgKnZhcm5hbWU7CisgIGJvb2wgZm91bmQ7Cit9OwordHlwZWRlZiBz
dHJ1Y3QgdmFyX2xvb2t1cF9jdHggdmFyX2xvb2t1cF9jdHhfdDsKKworc3RhdGljIGludAordmFy
X2xvb2t1cF9pdGVyIChjb25zdCBjaGFyICp2YXJuYW1lLCBjb25zdCBjaGFyICp2YWx1ZSBfX2F0
dHJpYnV0ZV9fICgodW51c2VkKSksIHZvaWQgKmhvb2tfZGF0YSkKK3sKKyAgdmFyX2xvb2t1cF9j
dHhfdCAqY3R4ID0gKHZhcl9sb29rdXBfY3R4X3QgKikgaG9va19kYXRhOworCisgIGlmIChncnVi
X3N0cmNtcCAoY3R4LT52YXJuYW1lLCB2YXJuYW1lKSA9PSAwKQorICAgIHsKKyAgICAgIGN0eC0+
Zm91bmQgPSB0cnVlOworICAgICAgcmV0dXJuIDE7CisgICAgfQorICByZXR1cm4gMDsKK30KKwog
c3RhdGljIHZvaWQKIHNldF92YXJpYWJsZXMgKGNvbnN0IGNoYXIgKm5hbWUsIGludCBhcmdjLCBj
aGFyICphcmd2W10pCiB7CiAgIGdydWJfZW52YmxrX3QgZW52YmxrOworICBncnViX2VudmJsa190
IGVudmJsa19vbl9ibG9jayA9IE5VTEw7CiAKICAgZW52YmxrID0gb3Blbl9lbnZibGtfZmlsZSAo
bmFtZSk7CisgIGlmIChmc19lbnZibGsgIT0gTlVMTCkKKyAgICBlbnZibGtfb25fYmxvY2sgPSBm
c19lbnZibGstPm9wcy0+b3BlbiAoZW52YmxrKTsKKwogICB3aGlsZSAoYXJnYykKICAgICB7CiAg
ICAgICBjaGFyICpwOwpAQCAtNDM0LDE1ICs0NTcsNDYgQEAgc2V0X3ZhcmlhYmxlcyAoY29uc3Qg
Y2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAogICAgICAgKihwKyspID0gMDsK
IAotICAgICAgaWYgKCEgZ3J1Yl9lbnZibGtfc2V0IChlbnZibGssIGFyZ3ZbMF0sIHApKQotICAg
ICAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJsb2NrIHRvbyBzbWFs
bCIpKTsKKyAgICAgIGlmICgoc3RyY21wIChhcmd2WzBdLCAibmV4dF9lbnRyeSIpID09IDApICYm
IGVudmJsa19vbl9ibG9jayAhPSBOVUxMKQorCXsKKwkgIGlmIChncnViX2VudmJsa19zZXQgKGVu
dmJsa19vbl9ibG9jaywgYXJndlswXSwgcCkgPT0gMCkKKwkgICAgZ3J1Yl91dGlsX2Vycm9yICgi
JXMiLCBfKCJlbnZpcm9ubWVudCBibG9jayB0b28gc21hbGwiKSk7CisJICBnb3RvIG5leHQ7CisJ
fQorCisgICAgICBpZiAoc3RyY21wIChhcmd2WzBdLCAiZW52X2Jsb2NrIikgPT0gMCkKKwl7CisJ
ICBncnViX3V0aWxfd2FybiAoXygiY2FuJ3Qgc2V0IGVudl9ibG9jayBhcyBpdCdzIHJlYWQtb25s
eSIpKTsKKwkgIGdvdG8gbmV4dDsKKwl9CisKKyAgICAgIGlmIChncnViX2VudmJsa19zZXQgKGVu
dmJsaywgYXJndlswXSwgcCkgPT0gMCkKKwlncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmly
b25tZW50IGJsb2NrIHRvbyBzbWFsbCIpKTsKIAorICAgICAgaWYgKGVudmJsa19vbl9ibG9jayAh
PSBOVUxMKQorCXsKKwkgIHZhcl9sb29rdXBfY3R4X3QgY3R4ID0geworCSAgICAudmFybmFtZSA9
IGFyZ3ZbMF0sCisJICAgIC5mb3VuZCA9IGZhbHNlCisJICB9OworCisJICBncnViX2VudmJsa19p
dGVyYXRlIChlbnZibGtfb25fYmxvY2ssICZjdHgsIHZhcl9sb29rdXBfaXRlcik7CisJICBpZiAo
Y3R4LmZvdW5kID09IHRydWUpCisJICAgIGdydWJfZW52YmxrX2RlbGV0ZSAoZW52YmxrX29uX2Js
b2NrLCBhcmd2WzBdKTsKKwl9CisgbmV4dDoKICAgICAgIGFyZ2MtLTsKICAgICAgIGFyZ3YrKzsK
ICAgICB9CiAKICAgd3JpdGVfZW52YmxrIChuYW1lLCBlbnZibGspOwogICBncnViX2VudmJsa19j
bG9zZSAoZW52YmxrKTsKKworICBpZiAoZW52YmxrX29uX2Jsb2NrICE9IE5VTEwpCisgICAgewor
ICAgICAgZnNfZW52YmxrLT5vcHMtPndyaXRlIChlbnZibGtfb25fYmxvY2spOworICAgICAgZ3J1
Yl9lbnZibGtfY2xvc2UgKGVudmJsa19vbl9ibG9jayk7CisgICAgfQogfQogCiBzdGF0aWMgdm9p
ZAotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
