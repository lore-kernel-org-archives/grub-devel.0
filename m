Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 419A0D111B0
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 07:35:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7raO-0006hw-M4; Mon, 04 Nov 2024 02:33:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7raH-0006Y2-Av
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:33:09 -0500
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7raF-0006ZP-Hy
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:33:09 -0500
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-539e6c754bdso3712317e87.2
 for <grub-devel@gnu.org>; Sun, 03 Nov 2024 23:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730705586; x=1731310386; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KMj/VQPPV1RYNEldqEcbKkJnarYf6qHgMPFVPnw/85U=;
 b=N7GPZHLaH5jPAvsgtZHvPwD6Vts8VDf9UJfOpw1Egzq4Oc9XogU9d680538NtY78jx
 5y1W/wcWjiFwN/WnXbQ/oag2cj2tAZ9BOITL3n1B5ktVnGF+54nQjos33FCCrGPxPo6b
 R4POSWLMniVJx2wMv+uTBy573RbEXZEN98VIY/yZ35wrmAyszfzjICUoxllIYScV4Oag
 m33kh5wxZkPyuXQL0Ohx0ACLHiolywHGuoaEVAQrOs6q4nR987+c28Qm73nM7AeyIxWY
 vMG/gtApw0PP/vlD011qPCfWZHTr/4FvP04x+m3CkhCo68ic8BTli13yVjuatvK5iPxO
 91JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730705586; x=1731310386;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=KMj/VQPPV1RYNEldqEcbKkJnarYf6qHgMPFVPnw/85U=;
 b=qZ4+DmZ2udpsmzW9gTQ1F/6s6SC4XDGf9W2uewlPeuMlQyijCOKfY+ZrV3HIu5Nu+E
 mEbwZp/Zf+bqkM5pQtqL6l6aV2UcoTOAXt7oFAvxORIQvySJMO5nAPbPFObat8favN0x
 ay1vqeaW4ahXYqdDKyP++kYBC3AkKHOlsvr6yi5EQqYyi9pQN+l7quSFek0sz3WbrwMM
 RFEC2z7gjBJMcXm998jAH2DLOIEc0FWDR0PIsZAugn29HOJnDvQXOAHJ933ERI6IcCEB
 iOIO5OhDFw3KtrYpiodXWXg2Ki4MEcrdjwiy4VmBAP3Dr62BCm4OUY5l+ZvkOvegsHAe
 mv9A==
X-Gm-Message-State: AOJu0Yzwy0lIQfpJ4nmL/lIqM4dgYhMvtWi9QnIJg7Bu4AlgOefBl7Mh
 PEcgKH5XEqphIx2BO5jb7FgQoInN/5xLqfx1jP+5gIr8NTpTqV6CAV6qguMQDlTqIWTHVkfzYKs
 u
X-Google-Smtp-Source: AGHT+IHTbU0U4RMGKtPEWqZc+e8XRypG4L3R3KmoFIgkQ6/xftsNPyrxFUgHWq2IyURlmkMB0OIbeg==
X-Received: by 2002:a05:6512:3a91:b0:52e:e3c3:643f with SMTP id
 2adb3069b0e04-53c79e158c3mr6465812e87.2.1730705585587; 
 Sun, 03 Nov 2024 23:33:05 -0800 (PST)
Received: from localhost (111-240-133-9.dynamic-ip.hinet.net. [111.240.133.9])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-211057d8d4dsm54820745ad.270.2024.11.03.23.33.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 03 Nov 2024 23:33:05 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v21 15/33] asn1_test: enable the testcase only when
 GRUB_LONG_MAX is larger than GRUB_INT_MAX
Date: Mon,  4 Nov 2024 15:31:48 +0800
Message-ID: <20241104073208.8692-16-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241104073208.8692-1-glin@suse.com>
References: <20241104073208.8692-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=glin@suse.com; helo=mail-lf1-x130.google.com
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

VGhlcmUgaXMgYSB0ZXN0Y2FzZSB0byB0ZXN0IHRoZSB2YWx1ZXMgbGFyZ2VyIHRoYW4gJ2ludCcg
YnV0IHNtYWxsZXIKdGhhbiAnbG9uZycuIEhvd2V2ZXIsIGZvciBzb21lIGFyY2hpdGVjdHVyZXMs
ICdsb25nJyBhbmQgJ2ludCcgYXJlIHRoZQpzYW1lLCBhbmQgdGhlIGNvbXBpbGVyIG1heSBpc3N1
ZSBhIHdhcm5pbmcgbGlrZSB0aGlzOgoKZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMvVGVzdF9v
dmVyZmxvdy5jOjQ4OjUwOiBlcnJvcjogbGVmdCBzaGlmdCBvZiBuZWdhdGl2ZSB2YWx1ZSBbLVdl
cnJvcj1zaGlmdC1uZWdhdGl2ZS12YWx1ZV0KICAgICAgIHVuc2lnbmVkIGxvbmcgbnVtID0gKChs
b25nKSBHUlVCX1VJTlRfTUFYKSA8PCAyOwogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIF5+CgpUbyBhdm9pZCB1bm5lY2Vzc2FyeSBlcnJvciB0aGUgdGVz
dGNhc2UgaXMgZW5hYmxlZCBvbmx5IHdoZW4KR1JVQl9MT05HX01BWCBpcyBsYXJnZXIgdGhhbiBH
UlVCX0lOVF9NQVguCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5l
dD4KU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+ClJldmlld2VkLWJ5OiBE
YW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIC4uLi10aGUtdGVzdGNh
c2Utb25seS13aGVuLUdSVUJfTE9OR19NQS5wYXRjaCB8IDQ4ICsrKysrKysrKysrKysrKysrKysK
IDEgZmlsZSBjaGFuZ2VkLCA0OCBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1
Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMTMtYXNuMV90ZXN0LWVuYWJsZS10aGUtdGVz
dGNhc2Utb25seS13aGVuLUdSVUJfTE9OR19NQS5wYXRjaAoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDEzLWFzbjFfdGVzdC1lbmFibGUtdGhlLXRlc3RjYXNl
LW9ubHktd2hlbi1HUlVCX0xPTkdfTUEucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBh
dGNoZXMvMDAxMy1hc24xX3Rlc3QtZW5hYmxlLXRoZS10ZXN0Y2FzZS1vbmx5LXdoZW4tR1JVQl9M
T05HX01BLnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uYTgxYTM1
MGM5Ci0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAw
MTMtYXNuMV90ZXN0LWVuYWJsZS10aGUtdGVzdGNhc2Utb25seS13aGVuLUdSVUJfTE9OR19NQS5w
YXRjaApAQCAtMCwwICsxLDQ4IEBACitGcm9tIDZkMzA4ZDkwNTM0NDdkY2MwMDNhOWNhNzQwYzQ3
YzAwOTMyZDM1NjkgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KK0RhdGU6IE1vbiwgNyBPY3QgMjAyNCAxMTozMzoxOSArMDgwMAorU3ViamVj
dDogW1BBVENIIDEzLzEzXSBhc24xX3Rlc3Q6IGVuYWJsZSB0aGUgdGVzdGNhc2Ugb25seSB3aGVu
IEdSVUJfTE9OR19NQVgKKyBpcyBsYXJnZXIgdGhhbiBHUlVCX0lOVF9NQVgKKworVGhlcmUgaXMg
YSB0ZXN0Y2FzZSB0byB0ZXN0IHRoZSB2YWx1ZXMgbGFyZ2VyIHRoYW4gJ2ludCcgYnV0IHNtYWxs
ZXIKK3RoYW4gJ2xvbmcnLiBIb3dldmVyLCBmb3Igc29tZSBhcmNoaXRlY3R1cmVzLCAnbG9uZycg
YW5kICdpbnQnIGFyZSB0aGUKK3NhbWUsIGFuZCB0aGUgY29tcGlsZXIgbWF5IGlzc3VlIGEgd2Fy
bmluZyBsaWtlIHRoaXM6CisKK2dydWItY29yZS90ZXN0cy9hc24xL3Rlc3RzL1Rlc3Rfb3ZlcmZs
b3cuYzo0ODo1MDogZXJyb3I6IGxlZnQgc2hpZnQgb2YgbmVnYXRpdmUgdmFsdWUgWy1XZXJyb3I9
c2hpZnQtbmVnYXRpdmUtdmFsdWVdCisgICAgICAgdW5zaWduZWQgbG9uZyBudW0gPSAoKGxvbmcp
IEdSVUJfVUlOVF9NQVgpIDw8IDI7CisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIF5+CisKK1RvIGF2b2lkIHVubmVjZXNzYXJ5IGVycm9yIHRoZSB0ZXN0
Y2FzZSBpcyBlbmFibGVkIG9ubHkgd2hlbgorR1JVQl9MT05HX01BWCBpcyBsYXJnZXIgdGhhbiBH
UlVCX0lOVF9NQVguCisKK1NpZ25lZC1vZmYtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMu
bmV0PgorU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CitSZXZpZXdlZC1i
eTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KKy0tLQorIGdydWItY29y
ZS90ZXN0cy9hc24xL3Rlc3RzL1Rlc3Rfb3ZlcmZsb3cuYyB8IDMgKystCisgMSBmaWxlIGNoYW5n
ZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL3Rlc3RzL2FzbjEvdGVzdHMvVGVzdF9vdmVyZmxvdy5jIGIvZ3J1Yi1jb3JlL3Rlc3RzL2Fz
bjEvdGVzdHMvVGVzdF9vdmVyZmxvdy5jCitpbmRleCA2NTg0M2FiZjYuLmZkZWZmNTYzNCAxMDA2
NDQKKy0tLSBhL2dydWItY29yZS90ZXN0cy9hc24xL3Rlc3RzL1Rlc3Rfb3ZlcmZsb3cuYworKysr
IGIvZ3J1Yi1jb3JlL3Rlc3RzL2FzbjEvdGVzdHMvVGVzdF9vdmVyZmxvdy5jCitAQCAtNDMsNyAr
NDMsNyBAQCB0ZXN0X292ZXJmbG93ICh2b2lkKQorIAorICAgLyogVGVzdCB0aGF0IHZhbHVlcyBs
YXJnZXIgdGhhbiBpbnQgYnV0IHNtYWxsZXIgdGhhbiBsb25nIGFyZQorICAgICAgcmVqZWN0ZWQu
ICBUaGlzIGxpbWl0YXRpb24gd2FzIGludHJvZHVjZWQgd2l0aCBsaWJ0YXNuMSAyLjEyLiAqLwor
LSAgaWYgKEdSVUJfTE9OR19NQVggPiBHUlVCX0lOVF9NQVgpCisrI2lmIChHUlVCX0xPTkdfTUFY
ID4gR1JVQl9JTlRfTUFYKQorICAgICB7CisgICAgICAgdW5zaWduZWQgbG9uZyBudW0gPSAoKGxv
bmcpIEdSVUJfVUlOVF9NQVgpIDw8IDI7CisgICAgICAgdW5zaWduZWQgY2hhciBkZXJbMjBdOwor
QEAgLTYxLDYgKzYxLDcgQEAgdGVzdF9vdmVyZmxvdyAodm9pZCkKKyAJICByZXR1cm4gMTsKKyAJ
fQorICAgICB9CisrI2VuZGlmCisgCisgICAvKiBUZXN0IHRoYXQgdmFsdWVzIGxhcmdlciB0aGFu
IHdvdWxkIGZpdCBpbiB0aGUgaW5wdXQgc3RyaW5nIGFyZQorICAgICAgcmVqZWN0ZWQuICBUaGlz
IHByb2JsZW0gd2FzIGZpeGVkIGluIGxpYnRhc24xIDIuMTIuICovCistLSAKKzIuNDMuMAorCi0t
IAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
