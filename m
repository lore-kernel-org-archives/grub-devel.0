Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C23F3CA0EDC
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 06:46:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uoz2w-0004tM-7C; Thu, 21 Aug 2025 02:45:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uoz2i-0004s2-Da
 for grub-devel@gnu.org; Thu, 21 Aug 2025 02:45:00 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uoz2S-0007mf-PE
 for grub-devel@gnu.org; Thu, 21 Aug 2025 02:44:55 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-3b9e414ef53so430523f8f.2
 for <grub-devel@gnu.org>; Wed, 20 Aug 2025 23:44:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1755758670; x=1756363470; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=i5wg6KSy3h5fepdV1n8D5BURfi/x16kHkNneikOJNQ4=;
 b=MQ5iPuyMl0zKQjDiheWs22cLO/n0DOUJmI7+fJt5rnvVUHHAI2gnLrAgnDZuiVAXIr
 b5uAq0wIkmBZx1Sx/FEQHIoJL8/PPiMIyXN4ubsOvWvJ90bse3TdXcrdnJ4+sqWtscHn
 c73vwa4Nm6SzEb4rilF0SnzhnQsgYKZ92UEn1smagWIyLlFJuAl6g00mqGWJiou3euAH
 rMocCSa+3VZRE/h+vK0byAN+rXoPjq2os1ySOtRaFhpmzR7OCuCNMh10UphN3cNpgl8r
 ispKUGYq1RVll877ApRhQkxeoyCo9PDNWFH6UVQTRscIPXj3+cDUbS9qpZKwMXlbtunv
 F4nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755758670; x=1756363470;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=i5wg6KSy3h5fepdV1n8D5BURfi/x16kHkNneikOJNQ4=;
 b=Wmmf0qo90HkBCNf9JvMy+GKSVnGc62DKvSz+ypZCFWjl+TWesCIzH2kDiDtw5nXNeM
 p6U7owL37eB8O9RZ2fxBilah0qmi1+Jv6V224XemI5zk7/whbUXr9RY9p3OOdkbHGM2Z
 qN9j7C0FPPNNdw4EDAZONijYwepsHZxWm5Qz3reiHFgNVwhuw76VzYK5HfSrWkhyvYnT
 ebZWKJvzMT+aw/xorxptfjHW6s1bqeKZH1EShXbR/oKgpmQhgk9lCB7QJ98LM/cx9NIF
 dtvy3ax8OYpuo4h4QUv1tCrnTi78WHqlMlDiBkZRwnHgc2SQ5krCnqp5IWIId1puaIpx
 mTJw==
X-Gm-Message-State: AOJu0Yyo+7tySUlVX4E52vjBvzFtqvMc5OW6j5cKghI5LZWNOh/LZT7q
 xaHgs1KBLOM/UamhbcXbqNyOKoJ46rLrKdQhs2Q5YJ8Ykc25g9rUZzOnNpz8QKjRYCw=
X-Gm-Gg: ASbGncuHOrXyjUx8I3N9c+DtmXVZjU3HPrGKnygaJpIiaHtInQl7AO+hyNrGw47nPgx
 q+3OeMSd4LWPWCTbslmbdRMp92zWo26Zt3Fp82jUCBb26mOceNLQ7Blcb4OceFABPUYB5PAz889
 mTyIuPr6oFOw50vnRklsJxvQkS15Ng2nGr26zjH2BtiU11s1aN/ybs5lLjXoeUwAJOQUgwPTvhh
 tmyse4PtWVum18Q+SsX5zKXEa3wAoLkILtSjdfXIH768W6zZ3LwgGHRQtRsmzjRG5BSMpTxsnRv
 MRr2lNYgHPEhivlnwX1C1YpJUry0Z35qxrl5FgKD3A1tIlfbMM6YitxJHVZ4dcr0taMSmVMaEAB
 smQ4oGbebhvt+FBVHi6D8p+ayY81xNz6eBhioVF6RnbcmQ6Sqg3WCMQ==
X-Google-Smtp-Source: AGHT+IHXAftBfS9uBauR9+0krCaxkWkuHPfmFnA67SB0oPwpQt2ubNWBzkaH0ywAhsT9b4Eht52xCw==
X-Received: by 2002:a05:6000:1aca:b0:3b7:8473:312c with SMTP id
 ffacd0b85a97d-3c4913d6050mr823438f8f.0.1755758670462; 
 Wed, 20 Aug 2025 23:44:30 -0700 (PDT)
Received: from GaryLaptop (111-240-144-117.dynamic-ip.hinet.net.
 [111.240.144.117]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-324f2c12a5fsm950819a91.21.2025.08.20.23.44.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 20 Aug 2025 23:44:29 -0700 (PDT)
Date: Thu, 21 Aug 2025 14:44:23 +0800
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH v7 20/20] docs/grub: Document appended signature
Message-ID: <ureghrk7crfzr3jzwpgmuu2znasjpf73xeygkjc3nsxlrioxpw@jcz4v5sbyb3c>
References: <20250819131323.57631-1-sudhakar@linux.ibm.com>
 <20250819131323.57631-21-sudhakar@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250819131323.57631-21-sudhakar@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=glin@suse.com; helo=mail-wr1-x42c.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBBdWcgMTksIDIwMjUgYXQgMDY6NDM6MjNQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IFRoaXMgZXhwbGFpbnMgaG93IGFwcGVuZGVkIHNpZ25hdHVyZXMgY2FuIGJl
IHVzZWQgdG8gZm9ybSBwYXJ0IG9mCj4gYSBzZWN1cmUgYm9vdCBjaGFpbiwgYW5kIGRvY3VtZW50
cyB0aGUgY29tbWFuZHMgYW5kIHZhcmlhYmxlcwo+IGludHJvZHVjZWQuCj4gCj4gU2lnbmVkLW9m
Zi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gU2lnbmVkLW9mZi1ieTogU3Vk
aGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+IFJldmlld2VkLWJ5OiBB
dm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIGRvY3MvZ3J1Yi50
ZXhpIHwgNDAxICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysKPiAgMSBmaWxlIGNoYW5nZWQsIDQwMSBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBh
L2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKPiBpbmRleCA1MDcyYmJiMTMuLjdmMDky
NDliMCAxMDA2NDQKPiAtLS0gYS9kb2NzL2dydWIudGV4aQo+ICsrKyBiL2RvY3MvZ3J1Yi50ZXhp
CgotLT44LS0KCj4gK0Bub2RlIFNpZ25pbmcgYSBmaWxlIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0
dXJlCkEgbmV3IG5vZGUgaXMgZGVjbGFyZWQgaGVyZSwgc28gdGhpcyBub2RlIGhhcyB0byBiZSBs
aXN0ZWQgaW4gdGhlIG1lbnUKb2YgJ0BjaGFwdGVyIFNlY3VyaXR5Jy4gT3RoZXJ3aXNlLCAnbWFr
ZWluZm8nIGZhaWxlZCB3aXRoIHRoZSBmb2xsb3dpbmcKbWVzc2FnZXM6CgouLi8uLi9kb2NzL2dy
dWIudGV4aTo5ODU2OiB3YXJuaW5nOiBub2RlIGBTZWN1cml0eScgaXMgdXAgZm9yIGBTaWduaW5n
IGEgZmlsZSB3aXRoIGFuIGFwcGVuZGVkIHNpZ25hdHVyZScgaW4gc2VjdGlvbmluZyBidXQgbm90
IGluIG1lbnUKLi4vLi4vZG9jcy9ncnViLnRleGk6ODkzMzogbm9kZSBgU2VjdXJpdHknIGxhY2tz
IG1lbnUgaXRlbSBmb3IgYFNpZ25pbmcgYSBmaWxlIHdpdGggYW4gYXBwZW5kZWQgc2lnbmF0dXJl
JyBkZXNwaXRlIGJlaW5nIGl0cyBVcCB0YXJnZXQKCkNoZWVycywKCkdhcnkgTGluCgo+ICtAc2Vj
dGlvbiBTaWduaW5nIGEgZmlsZSB3aXRoIGFuIGFwcGVuZGVkIHNpZ25hdHVyZQo+ICtUaGUgWC41
MDkgY2VydGlmaWNhdGUgKHB1YmxpYyBrZXkpIGZpbGUgYW5kIGhhc2ggZmlsZSAoYmluYXJ5L2Nl
cnRpZmljYXRlIGhhc2ggZmlsZSkKPiArY2FuIGJlIHNpZ25lZCB3aXRoIGEgTGludXgga2VybmVs
IG1vZHVsZS1zdHlsZSBhcHBlbmRlZCBzaWduYXR1cmUuCj4gKwo+ICtUaGUgc2lnbmVyLmtleSBp
cyBwcml2YXRlIGtleSB1c2VkIGZvciBzaWduaW5nLCBzaWduZXIuZGVyIGlzIGNvcnJlc3BvbmRp
bmcKPiArcHVibGljIGtleSAoY2VydGlmaWNhdGUpIHVzZWQgZm9yIHNpZ25hdHVyZSB2ZXJpZmlj
YXRpb24uCj4gKwo+ICtAaXRlbWl6ZQo+ICtAaXRlbSBTaWduaW5nIHRoZSBYLjUwOSBjZXJ0aWZp
Y2F0ZSBmaWxlIHVzaW5nIEBmaWxle3NpZ24tZmlsZX0uCj4gK1RoZSBrZXJuZWwuZGVyIGlzIHlv
dXIgWC41MDkgY2VydGlmaWNhdGUgZmlsZS4KPiArQGV4YW1wbGUKPiArCj4gK3NpZ24tZmlsZSBT
SEEyNTYgc2lnbmVyLmtleSBzaWduZXIuZGVyIGtlcm5lbC5kZXIgXAo+ICsgIGtlcm5lbC5kZXIu
c2lnbmVkCj4gKwo+ICtAZW5kIGV4YW1wbGUKPiArQGl0ZW0gU2lnbmluZyB0aGUgaGFzaCBmaWxl
IHVzaW5nIEBmaWxle3NpZ24tZmlsZX0uCj4gK1RoZSBiaW5hcnlfaGFzaCBpcyB5b3VyIGhhc2gg
ZmlsZS4KPiArQGV4YW1wbGUKPiArCj4gK3NpZ24tZmlsZSBTSEEyNTYgc2lnbmVyLmtleSBzaWdu
ZXIuZGVyIGJpbmFyeV9oYXNoIFwKPiArICBiaW5hcnlfaGFzaC5zaWduZWQKPiArCj4gK0BlbmQg
ZXhhbXBsZQo+ICtAZW5kIGl0ZW1pemUKPiArCj4gIEBub2RlIFBsYXRmb3JtIGxpbWl0YXRpb25z
Cj4gIEBjaGFwdGVyIFBsYXRmb3JtIGxpbWl0YXRpb25zCj4gIAo+IC0tIAo+IDIuMzkuNSAoQXBw
bGUgR2l0LTE1NCkKPiAKPiAKPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3Jn
Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
