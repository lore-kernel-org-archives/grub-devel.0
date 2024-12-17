Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 65E18E77187
	for <grub-devel@archiver.kernel.org>; Tue, 17 Dec 2024 13:48:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNXvc-0001KT-E8; Tue, 17 Dec 2024 08:48:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glass.su@suse.com>) id 1tNTeX-0001CM-KD
 for grub-devel@gnu.org; Tue, 17 Dec 2024 04:14:05 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glass.su@suse.com>) id 1tNTeP-00038v-Lh
 for grub-devel@gnu.org; Tue, 17 Dec 2024 04:14:05 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-385ef8b64b3so4466556f8f.0
 for <grub-devel@gnu.org>; Tue, 17 Dec 2024 01:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1734426834; x=1735031634; darn=gnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=VCuSD6iN0r7zRiYPeL+DD9+U5HyCxCy4G8HvEAvarlQ=;
 b=EXFjmcNSOS3HOy2nOLOmfg/D1PPgk68BCPov7H54Wa0UPzxowi1UDkWqe0TgddZpZ6
 heKqWGa03K6x/eW5BdLRazv/sA8HiIO/GqiEPNTcLnvb2niIuDSfOduvIJ2jT3Nkyaq0
 4lsCls5aFmYVy8ymf1TPPrcSVZfLSW3Xzm2n5467LAQgwxCw/muE+jacJ3WuEO/+gfBa
 bIu5OpcRj5RTutLTztYCuA2OlpVYHJB1dzEvAIJih6qM1OGo/SZ7gIuXX0UTIyrDSkcz
 4Y85gmUQozND/Ucz1TIPubiJyYZLjwMsfxz2M/aONfGwlGmDN7GBcHsKzZGDcSERDLoE
 GGAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1734426834; x=1735031634;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=VCuSD6iN0r7zRiYPeL+DD9+U5HyCxCy4G8HvEAvarlQ=;
 b=T8drsp0aMd92Ij+2/G6g94yl/yhTiTnHP+lO0EuVQKpGDiw8dQZbUI0R7Ogkh4tYoP
 2cQC/eHtO/XWitVVu95arHvoyrb6zzu8OUEA6c7v3bEUSQareM/4Uegx+U0Y7OKlOaW8
 zg+RNABkIJ4XDEeRs5G+XkcDpJUWxpMEHobrYSb8yy2Ly5139nUMkAYlt7NG/YT+TjwB
 fzvWUCrhYdSA4LYrDCBnTkvfEFxS7KrQze8zwfPoAtEsnZ/BoWaay11Jc3Wsm/M6cEm6
 ylYNTmtYtVurxb23BWQIj7MgUY3zR3Kzx6nCjQhoMgutSyQDq+lZuTziN7fUtLJDGo+0
 Svgw==
X-Forwarded-Encrypted: i=1;
 AJvYcCW9RimqfgB/ao+WihOQ+CTN0sCunXU18+yvel+TPTvI96EOWCHrgONzEfGnfMHukzzeKwj0iLeIllBA@gnu.org
X-Gm-Message-State: AOJu0Yx7DwAhjsILnCfNLFmHXjywtiukCXMoZoCNVNSUAuR90BvDSiC3
 OagF6HVqTsRGV6hrJwZLuScOeiI3ir1AkBYygXdewrPGXQr4/0yYFsz04/sRJswe1mqsC1aoebH
 vWiY=
X-Gm-Gg: ASbGnct19+/7vkROnJNNZa3qtLFVMtdzCSvcHlviEQc1yeCuQbvwMePIWnAFPR9CfgJ
 D3ul9zo45uvoF9FIoXAcwBjTv4tBXcQPYL6bhm9ePdKJluR5H4icM/2U3hQEfY7bUZrBOOrovf6
 YytSV5OW/aBtDdUZR5UzPcEYcYBWGcYQhXDXXLckV3dOOYhpEfAEZtg3Vr88dQAXgdUQKx/IVRN
 8vb3taSIsioj4ANxDpx1IIao/zknyd32UoQnRkWtRy/zcemXwTROorVxH4=
X-Google-Smtp-Source: AGHT+IEmjueppPxkc1ixQCoP7RZ55j3RkoL/jeN4uTWnzjFdH2Q4QiD5417kzjOJQLP/zMRVSMYfww==
X-Received: by 2002:a5d:584a:0:b0:386:42a6:21f2 with SMTP id
 ffacd0b85a97d-38880af1406mr14843885f8f.10.1734426833837; 
 Tue, 17 Dec 2024 01:13:53 -0800 (PST)
Received: from smtpclient.apple ([47.243.38.206])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-801d5a90f36sm5415053a12.14.2024.12.17.01.13.51
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 17 Dec 2024 01:13:53 -0800 (PST)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.200.121\))
Subject: Re: is it possible to add a new filter to detect unusable partition
 types
In-Reply-To: <826b5136-7ee1-4664-98d6-a3441883f53e@suse.com>
Date: Tue, 17 Dec 2024 17:13:39 +0800
Message-Id: <43D73CB9-32E4-405E-93A9-E985C94F4A9E@suse.com>
References: <826b5136-7ee1-4664-98d6-a3441883f53e@suse.com>
To: Heming Zhao <heming.zhao@suse.com>
X-Mailer: Apple Mail (2.3826.200.121)
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=glass.su@suse.com; helo=mail-wr1-x42e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 17 Dec 2024 08:47:57 -0500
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
From: Glass Su via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Glass Su <glass.su@suse.com>,
 "linux-lvm@lists.linux.dev" <linux-lvm@lists.linux.dev>, mchang@suse.com,
 grub-devel@gnu.org, util-linux@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cj4gT24gRGVjIDE3LCAyMDI0LCBhdCAxNjozNCwgSGVtaW5nIFpoYW8gPGhlbWluZy56aGFvQHN1
c2UuY29tPiB3cm90ZToKPiAKPiBIaSBMVk0yIG1haW50YWluZXJzLAo+IAo+IE9uZSBvZiBTVVNF
J3MgY3VzdG9tZXJzIGVuY291bnRlcmVkIGFuIGlzc3VlIHdpdGggTFZNMi4gVGhlIHVzZXIgY3Jl
YXRlZCBzZXZlcmFsIHBhcnRpdGlvbnMsIG9uZSBvZiB3aGljaCB3YXMgbWFya2VkIGFzICJCSU9T
IGJvb3QiICg0KSBpbnN0ZWFkIG9mICJMSU5VWCBMVk0iICg4RSkuIFN1YnNlcXVlbnRseSwgdGhl
IHVzZXIgcmFuIHB2Y3JlYXRlL3ZnY3JlYXRlL2x2Y3JlYXRlIG9uIHRoaXMgcGFydGl0aW9uLiBE
dXJpbmcgYSBzeXN0ZW0gdXBkYXRlLCBncnViMi1pbnN0YWxsIGluc3RhbGxlZCBHUlVCMiBpbiB0
aGUgIkJJT1MgYm9vdCIgcGFydGl0aW9uLCByZXN1bHRpbmcgaW4gTFZNMiBtZXRhZGF0YSBjb3Jy
dXB0aW9uLgo+IAo+IFRoZSByb290IGNhdXNlIG9mIHRoaXMgaXNzdWUgaXMgdGhhdCBncnViMi1p
bnN0YWxsIHRhcmdldHMgdGhlICJCSU9TIGJvb3QiIHBhcnRpdGlvbiB3aGVuIHRoaXMgbHZtMiBk
ZXZpY2UgaXMgc3BlY2lmaWVkIGZvciBpbnN0YWxsYXRpb24uIElmIHRoZSB1c2VyIGhhZCBpbml0
aWFsbHkgbWFya2VkIHRoZSBwYXJ0aXRpb24gYXMgIkxJTlVYIExWTSIsIGdydWIyLWluc3RhbGwg
d291bGQgbm90IGhhdmUgY2hvc2VuIHRoaXMgcGFydGl0aW9uLgo+IAo+IE9uIHRoZSBvdGhlciBo
YW5kLCBpdCB3b3VsZCBiZSBiZW5lZmljaWFsIGlmIExWTTIgY291bGQgaW1wbGVtZW50IGEgbmV3
IGZpbHRlciBvciBhIGZpbHRlciBmdW5jdGlvbiB0byBkZXRlY3QgYW5kIGV4Y2x1ZGUgdGhlICJC
SU9TIGJvb3QiIHBhcnRpdGlvbiBmcm9tIGJlaW5nIGNvbnNpZGVyZWQgYSB2YWxpZCB0YXJnZXQg
Zm9yIExWTTIgZGV2aWNlIGNyZWF0aW9uLiBUaGlzIGNvdWxkIGludm9sdmUgaXNzdWluZyBhIHdh
cm5pbmcgb3IgZXJyb3IgbWVzc2FnZSB0byBhbGVydCB0aGUgdXNlciBvZiB0aGUgcG90ZW50aWFs
IGNvbmZsaWN0LiBUaGlzIG1heSBhbHNvIGhlbHAgdXNlciB0byBub3RpY2UgdGhlIGlzc3VlIG1v
cmUgZWFzaWx5Lgo+IAo+IEJlc3QgcmVnYXJkcywKPiBIZW1pbmcKCkFsc28gQ2MgdXRpbC1saW51
eEB2Z2VyLmtlcm5lbC5vcmcgYW5kIGdydWItZGV2ZWxAZ251Lm9yZyBhcyBpdOKAmXMgbm90IGFu
IGlzc3VlIHdpdGggbHZtIGJ1dCBhbHNvIG90aGVyIGZzIHByb2dzLgpJdCB3b3VsZCBiZSBncmVh
dCBpZiB3ZSBjYW4gZW5oYW5jZSBsaWJibGtpZCB0byBhdm9pZCBkYXRhIGxvc3MgZXZlbiBjYXVz
ZWQgYnkgdXNlciBtaXN0YWtlcy4KCuKAlCAKU3UKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
