Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 88EE7CCA470
	for <grub-devel@archiver.kernel.org>; Fri,  3 Oct 2025 03:24:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4WNh-00038n-H1; Thu, 02 Oct 2025 23:22:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v4WNU-00034q-7a
 for grub-devel@gnu.org; Thu, 02 Oct 2025 23:22:41 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v4WNE-0008Ik-EM
 for grub-devel@gnu.org; Thu, 02 Oct 2025 23:22:34 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-3f0308469a4so892366f8f.0
 for <grub-devel@gnu.org>; Thu, 02 Oct 2025 20:22:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759461740; x=1760066540; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=l4N8oN1+CMLBeOKekk4sqLuYbHXnylAom49sIe4vxXk=;
 b=DU5UVUEe6r6qY4ghuPCaEToIv2gUx0szWB2S7nEi39GlSZPiZwItd0f0d749/4TZtK
 1rqWWjtdRfzc1lAVFskdQN9kz+Kildu3wTLL3+9X33uHcTsv3E3wwAV2JMQLm8qkgCMI
 BuE0qiph0LzEOsij0s7ZTi0QG5Fnt8wEK0wdz9wwyujU9/GJavn/TRPP9gpuWtruWVa2
 +r7FwTyYagoOx38a59GGIL1+S7n7eiy3c9d2Cgc6aXPsHceWoOATlK5d/C7IF40tmftO
 kjcW8FgrDFSb259+Yb2IE7En0A9MbprKeH9knrpyZkHTdvbvMo5ebETHFy94WObgEUgt
 yrfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759461740; x=1760066540;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=l4N8oN1+CMLBeOKekk4sqLuYbHXnylAom49sIe4vxXk=;
 b=KCVCCmU7lUe/4JDXrqOsaXHDvRpO22bwfolXWmaZQl1jv3zYI6Yv8N+2brzXm9Mdi0
 vOQB2szqEQw06YJKC/mCM1QcbPXlmnZUv/v23nvVvh5uqmQJODZblst1g8vb99TirbLS
 q3Av/eUtXoLkCnMdPFDe9vIJgz8oEzHbnEedIuBqyBYbawfTow+SgUqFiN7Gwku6Dggf
 HSZoukT7/nQfEZnjgJPcsLHb/VOcLVZnNnTnfzpgqjIhmTNm78Aim2aY6llCtbPF3tET
 /wdOFnAqvJN5SQX+TMQCqFQfh/2uLUhL0zXuVaF8sLd7LboAMEB0Xqm3ZBkoslKXMtVG
 Dyvw==
X-Gm-Message-State: AOJu0YxcPI0POtjsHrpeggyhSYd3Jlh/m91P+ueIAODe6ANMRmRsji2u
 gt3yfLJn+kU9fmzy1xUYQFB05YGMCv9MukuqObWTwPlEdQPkf9mkHtssBp0Xi3xHk25aLHjqimQ
 Hts3d
X-Gm-Gg: ASbGnct4JLmzdXZPQr+Yp/+aWUA+Ybeiajbjyn/SWatIiSRB0zdLmZHGvqhovXb53Sl
 axlsjGBAJr2qeNDJQOMMyuFqfhrcMw8hc7UtjX+TqZ1aRHb8HUxgewdUeg//XrULwBhxLLzNyI4
 drH8ebfmTPXVkYAoq1ytmKNUX5lhwD2QsrUUjGvg4Q4pK83PHR7nwF6oA9dt0SGo5L95E/d6UBv
 1yGunejYnGm3Gm7NvRQx+OgvtsDSGoc1kS7mtBC/mThEvjmi1Owebv2MDb6GdP9qxy8vEGMGOxh
 VUgdS3wjNWw/siZjjuixg4/1Ln4deHxiWDQ+m5CSP2P7bu8aei6n+ob66TNIk1j3QDm28e737XZ
 ozcNxluy/MtgfDaS5EW2U5hLlO+FmVV2CZ9K1oxLJD3mFzoxGncGa1GKG4VsTBReiEDr1fnYIS2
 7j
X-Google-Smtp-Source: AGHT+IFqYLc0n24TxyRMR0b4QCxM8Ga9T0u6nHPgAXZIixHUHXylPlgjlQ41SUbA4BZ8IQ2a34E3iw==
X-Received: by 2002:a05:6000:2210:b0:401:c52f:62de with SMTP id
 ffacd0b85a97d-42567157f79mr806648f8f.12.1759461740067; 
 Thu, 02 Oct 2025 20:22:20 -0700 (PDT)
Received: from localhost (111-240-142-105.dynamic-ip.hinet.net.
 [111.240.142.105]) by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b6099af38a2sm3198585a12.11.2025.10.02.20.22.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 Oct 2025 20:22:19 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 3/7] tss2: Implement grub_tcg2_cap_pcr() for EFI
Date: Fri,  3 Oct 2025 11:22:04 +0800
Message-ID: <20251003032208.16672-4-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251003032208.16672-1-glin@suse.com>
References: <20251003032208.16672-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=glin@suse.com; helo=mail-wr1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 T_SPF_HELO_TEMPERROR=0.01,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBjb21taXQgaW1wbGVtZW50cyBncnViX3RjZzJfY2FwX3BjcigpIGZvciBFRkkgYnkgdXNp
bmcgdGhlIFVFRkkKVENHMiBwcm90b2NvbCwgSGFzaExvZ0V4dGVuZEV2ZW50LCB0byBleHRlbmQg
dGhlIHNwZWNpZmllZCBQQ1Igd2l0aCBhbgpFVl9TRVBBUkFUT1IgZXZlbnQgYW5kIGVuc3VyZSB0
aGUgZXZlbnQgd2lsbCBiZSByZWNvcmRlZCBwcm9wZXJseSBpbiB0aGUKVFBNIGV2ZW50IGxvZy4K
ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL2VmaS90Y2cy
LmMgfCA0MCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUg
Y2hhbmdlZCwgNDAgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvZWZp
L3RjZzIuYyBiL2dydWItY29yZS9saWIvZWZpL3RjZzIuYwppbmRleCA4NDFiZjUwYmIuLjIxNWQy
ZDdiNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xpYi9lZmkvdGNnMi5jCisrKyBiL2dydWItY29y
ZS9saWIvZWZpL3RjZzIuYwpAQCAtMjIsNiArMjIsNyBAQAogI2luY2x1ZGUgPGdydWIvZWZpL3Rw
bS5oPgogI2luY2x1ZGUgPGdydWIvbW0uaD4KIAorI2luY2x1ZGUgPHRzczJfdHlwZXMuaD4KICNp
bmNsdWRlIDx0Y2cyLmg+CiAKIHN0YXRpYyBncnViX2Vycl90CkBAIC0xNDEsMyArMTQyLDQyIEBA
IGdydWJfdGNnMl9zdWJtaXRfY29tbWFuZCAoZ3J1Yl9zaXplX3QgaW5wdXRfc2l6ZSwKIAogICBy
ZXR1cm4gR1JVQl9FUlJfTk9ORTsKIH0KKworZ3J1Yl9lcnJfdAorZ3J1Yl90Y2cyX2NhcF9wY3Ig
KGdydWJfdWludDhfdCBwY3IpCit7CisgIGdydWJfZXJyX3QgZXJyOworICBncnViX2VmaV9zdGF0
dXNfdCBzdGF0dXM7CisgIGdydWJfZWZpX3RwbTJfcHJvdG9jb2xfdCAqcHJvdG9jb2w7CisgIEVG
SV9UQ0cyX0VWRU5UICpldmVudDsKKyAgZ3J1Yl91aW50OF90IHNlcGFyYXRvcls0XSA9IHswfTsK
KworICBpZiAocGNyID49IFRQTV9NQVhfUENSUykKKyAgICByZXR1cm4gR1JVQl9FUlJfQkFEX0FS
R1VNRU5UOworCisgIGVyciA9IHRjZzJfZ2V0X3Byb3RvY29sICgmcHJvdG9jb2wpOworICBpZiAo
ZXJyICE9IEdSVUJfRVJSX05PTkUpCisgICAgcmV0dXJuIGVycjsKKworICBldmVudCA9IGdydWJf
emFsbG9jIChzaXplb2YgKEVGSV9UQ0cyX0VWRU5UKSArIHNpemVvZiAoc2VwYXJhdG9yKSk7Cisg
IGlmIChldmVudCA9PSBOVUxMKQorICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRf
T0ZfTUVNT1JZLAorCQkgICAgICAgTl8oImNhbm5vdCBhbGxvY2F0ZSBUUE0gZXZlbnQgYnVmZmVy
IikpOworCisgIGV2ZW50LT5IZWFkZXIuSGVhZGVyU2l6ZSA9IHNpemVvZiAoRUZJX1RDRzJfRVZF
TlRfSEVBREVSKTsKKyAgZXZlbnQtPkhlYWRlci5IZWFkZXJWZXJzaW9uID0gMTsKKyAgZXZlbnQt
PkhlYWRlci5QQ1JJbmRleCA9IHBjcjsKKyAgZXZlbnQtPkhlYWRlci5FdmVudFR5cGUgPSBHUlVC
X0VWX1NFUEFSQVRPUjsKKyAgZXZlbnQtPlNpemUgPSBzaXplb2YgKCpldmVudCkgLSBzaXplb2Yg
KGV2ZW50LT5FdmVudCkgKyBzaXplb2YgKHNlcGFyYXRvcik7CisgIGdydWJfbWVtY3B5IChldmVu
dC0+RXZlbnQsIHNlcGFyYXRvciwgc2l6ZW9mIChzZXBhcmF0b3IpKTsKKworICBzdGF0dXMgPSBw
cm90b2NvbC0+aGFzaF9sb2dfZXh0ZW5kX2V2ZW50IChwcm90b2NvbCwgMCwKKwkJCQkJICAgIChn
cnViX2FkZHJfdCkgc2VwYXJhdG9yLAorCQkJCQkgICAgc2l6ZW9mIChzZXBhcmF0b3IpLCBldmVu
dCk7CisgIGdydWJfZnJlZSAoZXZlbnQpOworCisgIGlmIChzdGF0dXMgIT0gR1JVQl9FRklfU1VD
Q0VTUykKKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwgTl8oImNh
bm5vdCBjYXAgUENSICV1IiksIHBjcik7CisKKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cit9Ci0t
IAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
