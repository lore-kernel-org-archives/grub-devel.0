Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E450FC25B4F
	for <grub-devel@archiver.kernel.org>; Fri,  3 May 2024 06:51:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2mk8-0008HI-Ev; Fri, 03 May 2024 02:50:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjz-0008AX-Oa
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:57 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjv-00045K-VR
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:54 -0400
Received: by mail-lj1-x22c.google.com with SMTP id
 38308e7fff4ca-2dd6a7ae2dcso142888381fa.1
 for <grub-devel@gnu.org>; Thu, 02 May 2024 23:49:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714718990; x=1715323790; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dkql/hhGHgtckHBkBKuaLPxZCk3Lcz7RsJpnnglpKs4=;
 b=ZD9DKZhZBIcubK0ckMo+dXrtauWNg5NmgUuZJr6T1LKwoUKBesDiG1X7zahaXw5nAj
 P76MHZr+0rniPBVFAwD1yCRR32698qb59gjsZ1zt/Xbw04lELHBa3XmvZtXbNxnviQSw
 mEw5EoeZ8ZE199bujQHEnLaFb/wTsJ7hTo2PO8C9bUfEJq13/nnyIuUauO5prtup47S7
 PE6z/9dMBqRs3RxUlu7UH7t0KDa8UbYd0y2YI+dJw+hUr3vcIgR2dEyYanQ7GXSCEkj7
 t/LBhCNAMScX2ERHo3xiZN5+qnPwEUGLI1Q7wiSZa1kFedlCFirOkhRRmVmA3ItY3asB
 iL0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714718990; x=1715323790;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=dkql/hhGHgtckHBkBKuaLPxZCk3Lcz7RsJpnnglpKs4=;
 b=RQq/E58B8PvyiqoifXRd/NO6AQYF8D95p3YtTi/+Jo9591acuncL3+lxBqPh130coF
 6jkbPjAP9D8+2/nEKN57r1aVULAsM6qPAGjrvAL9CxafEP4oUjYEXhgwRXgLu/QAa/JP
 sjMeegac4UNDTxwkKL2N/ATgYQ1Lrk1W2KlzBMR0jdwMD7oQMZ3t055XfakAn9E4Q6Fm
 rzivD67jRbDnig6N7V3gw36mE02gwOZAlHwTCzR49VMWFhahq3Skh/9VWP+eoPl48NqS
 qB2nFCx+4PglYChgpDsls4mKH2pnVj183HJQswqZBuE3wo+xi3qXUC87LGrz3tJjIS76
 n7+Q==
X-Gm-Message-State: AOJu0Yz/enDGRB9jz14tnZLSy6LqHjwB18DkjLMRHGnVBbU4p2oJ53ey
 VCfQk1RRAT03l75RFL8M3tv7ZIsKB5WCIZOjx6jlOmqUW5aPvkPA7nNRlDZ7JxtY8YeE++M6o4W
 x
X-Google-Smtp-Source: AGHT+IHEyQAKMxSOnJzthZpgu6W9jDB4K1HPamQOR7CU5qoEsI/xo38IQXZSFjeq1MHpv7jsUHpkRQ==
X-Received: by 2002:a2e:b5dc:0:b0:2e2:1679:cf84 with SMTP id
 g28-20020a2eb5dc000000b002e21679cf84mr1228328ljn.27.1714718990314; 
 Thu, 02 May 2024 23:49:50 -0700 (PDT)
Received: from localhost (111-240-150-218.dynamic-ip.hinet.net.
 [111.240.150.218]) by smtp.gmail.com with ESMTPSA id
 n23-20020a056a000d5700b006f43eccf19esm2128632pfv.35.2024.05.02.23.49.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 May 2024 23:49:49 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v14 18/20] diskfilter: look up cryptodisk devices first
Date: Fri,  3 May 2024 14:48:54 +0800
Message-Id: <20240503064856.840-19-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240503064856.840-1-glin@suse.com>
References: <20240503064856.840-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22c;
 envelope-from=glin@suse.com; helo=mail-lj1-x22c.google.com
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiB1c2luZyBkaXNrIGF1dG8tdW5sb2NraW5nIHdpdGggVFBNIDIuMCwgdGhlIHR5cGljYWwg
Z3J1Yi5jZmcgbWF5Cmxvb2sgbGlrZSB0aGlzOgoKICB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAt
LXRwbTJrZXk9KGhkMCxncHQxKS9ib290L2dydWIyL3NlYWxlZC50cG0KICBjcnlwdG9tb3VudCAt
dSA8UEFSVC1VVUlEPiAtUCB0cG0yCiAgc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IDxGUy1V
VUlEPgoKU2luY2UgdGhlIGRpc2sgc2VhcmNoIG9yZGVyIGlzIGJhc2VkIG9uIHRoZSBvcmRlciBv
ZiBtb2R1bGUgbG9hZGluZywgdGhlCmF0dGFja2VyIGNvdWxkIGluc2VydCBhIG1hbGljaW91cyBk
aXNrIHdpdGggdGhlIHNhbWUgRlMtVVVJRCByb290IHRvCnRyaWNrIGdydWIyIHRvIGJvb3QgaW50
byB0aGUgbWFsaWNpb3VzIHJvb3QgYW5kIGZ1cnRoZXIgZHVtcCBtZW1vcnkgdG8Kc3RlYWwgdGhl
IHVuc2VhbGVkIGtleS4KCkRvIGRlZmVuZCBhZ2FpbnN0IHN1Y2ggYW4gYXR0YWNrLCB3ZSBjYW4g
c3BlY2lmeSB0aGUgaGludCBwcm92aWRlZCBieQonZ3J1Yi1wcm9iZScgdG8gc2VhcmNoIHRoZSBl
bmNyeXB0ZWQgcGFydGl0aW9uIGZpcnN0OgoKc2VhcmNoIC0tZnMtdXVpZCAtLXNldD1yb290IC0t
aGludD0nY3J5cHRvdXVpZC88UEFSVC1VVUlEPicgPEZTLVVVSUQ+CgpIb3dldmVyLCBmb3IgTFZN
IG9uIGFuIGVuY3J5cHRlZCBwYXJ0aXRpb24sIHRoZSBzZWFyY2ggaGludCBwcm92aWRlZCBieQon
Z3J1Yi1wcm9iZScgaXM6CgogIC0taGludD0nbHZtaWQvPFZHLVVVSUQ+LzxMVi1VVUlEPicKCkl0
IGRvZXNuJ3QgZ3VhcmFudGVlIHRvIGxvb2sgdXAgdGhlIGxvZ2ljYWwgdm9sdW1lIGZyb20gdGhl
IGVuY3J5cHRlZApwYXJ0aXRpb24sIHNvIHRoZSBhdHRhY2tlciBtYXkgaGF2ZSB0aGUgY2hhbmNl
IHRvIGZvb2wgZ3J1YjIgdG8gYm9vdAppbnRvIHRoZSBtYWxpY2lvdXMgZGlzay4KClRvIG1pbmlt
aXplIHRoZSBhdHRhY2sgc3VyZmFjZSwgdGhpcyBjb21taXQgdHdlYWtzIHRoZSBkaXNrIGRldmlj
ZSBzZWFyY2gKaW4gZGlza2ZpbHRlciB0byBsb29rIHVwIGNyeXB0b2Rpc2sgZGV2aWNlcyBmaXJz
dCBhbmQgdGhlbiBvdGhlcnMsIHNvCnRoYXQgdGhlIGF1dG8tdW5sb2NrZWQgZGlzayB3aWxsIGJl
IGZvdW5kIGZpcnN0LCBub3QgdGhlIGF0dGFja2VyJ3MgZGlzay4KCkNjOiBGYWJpYW4gVm9ndCA8
ZnZvZ3RAc3VzZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpS
ZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0KIGdy
dWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyB8IDM1ICsrKysrKysrKysrKysrKysrKysrKysrKysr
LS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjYgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9kaXNrZmlsdGVyLmMgYi9ncnViLWNvcmUv
ZGlzay9kaXNrZmlsdGVyLmMKaW5kZXggMjFlMjM5NTExLi5kZjE5OTIzMDUgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYworKysgYi9ncnViLWNvcmUvZGlzay9kaXNrZmls
dGVyLmMKQEAgLTIyNiwxNSArMjI2LDMyIEBAIHNjYW5fZGV2aWNlcyAoY29uc3QgY2hhciAqYXJu
YW1lKQogICBpbnQgbmVlZF9yZXNjYW47CiAKICAgZm9yIChwdWxsID0gMDsgcHVsbCA8IEdSVUJf
RElTS19QVUxMX01BWDsgcHVsbCsrKQotICAgIGZvciAocCA9IGdydWJfZGlza19kZXZfbGlzdDsg
cDsgcCA9IHAtPm5leHQpCi0gICAgICBpZiAocC0+aWQgIT0gR1JVQl9ESVNLX0RFVklDRV9ESVNL
RklMVEVSX0lECi0JICAmJiBwLT5kaXNrX2l0ZXJhdGUpCi0JewotCSAgaWYgKChwLT5kaXNrX2l0
ZXJhdGUpIChzY2FuX2Rpc2tfaG9vaywgTlVMTCwgcHVsbCkpCi0JICAgIHJldHVybjsKLQkgIGlm
IChhcm5hbWUgJiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQotCSAgICBy
ZXR1cm47Ci0JfQorICAgIHsKKyAgICAgIC8qIGxvb2sgdXAgdGhlIGNyeXRvZGlzayBkZXZpY2Vz
IGZpcnN0ICovCisgICAgICBmb3IgKHAgPSBncnViX2Rpc2tfZGV2X2xpc3Q7IHA7IHAgPSBwLT5u
ZXh0KQorCWlmIChwLT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBUT0RJU0tfSUQKKwkgICAg
JiYgcC0+ZGlza19pdGVyYXRlKQorCSAgeworCSAgICBpZiAoKHAtPmRpc2tfaXRlcmF0ZSkgKHNj
YW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKKwkgICAgICByZXR1cm47CisJICAgIGlmIChhcm5h
bWUgJiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSksIDEpKQorCSAgICAgIHJldHVy
bjsKKwkgICAgYnJlYWs7CisJICB9CisKKyAgICAgIC8qIGNoZWNrIHRoZSBkZXZpY2VzIG90aGVy
IHRoYW4gY3J5dG9kaXNrICovCisgICAgICBmb3IgKHAgPSBncnViX2Rpc2tfZGV2X2xpc3Q7IHA7
IHAgPSBwLT5uZXh0KQorCWlmIChwLT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX0NSWVBUT0RJU0tf
SUQpCisJICBjb250aW51ZTsKKwllbHNlIGlmIChwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX0RJ
U0tGSUxURVJfSUQKKwkgICAgJiYgcC0+ZGlza19pdGVyYXRlKQorCSAgeworCSAgICBpZiAoKHAt
PmRpc2tfaXRlcmF0ZSkgKHNjYW5fZGlza19ob29rLCBOVUxMLCBwdWxsKSkKKwkgICAgICByZXR1
cm47CisJICAgIGlmIChhcm5hbWUgJiYgaXNfbHZfcmVhZGFibGUgKGZpbmRfbHYgKGFybmFtZSks
IDEpKQorCSAgICAgIHJldHVybjsKKwkgIH0KKyAgICB9CiAKICAgc2Nhbl9kZXB0aCA9IDA7CiAg
IG5lZWRfcmVzY2FuID0gMTsKLS0gCjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
