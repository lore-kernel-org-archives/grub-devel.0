Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1A9E31099B34
	for <grub-devel@archiver.kernel.org>; Fri, 20 Mar 2026 18:48:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w3etD-0004Rr-DJ; Fri, 20 Mar 2026 14:48:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1w3b5M-0003yn-R4
 for grub-devel@gnu.org; Fri, 20 Mar 2026 10:44:25 -0400
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1w3b5K-0006G1-DJ
 for grub-devel@gnu.org; Fri, 20 Mar 2026 10:44:24 -0400
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-899fc265126so27694126d6.1
 for <grub-devel@gnu.org>; Fri, 20 Mar 2026 07:44:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre-com.20230601.gappssmtp.com; s=20230601; t=1774017860; x=1774622660;
 darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=vJqt/QuW751RtOGe3287CNIbdXfaLOHmbvpRO5S9EIE=;
 b=tzxX8fyjgpaq4Frtpc5ROsIjpetBkiTc4DJUhCdkwg6BFavWXY7jazqwT/woyReZd9
 PhN7S/JG8Yvnin5Yrk4bbY/r61lNSpNoscWiSzVHoB3bRAwnmsXW146LXLT/e1on19EG
 dJftn1HHAqgjcZdtk5WJ9M2P+IjnPu3lGDMuGXVI2cbgLYYqlh91cQ/bmmbABfC2JomT
 IdGYOfFrnTnyKlXw0IqSyFI/lfUMhWjRToKWWU6ZlEckvw3ut+k0UMSeAdV8HB6nNpf3
 5fQSJfzRP4QIO1htnPNpZ52YqLS7Sc9SESBrFPwKEmW9CgAQbo2rhm7Iu3nvwi9UMeo/
 E6lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1774017860; x=1774622660;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=vJqt/QuW751RtOGe3287CNIbdXfaLOHmbvpRO5S9EIE=;
 b=hZgH9mBxyOQFCFidndzOCFzXZSmvUiIQaHKkdj+oeZGI0INWlLFuffBoBVRBO6zEC5
 fJFaqy24mWqTrUyQ2j+Y0EseGm1c4SXRRXlXONg7wGGLIcJRv5J9D8f53ldQ7ppmziD/
 c15PyzximA8iFnIdARSaAm+ywm9+qO3ZQ5GtNCGAw1k0OmOpMHR5rXNZo8oxdVPbKWdh
 TawsktO/iXKPKqYKgz/fd60ZZucOudfVtu0bpExoEZOqr2MG8E7jecRLnOvAzHkCKC7d
 ub5mVRZf+Px7guLi98Fpz3SIRN8+JSaDA1vEuu8F7PO/Fm9LR7yFROwmbJRDvMkE5r99
 b+MA==
X-Gm-Message-State: AOJu0YzMI1AuoNuHBdlKyUmIcsl5Ud1IrmzOKgqfhC3xz9DPoch9UcQD
 fZkrLhlG5P+BM43vYGCZ2XTzX/GCd4UzwvjPiURvAG4lhaLRr0XYjHliH6duNbWkjJ5LPKK7IH6
 h0Hu8taE=
X-Gm-Gg: ATEYQzxRXYcP+WIdCtPFGGDjvWgLhOKp8FEP2OxnM/zWNwDw0IlXoRE8YN8Z/xMeooN
 WeEpmhxIEPJpscaL1FkcrtkyS+fP6cDAVjExxMz2P53RHDljbFBOCBuVBLAbSLKwP7Mlbk3+67I
 T1sT97L4ivozp/vqZfZ2xrf5k1d511HlFHrhVnWK9DCec07SDbY0N2eCU1vFmD3fB3T/5ekhgmp
 W9+Mnladlrpel2bcH4Ejc5rum16zxkNEJen0zLqyOjtz6sn69xMIrm9TK/8LyLwRBfkTpOUMgff
 YbJ1bkoGz5l3jxGM0vvODSSbetdZvf7cuZT+7hM+fsCbUkbjFF3j1hiYGTFobkWSmtdO803WKpV
 y0XpgW6psSbyzlOQvD4hdlFfY33VY3j0F8ku/aLOe1kkETrhtCtbzSOeVlstvgFIqsu4hk4MBNW
 Ijbh5xbyWL/6ZxKODnrVS/f2/8TtQ=
X-Received: by 2002:a05:6214:5712:b0:89a:107a:5ad with SMTP id
 6a1803df08f44-89c85a7d328mr48113556d6.45.1774017859661; 
 Fri, 20 Mar 2026 07:44:19 -0700 (PDT)
Received: from localhost ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-89c8537f842sm23705786d6.48.2026.03.20.07.44.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 20 Mar 2026 07:44:19 -0700 (PDT)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: grub-devel@gnu.org
Cc: jason@montleon.com,
	Trevor Gamblin <tgamblin@baylibre.com>
Subject: [PATCH] Use medany instead of large model for RISCV
Date: Fri, 20 Mar 2026 10:44:15 -0400
Message-ID: <20260320144415.411971-1-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=tgamblin@baylibre.com; helo=mail-qv1-xf2a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 20 Mar 2026 14:48:05 -0400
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

RnJvbTogSmFzb24gTW9udGxlb24gPGphc29uQG1vbnRsZW9uLmNvbT4KClVwc3RyZWFtLVN0YXR1
czogU3VibWl0dGVkIFtodHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/NjU5MDldCgpTaWdu
ZWQtb2ZmLWJ5OiBKYXNvbiBNb250bGVvbiA8amFzb25AbW9udGxlb24uY29tPgpTaWduZWQtb2Zm
LWJ5OiBUcmV2b3IgR2FtYmxpbiA8dGdhbWJsaW5AYmF5bGlicmUuY29tPgotLS0KV2UgaGF2ZSBy
ZWNlbnRseSBhZGRlZCB0aGlzIHRvIHRoZSBvcGVuZW1iZWRkZWQtY29yZSBsYXllciB0byBoZWxw
IHdpdGggUklTQy1WCmJ1aWxkcyBvbiBjZXJ0YWluIHBsYXRmb3JtcyAoZS5nLiB0aGUgVmlzaW9u
Rml2ZSAyKS4gSSBoYXZlIGxlZnQgdGhlIHBhdGNoIGFzIGl0CmlzIHRoZXJlLCBpbmNsdWRpbmcg
dGhlIGxpbmsgdG8gdGhlIG9yaWdpbmFsIGJ1ZyBzdWJtaXNzaW9uIGFuZCB0aGUgYXV0aG9yJ3MK
YXR0cmlidXRpb24uIEphc29uLCBpZiB5b3Ugd291bGQgbGlrZSB0byBjaGFuZ2UgdGhlIGF0dHJp
YnV0aW9uIG9yIGFueXRoaW5nCmFib3V0IHRoZSBwYXRjaCwgbGV0IG1lIGtub3cgYW5kIEkgY2Fu
IHJlLXN1Ym1pdC4KCiBjb25maWd1cmUuYWMgfCA2ICsrKystLQogMSBmaWxlIGNoYW5nZWQsIDQg
aW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMg
Yi9jb25maWd1cmUuYWMKaW5kZXggZDE5ZmI2MjVkLi4yYTA3MGM1NzcgMTAwNjQ0Ci0tLSBhL2Nv
bmZpZ3VyZS5hYworKysgYi9jb25maWd1cmUuYWMKQEAgLTE2NzUsNyArMTY3NSw3IEBAIGZpXQog
CiBDRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIgogCi1pZiB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSB4ODZf
NjQgfHwgdGVzdCAiJHRhcmdldF9jcHUiID0gc3BhcmM2NCB8fCB0ZXN0ICIkdGFyZ2V0X2NwdSIg
PSByaXNjdjY0IDsgdGhlbgoraWYgdGVzdCAiJHRhcmdldF9jcHUiID0geDg2XzY0IHx8IHRlc3Qg
IiR0YXJnZXRfY3B1IiA9IHNwYXJjNjQgOyB0aGVuCiAgICMgVXNlIGxhcmdlIG1vZGVsIHRvIHN1
cHBvcnQgNEcgbWVtb3J5CiAgIEFDX0NBQ0hFX0NIRUNLKFt3aGV0aGVyIG9wdGlvbiAtbWNtb2Rl
bD1sYXJnZSB3b3Jrc10sIGdydWJfY3ZfY2NfbWNtb2RlbCwgWwogICAgIENGTEFHUz0iJFRBUkdF
VF9DRkxBR1MgLW1jbW9kZWw9bGFyZ2UiCkBAIC0xNjg1LDkgKzE2ODUsMTEgQEAgaWYgdGVzdCAi
JHRhcmdldF9jcHUiID0geDg2XzY0IHx8IHRlc3QgIiR0YXJnZXRfY3B1IiA9IHNwYXJjNjQgfHwg
dGVzdCAiJHRhcmdldF8KICAgXSkKICAgaWYgdGVzdCAieCRncnViX2N2X2NjX21jbW9kZWwiID0g
eHllczsgdGhlbgogICAgIFRBUkdFVF9DRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tY21vZGVsPWxh
cmdlIgotICBlbGlmIHRlc3QgIiR0YXJnZXRfY3B1IiA9IHNwYXJjNjQgfHwgdGVzdCAiJHRhcmdl
dF9jcHUiID0gcmlzY3Y2NDsgdGhlbgorICBlbGlmIHRlc3QgIiR0YXJnZXRfY3B1IiA9IHNwYXJj
NjQ7IHRoZW4KICAgICBUQVJHRVRfQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAtbWNtb2RlbD1tZWRh
bnkiCiAgIGZpCitlbGlmIHRlc3QgIiR0YXJnZXRfY3B1IiA9IHJpc2N2NjQgOyB0aGVuCisgICAg
VEFSR0VUX0NGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW1jbW9kZWw9bWVkYW55IgogZmkKIAogIyBT
dGFjayBzbWFzaGluZyBwcm90ZWN0b3IuCi0tIAoyLjUzLjAKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
