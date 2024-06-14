Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7BFEC27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 06:47:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI0iB-00065I-Q5; Fri, 14 Jun 2024 02:46:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0i5-0005rt-PO
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:53 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sI0i3-0006qr-S9
 for grub-devel@gnu.org; Fri, 14 Jun 2024 02:46:53 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2e724bc46c4so19547951fa.2
 for <grub-devel@gnu.org>; Thu, 13 Jun 2024 23:46:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1718347610; x=1718952410; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dkql/hhGHgtckHBkBKuaLPxZCk3Lcz7RsJpnnglpKs4=;
 b=WQyGwf8Ehq5ucyMlJ8HZiQhD45N5bvRmQKe6mDFMBbJEMYMf0MNXqv3mKNUxxDgziS
 LOMmWRoJTP0OyCPYtsfRvDh4rqd+TJUxsevO9BYWiNC3o3ysMc6YLdC6D2Cs2Rl66vvb
 Amh6ocyZAH+v6uxZ1A/fJFFQ6737B7x6pt5urxEqVZiazkZA3WvpQus/Or00L5DhWeiA
 01IsLSZsL0UKpcgxEEy7dXYqX3uAxR/zJmV5LTusrH+WcXRYt0kLB+oms6kvSL2Scwx5
 ztrBJ9nDWTAM4r7l8UzgLGBXVSqVX+LbyTbei6L2hLyGN5bFgir/AMkJdGUT3WBPaARG
 xIhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718347610; x=1718952410;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=dkql/hhGHgtckHBkBKuaLPxZCk3Lcz7RsJpnnglpKs4=;
 b=VRQ2DlOgvVZrjB0hNxW5l50J033NpE4xGOPggrdruFl3P2pyFOt5XuamPxI9loeVJD
 IPhP8Q32pwl9RBrsvnB+E0PkV1IAryS+VFhJFMQOWFJzQ/YNOulVMiLoBHe/ISqdZoCg
 J3gK6RGVLa1iWQdxG9wND7XeQAkauqSfHL1DYH3EIxsN9O1Gq6oVavXLYIJeLaaIAw5T
 2jFWhTpTAEFk1Zd+VheU3kS8HA8RrPt2RkDFO4J3Tem/doHv6h3BkRJq6H5vZ0haLc11
 I/Uj/4SKLa3STVukf5goubil0GtpUmhcLRknjTUyJS8oqLUytuZYyWZoBIc7jVLMIj5f
 +deQ==
X-Gm-Message-State: AOJu0YzXKL96H3gPnJYaApGVk/faZb9VixtII0FPS3Y4TMoyvP8ENfTc
 Ab3gA6SwEXAOWvUqPBpTh4pukXSrcjjxlhaQcWjpzsSDlg6IsgXGtDPoafBW34TJHPbRQ4Ui3SC
 /
X-Google-Smtp-Source: AGHT+IEu1f8XJNyOaPLHGqknHlrbfnxL0D1Uad57GtHqbSNoyDb6d7cg1ZY5LpOUFg1cQov17QvoGQ==
X-Received: by 2002:a2e:9f49:0:b0:2eb:7e45:fac5 with SMTP id
 38308e7fff4ca-2ec0e5c6589mr11349691fa.16.1718347610128; 
 Thu, 13 Jun 2024 23:46:50 -0700 (PDT)
Received: from localhost (111-240-129-196.dynamic-ip.hinet.net.
 [111.240.129.196]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-705ccb6af5csm2387715b3a.162.2024.06.13.23.46.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Jun 2024 23:46:49 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v17 18/20] diskfilter: look up cryptodisk devices first
Date: Fri, 14 Jun 2024 14:45:51 +0800
Message-Id: <20240614064553.21614-19-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240614064553.21614-1-glin@suse.com>
References: <20240614064553.21614-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::233;
 envelope-from=glin@suse.com; helo=mail-lj1-x233.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
