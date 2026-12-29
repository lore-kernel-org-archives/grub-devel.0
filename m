Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE09606A31F
	for <grub-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf2yitNb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xiWe5-0000Wk-E7; Tue, 29 Dec 2026 07:49:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kururun.sky@gmail.com>)
 id 1xiNsx-0006rF-7z
 for grub-devel@gnu.org; Mon, 28 Dec 2026 22:28:27 -0500
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kururun.sky@gmail.com>)
 id 1xiNsv-0006W4-KG
 for grub-devel@gnu.org; Mon, 28 Dec 2026 22:28:26 -0500
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-5c568ad69ddso4228041e87.3
 for <grub-devel@gnu.org>; Mon, 28 Dec 2026 19:28:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798514902; cv=none;
 d=google.com; s=arc-20260327;
 b=kLApy8sAa+l3/zE7yV5lqiIr9dlb/2oUB1W94MjTme1FyNJPBrBurUowaDIoBk9DgY
 rCheDz8JOlZK3f4g6spBS8yY+ZM8SJugPbpuBG4cdfI/tcHcYA/mp8JnbCxH+1fNC2We
 NmJ+qTRjE5oH+E6Nn9Suuz4XUAXWJSoabB1RlNOhrEl9Jt4E0YJDg7EGf+5/Ha43TJT3
 oFM1Kj7BUcpq8ju6EqUzauItDVdMxpRHsAuzXhEW9Xh31mihUtToV08fM/EcgGiIfN8S
 l+fPpAoWmA/PzN0JjZkBvIzDwCO0IbORsgIgoWwUAOwJhiIgxtjiNrhcR9VByolYHkFN
 S+og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=h6e2tQNDmnbotemHzGlUh7cU0MX4pMKum2ti+GemQHQ=;
 fh=dXb8IbwJZ84KrMp9q78qpPal19eqJPUE8LRa1cYSccw=;
 b=R1vpu91Pi+NO2kLcp3ptdmyDgmAd8rZj0aHNejFPmQgsxUriMHxnivvX2NClwGH79M
 Z1v0CVs1PUn1utRm43C+sve89T0gnC39uF4m6p6eUAaz85GrENrP24yqXMHGCUrWZpVP
 XrKyzdArI2P/Ptr9bg6u/szUQfWzRXE/A6jZr6IxZFevq5dDmaxh81LlT1hsXi2/nyTm
 yfCpFBVJpOmNsUSn332nqSv/rRdLXYRMM3yqWACIytEeKtl12fA7MfTVnUWFFv3INNpY
 Ep1+0uw+BYDdYZoXrRWSshe78O+sdm08IQ63Yh4C7C9oMf9q1v2Fmg/J+NEI0oWhMFEV
 4gxA==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798514902; x=1799119702; darn=gnu.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=h6e2tQNDmnbotemHzGlUh7cU0MX4pMKum2ti+GemQHQ=;
 b=Pf2yitNbdCpLVjTX/HAheW3w26+8WwkX+KsEGbxnQXV4FLS9XxNJh9TVUd2XtMNFDX
 udJfgxHrdSC4izenfGpfHWj5ITXrZSPSi/dQuPLZA7RU6XEl0JAstRhGabA1ImWrpNTz
 /GeKSWTsuV7FYH7IJQWj7hWy1xJHAErqCt0lKQ7DpDmDkDNglwsmANaVG/YwpUHzJOmv
 l3QB20ng7vsRmxCzIwdlexWvhudqcY3oGUQneeGPfTg1TOA1YGNg7euIfW4nrVxHV4z7
 VCd6ACiK00v4L2tlqm/yuc5Iur3iDAGh2ECZWgmE1T/6lWMEb2Zo2W3LJcNja7sTu1mj
 uJZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798514902; x=1799119702;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h6e2tQNDmnbotemHzGlUh7cU0MX4pMKum2ti+GemQHQ=;
 b=urLhBtJ/Lai2oG2IdpGocPHBgkmxJINYM0hVIEjW0cROMbMj8AxNik/ktmY1dw48us
 5yqe1rhRqNKAaJ/5r4vJljzi3ct3N1iOvZuzJqQZMyL1IJpULf6muY/JGk7b2DTZBQAy
 VqMGL6G9aBAlbFq7hKu8F8CSYm3fSI2CW6qfs7/zr/zFOjIWv2kPd1/2OREo/9jrYoB5
 fiSkGiOO+YBX3wR3Gbf42pEBu6tAn8Z9YrlIroP/6+6h3L0Sb0PZf2FhQeLmDGoycSIU
 9fBxvZJ8gXvwIwDyb0hn1Vdl8QDQivQ7pxMtrAJr9ZpY8fTvDc048usvyCiVUqwm9Iul
 A5CQ==
X-Gm-Message-State: AB4q+uHEPMvZXO4LZH9lFrbR4KmUJoqXsNo1jJTFN89y8Of4Zl5rTyyO
 D/OL4sDwgQsYi/Z0TAybu8KTmgUAEcVsA0luiBy9dMpYh4iI8eoS8X0w7yicvdd52qVPb6gtxpF
 ug6mO4FtpictHw8F/3cb2hK8PgkFxl55HNw==
X-Gm-Gg: AZFdTZd7krgDRJe+h+YQ4CyE9zI0A0Xjzg4Lr51nXvniiVEa9AjrqgOH+hnA+6bj3GF
 mLQ2Pg/EQ9x2wfxC+QudH7MJv54CoPb3QeDGt5H6e5zwqxEoxMaetW7r0mHnIO85k7XnESyd9bW
 PUOxW31TkU2IGXOpsAnXjYAlnFztsR0ueF1B0YdtioL6zlnJ1Mqa+1YDqrTj8di0wuOaVgTyOQX
 GDb43RlWmh+ZVbAWjWVHTto9aN4U5k/wRmq9eI3smEHG4ZOeWjbjWjFdVc3oQ9S6H5iAVzrqlEY
 jvNZr+Mv9quHHR9qenRlLNeOgwwp2w/w2Qq2aXcl6WlZRSdVX5e5VJAvaMFY1PAwWKp2ylGxsaX
 Mqu9v5jDOoefaMuBmQhW1oix0h++r8dgi7lnRwWyCELPCmbcllvvbmYSd8dgNpDJKQLFXfv6p7n
 RNr+U=
X-Received: by 2002:a05:6512:2c8d:b0:5c5:d202:c2fb with SMTP id
 2adb3069b0e04-5c5d202c630mr3078404e87.19.1798514902304; Mon, 28 Dec 2026
 19:28:22 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 28 Dec 2026 22:28:21 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?44Kv44Or44Or44KT?= <kururun.sky@gmail.com>
X-Google-Nh-Sender: AW_J_UqfkZPL7HiID_FntW9xX7f8tpVBcbmMH9j1xmeZAypzRb6v1WRNUlJD5-fHKyL8vWGDIHV-SwP6SZC_OESdbbWuzsg-enpnr8evxDTNPO7UHDisi4s6CrLXpKhHngWpFN7K1nrAawDeDDU8EK-ajhALv1nr8Rk9ukMxxeiJDZnpcCYA7t7xA_CrkVV49C3mo8RIFXrjpf-V42FDerNgo5jzTy6nuE-IFUJP6mfrc4uG-QSVmW9x5OdBhqWiOnWaWGG_
Date: Mon, 28 Dec 2026 22:28:21 -0500
X-Gm-Features: Aa3M54rLGHy9dSIj9eM1WeSs5LHQ7YWVPLHYxwYim5cm5r7oskTmYGvRip39gzM
Message-ID: <nh-232c26da-0c8a-4ed4-81f3-7ed8eb356262@google.com>
Subject: xHCI hub enumeration failure: stale root-port speed after reset
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::12e;
 envelope-from=kururun.sky@gmail.com; helo=mail-lf1-x12e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 07:49:39 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gR1JVQiBkZXZlbG9wZXJzLAoKSSBlbmNvdW50ZXJlZCBhIFVTQiBodWIgZW51bWVyYXRp
b24gcHJvYmxlbSBvbiBhIERlbGwgT3B0aVBsZXggMzA1MApNaWNybyBydW5uaW5nIGEgbmF0aXZl
IGkzODYtY29yZWJvb3QgR1JVQiBwYXlsb2FkIGJ1aWx0IGZyb20gTGlicmVib290CjI2LjEwcmV2
MTYgKEdSVUIgYmFzZSBjb21taXQgZjEwYWQwOGZhMmEwMmRjZTk1Nzc0YzFiNWNhZWUzODI1NGIz
MDUzMQp3aXRoIGRvd25zdHJlYW0geEhDSSBwYXRjaGVzKS4KCkRpcmVjdCBVU0Iga2V5Ym9hcmRz
IHdvcmtlZCwgYnV0IGtleWJvYXJkcyBjb25uZWN0ZWQgdGhyb3VnaCBVU0IgaHVicwpjb3VsZCBz
dG9wIHJlc3BvbmRpbmcgb3IgY2F1c2UgR1JVQiB0byBoYW5nLiBTZWFCSU9TIGFuZCBMaW51eCBj
b3VsZAp1c2UgdGhlIHNhbWUgaGFyZHdhcmUuCgpEZWJ1ZyBvdXRwdXQgc2hvd2VkIHhIQ0kgQWRk
cmVzcyBEZXZpY2UgZmFpbGluZyB3aXRoIGNvbXBsZXRpb24gY29kZSA0CihVU0IgVHJhbnNhY3Rp
b24gRXJyb3IpLiBBIGZ1bGwtc3BlZWQgY2hpbGQgYmVoaW5kIHRoZSBodWIgYWxzbyBoYWQKemVy
byB0cmFuc2FjdGlvbi10cmFuc2xhdG9yIGluZm9ybWF0aW9uIGluIGl0cyBzbG90IGNvbnRleHQu
CgpEdXJpbmcgQUktYXNzaXN0ZWQgZGVidWdnaW5nLCB3ZSBmb3VuZCB0aGF0IGF0dGFjaF9yb290
X3BvcnQoKSB1c2VkCnRoZSBzcGVlZCBzYW1wbGVkIGJlZm9yZSByb290LXBvcnQgcmVzZXQuIFVT
QiAyLjAgaGlnaC1zcGVlZApuZWdvdGlhdGlvbiBjYW4gY2hhbmdlIHRoYXQgdmFsdWUgZHVyaW5n
IHJlc2V0LiBSZXJlYWRpbmcgdGhlCm5lZ290aWF0ZWQgc3BlZWQgYWZ0ZXIgcmVzZXQgYW5kIGJl
Zm9yZSBhZGRyZXNzaW5nIHRoZSBkZXZpY2UgcmVzb2x2ZWQKdGhlIG9ic2VydmVkIGZhaWx1cmUg
b24gdGhlIHBoeXNpY2FsIDMwNTAuCgpOaW5lIHJvb3Qtc3BlZWQgcmVncmVzc2lvbiB0ZXN0cyBh
bmQgUUVNVSBVU0IgaW5wdXQvYm9vdCB0ZXN0cyBwYXNzZWQuClRoZSBoYXJkd2FyZS10ZXN0ZWQg
YnVpbGQgYWxzbyBjb250YWlucyBlYXJsaWVyIFVTQiByZWNvdmVyeSBhbmQKY2hpbGQtYWRkcmVz
cyBmaXhlcywgc28gdGhlIG1pbmltYWwgc3BlZWQgcGF0Y2ggaGFzIG5vdCBiZWVuIHRlc3RlZApp
bmRlcGVuZGVudGx5IG9uIHBoeXNpY2FsIGhhcmR3YXJlLgoKVGhpcyBpcyBhIHJlcG9ydCBhZ2Fp
bnN0IHRoZSBkb3duc3RyZWFtIHhIQ0kgcGF0Y2hzZXQsIG5vdCBhIGNsYWltCnRoYXQgYW4gdW5t
b2RpZmllZCBjdXJyZW50IHVwc3RyZWFtIGJ1aWxkIGhhcyB0aGUgc2FtZSBidWcuIFdlIGNhbgpw
cm92aWRlIHRoZSB1bmlmaWVkIGRpZmYgYW5kIGZ1cnRoZXIgZGlhZ25vc3RpY3MgaWYgdXNlZnVs
LgoKVGhhbmsgeW91IGZvciB5b3VyIHdvcmsgb24gR1JVQi4KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
