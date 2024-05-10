Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CE6A1C25B4F
	for <grub-devel@archiver.kernel.org>; Fri, 10 May 2024 06:36:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s5Jrv-0003rd-Dr; Fri, 10 May 2024 02:36:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s5Jrj-0003C9-Ij
 for grub-devel@gnu.org; Fri, 10 May 2024 02:36:25 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s5Jrh-0000mM-CQ
 for grub-devel@gnu.org; Fri, 10 May 2024 02:36:23 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2db17e8767cso21904651fa.3
 for <grub-devel@gnu.org>; Thu, 09 May 2024 23:36:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1715322976; x=1715927776; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dkql/hhGHgtckHBkBKuaLPxZCk3Lcz7RsJpnnglpKs4=;
 b=PK3tgCxTy4xUSx8BE8yDawaf1vh01tA2I/hQrpe2VpW2S9uNPhn02UlrcgO/n+R6p2
 tK2fqMxTZ6Ox0a/P3ERAzs67gZ98qE4MFk5RQl1ZQKcOMFmkvPLUBG4Rm9MEGyiWVqya
 /tpOgCp9Zc73K/Ca75JueI4st5try6SsO7JMGB3LxUPUtTLCDf3rZ7Mp0/pxJX7KXaBH
 mfRV/1eSzjUbsdrW1mFmdqK4lHq+96t3qdgwXB6G7NrAb9taT9zH66+isxtH72pulh4y
 vQ5TJ5HBTr5YDW+WkmiN36IWQsSJF5C6ByMLk72RfqIqeqnlPIzbbz9KKG5XKuJOv9na
 vzsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715322976; x=1715927776;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=dkql/hhGHgtckHBkBKuaLPxZCk3Lcz7RsJpnnglpKs4=;
 b=S0o2SDvN04FbFP6XYGa4aow10YfF5r0LUn+gzSsqTIqQsQarZxBIA0536gshNT4sQy
 z2J54zHChOUYW3wc42u+7fOWOjP7ZZTbftNMwNRRKy3QlnS/OZ6N+3zPGBo8bdpM5fhZ
 V1TM5H3zjkPufEbFgm7wiFrnP7+kUPU098cYEQ2+EC9pcRiGDCdOKvXCx0E0WuDKGHhp
 2NJD9FZoS/mvsNqP4V9mFLTiUon0BlhbqUDWxoaw66B0F0QPHBRcTsioHF0C2SPBOuuq
 2fxMcqDmHwlTzj8Eb7+5OOVY6yatBerDgjx+x6AvECpmnOiONM8gLfLBGHBJTYO7ZmJQ
 PJTw==
X-Gm-Message-State: AOJu0Yzb4G6mdBpUp+3xD0b0SQY9fEqKqiQfd+XV0ha0HUxCEiPUfrwL
 LS4Jq0YdnruPhvXwCT2yMeszdRRqtoWFs4VfivF0pknOekC4vknQAUDTHt9FmL3XIVs76xD854L
 T
X-Google-Smtp-Source: AGHT+IHo3JOfwZho9CcihMysxT1V5lB0vlfRflap4k0b1D1ag6CHSkjtxPVGOFyvvO/U2EvHyfUI3A==
X-Received: by 2002:a2e:8896:0:b0:2e5:15d0:511c with SMTP id
 38308e7fff4ca-2e52028da88mr9865261fa.40.1715322976161; 
 Thu, 09 May 2024 23:36:16 -0700 (PDT)
Received: from localhost (111-240-155-59.dynamic-ip.hinet.net.
 [111.240.155.59]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-6f4d2a66590sm2389388b3a.1.2024.05.09.23.36.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 May 2024 23:36:15 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v15 18/20] diskfilter: look up cryptodisk devices first
Date: Fri, 10 May 2024 14:35:06 +0800
Message-Id: <20240510063508.22265-19-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240510063508.22265-1-glin@suse.com>
References: <20240510063508.22265-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::233;
 envelope-from=glin@suse.com; helo=mail-lj1-x233.google.com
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
