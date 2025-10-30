Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F0538CCF9F6
	for <grub-devel@archiver.kernel.org>; Thu, 30 Oct 2025 06:15:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vELvH-0007DK-O1; Thu, 30 Oct 2025 02:14:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vELvE-0007Aj-Hn
 for grub-devel@gnu.org; Thu, 30 Oct 2025 02:14:09 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vELv6-0003oR-GC
 for grub-devel@gnu.org; Thu, 30 Oct 2025 02:14:08 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3ece0e4c5faso620153f8f.1
 for <grub-devel@gnu.org>; Wed, 29 Oct 2025 23:13:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1761804834; x=1762409634; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=h/q50lAgPnuTdjbX5CE/KrtUdNePs2Qj3BfYeToqOeQ=;
 b=WoOkz/D4undU1Oxk08cGrONRjkkUROs+pd34C4IRBYX9VI84qJ2I+VZOWIUG8qof1b
 3wYSscbGQAC/9henXiHn6qQ1aMOi91TcPCTMZSe6crbXlg6eLqZ6TNAkIKEaZH/M/Zk4
 MLVj4yC5wfvj/A5i5iD95xsdCZ7gzGje9HlK8nSVSMQPjRDmFFt+ZGXvWcbLKmZyGQ6y
 3XCjqVmctytDstbLx7KT35eM3qOM8ZV6+26eNbqeQvSgc11emUPNDhFagPkwBdVuhN9b
 sY66X/192HPeysMptouSMTG/SuIIpuNOQVLMhaQpqm3/dyYUx1GX8tsUrHKNuRcDJjo+
 J2bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761804834; x=1762409634;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=h/q50lAgPnuTdjbX5CE/KrtUdNePs2Qj3BfYeToqOeQ=;
 b=dkOb1yJWHRRfKe/TPVVayp9BOgS5XFDXhdXXbIhLJR+jOlSGvuRo3FcD9N+oQ9Q6Xg
 TGJ1KUbQeQAdMpSJs5XmaCJdYGRpVi69geW5CyRa7S5V59G21EhaGeoV87R8Y5Y9A6c7
 TL7v6mbp/E1dfUfOv2an1DVkoeBYokJGIuHPUaXu8p12XEiudefCaa/Y8l4zY90vG+fK
 sBEOwU4uLo0Wu6kEwxahANYLlV+JEzDzDZIgT9fIBZnwUIRkMhSyHRp7QhT5qgycU8RJ
 sZgN6k4+nzJu7FL+JOH41zNIKX0DGFJAbaBDfziHEHxuv7wyk5jR1V3Muu0FCnsl0yqF
 iM9w==
X-Gm-Message-State: AOJu0Yz+TsrnGD5+V7qcg5iqigrdprTxluiS1UbWYpj5zdVrlpJnFbf8
 gHseHaAL4E5RL33oXOHDxZgebZhvcxlBYLPQBG41osFLiyTpSRDSODUvdh/vmENtTuU=
X-Gm-Gg: ASbGncvDlQrs/AhJmr9t6QDh8lpaX0w+orfmfbXkss6Vf8U0E9gQ7DB+mfJ+vBvYcd6
 nhYUac+kUrqKHmhJj+6vYCtiaWxX8CVmIj4eEiBF4sFIUAhl6jtxkGzPxeD53MeDcid7rfk0P7t
 GExu0rDIRkRaowIQYGmSYfra0qeXGMLcrpXwoYVgTN7IABpkpKH7BqD6j8CUcGWfOXjTaEpJ2+l
 PLqMNTL/tAIfzPxXSGTXxAAg/UeHGaMwgr/CVxWzVvVmfGs1h83b2cCzhQQoyZtIpLFY95iVnFw
 p8KNYPqIr/bPpA+2u8V1K+oFogjUX85GXtNt9yXOdx2tq/65hx+cy9Xmbq3GtkTmJsdwzKHei4z
 jD3ksKayf4t4Qgr/mLqTI+/glva0c0IeU1eAsNwMzU3ZOJv1H61RSbkiEA9GyuKeISiE0enHW5o
 4HIwtoZ4Qfwrfyqu3q3NltA85JuugutONae6WL+6ZYdQ==
X-Google-Smtp-Source: AGHT+IETuTinjLcWqZGkVaVLw/zK/sLhZGGDkZK4A77Y5NX9n9sb14TOo39nNhrfUtuBwDhfPw6z3w==
X-Received: by 2002:a05:6000:4028:b0:429:9323:2bec with SMTP id
 ffacd0b85a97d-429b4c9afb9mr1592586f8f.40.1761804833691; 
 Wed, 29 Oct 2025 23:13:53 -0700 (PDT)
Received: from GaryLaptop (111-240-131-223.dynamic-ip.hinet.net.
 [111.240.131.223]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29498d0a60fsm172026775ad.39.2025.10.29.23.13.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 29 Oct 2025 23:13:53 -0700 (PDT)
Date: Thu, 30 Oct 2025 14:13:49 +0800
To: Lars Wendler <polynomial-c@gmx.de>
Subject: Re: [PATCH] configure.ac: avoid bashisms
Message-ID: <yvcber47feftacagpslbbfrs3wf53wvalwlyynpjsqjolbajg7@qkqzxkqxz4gt>
References: <20251029093131.8286-1-polynomial-c@gmx.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251029093131.8286-1-polynomial-c@gmx.de>
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=glin@suse.com; helo=mail-wr1-x42f.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBPY3QgMjksIDIwMjUgYXQgMTA6MzE6MzFBTSArMDEwMCwgTGFycyBXZW5kbGVyIHZp
YSBHcnViLWRldmVsIHdyb3RlOgpIaSBMYXJzLAoKPiBvciBlbHNlIGNvbmZpZ3VyZSBjaGVjayBk
b2Vzbid0IHN1Y2NlZWQgd2l0aCBub24tYmFzaCBzaGVsbCAoZS5nLiBkYXNoKToKPiAKPiAgIGNo
ZWNraW5nIHdoZXRoZXIgdG8gZW5hYmxlIEFNRDY0IGFzKDEpIGZlYXR1cmUgZGV0ZWN0aW9uLi4u
IC92YXIvdG1wL3BvcnRhZ2Uvc3lzLWJvb3QvZ3J1Yi0yLjE0X3JjMS93b3JrL2dydWItMi4xNH5y
YzEvY29uZmlndXJlOiAzOTE3NjogdGVzdDogeHg4Nl82NDogdW5leHBlY3RlZCBvcGVyYXRvcgo+
ICAgbm8KPiAKPiBhbmQgbGF0ZXIgYnVpbGQgZmFpbHMgd2l0aAo+IAo+ICAgL3Zhci90bXAvcG9y
dGFnZS9zeXMtYm9vdC9ncnViLTIuMTRfcmMxL3dvcmsvZ3J1Yi0yLjE0fnJjMS9ncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1ncnViL3NyYy9od2YteDg2LmM6IEluIGZ1bmN0aW9uIOKAmGRldGVjdF94
ODZfZ251Y+KAmToKPiAgIC92YXIvdG1wL3BvcnRhZ2Uvc3lzLWJvb3QvZ3J1Yi0yLjE0X3JjMS93
b3JrL2dydWItMi4xNH5yYzEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9zcmMvaHdmLXg4
Ni5jOjI1MjoxNzogZXJyb3I6IOKAmEhXRl9JTlRFTF9DUFXigJkgdW5kZWNsYXJlZCAoZmlyc3Qg
dXNlIGluIHRoaXMgZnVuY3Rpb24pCj4gICAgIDI1MiB8ICAgICAgIHJlc3VsdCB8PSBIV0ZfSU5U
RUxfQ1BVOwo+ICAgICAgICAgfCAgICAgICAgICAgICAgICAgXn5+fn5+fn5+fn5+fgo+IAo+IGFu
ZCBvdGhlciBjb3JyZXNwb25kaW5nIEhXRl9JTlRFTF8qIGRlZmluaXRpb25zIGJlY2F1c2UgSEFW
RV9DUFVfQVJDSF9YODYgd2FzCj4gZXJyb25lb3VzbHkgbm90IGRlZmluZWQgYnkgY29uZmlndXJl
IHNjcmlwdC4KVGhhbmtzIGZvciBmaXhpbmcgdGhlIGVycm9yLgoKQ291bGQgeW91IGFkZCB5b3Vy
ICJTaWduZWQtb2ZmIiB0byB0aGlzIHBhdGNoPwpXaXRoIHRoYXQgZml4ZWQsCgpSZXZpZXdlZC1i
eTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CgpDaGVlcnMsCgpHYXJ5IExpbgoKPiAtLS0KPiAg
Y29uZmlndXJlLmFjIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEg
ZGVsZXRpb24oLSkKPiAKPiBkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFj
Cj4gaW5kZXggOGE3MmMwNzhlLi4xNzkzN2JhZjQgMTAwNjQ0Cj4gLS0tIGEvY29uZmlndXJlLmFj
Cj4gKysrIGIvY29uZmlndXJlLmFjCj4gQEAgLTExNTAsNyArMTE1MCw3IEBAIGZpCj4gIAo+ICAj
IEltcGxlbWVudGF0aW9uIG9mIHRoZSAtLWRpc2FibGUtYW1kNjQtYXMtZmVhdHVyZS1kZXRlY3Rp
b24gc3dpdGNoLgo+ICBBQ19NU0dfQ0hFQ0tJTkcoW3doZXRoZXIgdG8gZW5hYmxlIEFNRDY0IGFz
KDEpIGZlYXR1cmUgZGV0ZWN0aW9uXSkKPiAtaWYgdGVzdCB4JHRhcmdldF9jcHUgPT0geHg4Nl82
NCAtYSB4JHBsYXRmb3JtID09IHhlZmk7IHRoZW4KPiAraWYgdGVzdCB4JHRhcmdldF9jcHUgPSB4
eDg2XzY0IC1hIHgkcGxhdGZvcm0gPSB4ZWZpOyB0aGVuCj4gICAgQ1BQRkxBR1NfR0NSWV9BU009
Ii1EX194ODZfNjQgLURIQVZFX0NQVV9BUkNIX1g4NiIKPiAgICBBQ19BUkdfRU5BQkxFKGFtZDY0
LWFzLWZlYXR1cmUtZGV0ZWN0aW9uLAo+ICAgICAgQVNfSEVMUF9TVFJJTkcoWy0tZGlzYWJsZS1h
bWQ2NC1hcy1mZWF0dXJlLWRldGVjdGlvbl0sCj4gLS0gCj4gMi41MS4yCj4gCj4gCj4gX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1h
aWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
