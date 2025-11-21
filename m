Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9A01ECFA46C
	for <grub-devel@archiver.kernel.org>; Fri, 21 Nov 2025 05:30:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMJiu-0000PI-Er; Fri, 21 Nov 2025 00:30:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vMJir-0000MD-2z
 for grub-devel@gnu.org; Fri, 21 Nov 2025 00:30:17 -0500
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vMJip-0006IR-D0
 for grub-devel@gnu.org; Fri, 21 Nov 2025 00:30:16 -0500
Received: by mail-qv1-xf2e.google.com with SMTP id
 6a1803df08f44-8823dfa84c5so17860236d6.3
 for <grub-devel@gnu.org>; Thu, 20 Nov 2025 21:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763703008;
 x=1764307808; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=wc00PVXzvOHLpJzEVM0Bp/Io44sE+K55iuZYVeIXsVg=;
 b=cvGE4xQHXunhgPUmG6xrPrOiIKDiFsKE6Ca7KFeBWi9Dz7jbpz3/S7vBihEe/7G0S5
 MHGSKPkN9kMWlb9bkDXgkgtLQsun/sLvbmsZPmFbhQcGNa61XFm/nPU22pisgtFg8cD5
 9nsRKiqzY1qGI9db+FS3KHHjb+6mwpSU36TX6GHBP/nAkvlYruQ4ovxlsHYRNtNHbZq0
 xaZ+BMttEWnaGc1AnpCd/yXSr2g1E9Wm9v5TYyUXOQseedwB1LwXY/t1qgzk3PR162+A
 1zU5jkib9U0XHkSTjjc3RL5hR73k6AkR6jgv2P/MviaYOaI+jO6kWqfCmjyYq2EaxUYJ
 pb2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763703008; x=1764307808;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=wc00PVXzvOHLpJzEVM0Bp/Io44sE+K55iuZYVeIXsVg=;
 b=swcn2Cj/jBUI+Dx9v//MkzH1t2IFgO/IgtszhE8WsMBHEsMoQ7cAKR+RNnHM8J1AI1
 eVWYrt88zfF+j9kjwhHI0e+UepBYfB8AH1t53Sbl/By/uknbPhUzvDOTZa1N3vDr65xj
 SJBnAwHF7LOwbqkMzjkr7J/saYQQuqiFKriRHAyyKvgRQKvfqt+QtpyuiO4D7gWKvLhd
 fJZMg8syzuB6w/41QWtEdncENm6NN2xu59WXpdgXolrBxeDpqiMRgsI9W4VAyc097jYT
 /TVg5OrRDPVhQ1cOSgfdr8SNFMuorebQCqUA3MLHZj+ombKmjsS0w8C16KVA0KQi/g6O
 oQRw==
X-Gm-Message-State: AOJu0YytAxm2VRBhMvGdXxCN85v0Y2STBsSskZR+Bi1bTH+7QMZqg8ze
 1UTHrBZuaENVqW1jgY6RcjMhXhiexi4eOxYu+iyGLo0mDhpIUBwZoZiuyHqip3pb1QE95nmkbph
 ZPRk=
X-Gm-Gg: ASbGnctqbitu/7O4GSX4knI8EdN2rN0Sll7bfN/f6AWZtl9+EpIMorpZE6UtgI8UgSg
 l4YgHs/nI/EAxvdRfUOoCrCgAvqP8G+lceU9zwhD+J/kAdlKqSxw9uxklauWvVVPJLFcPpAD/Kw
 orOrPXWbh02cKMKW5emaHuyA5FxQnPsd+6YY2TwTo1M8HaVa/Fy7tGYbVleuQgEDIdpwY3yvuim
 x8qVmH6mSoVa+exQCgwpt+Wf84w0OlgiqDIjaOtJhnhH9ruQO958qg2XacNK/R/gFWabvQXgcEz
 X3bQi224ZNFYrMT+Vh+hz5D7oHtjqPElhFgMTs4Ql34LLTofZxeQ8XSUx/XFarS32ZQiX8MIbYw
 7gvax0HxKgjqPg8brbp5pWJtQji4360Gk7e0sMHinqPcS1MPoBputl5UH63MnCz7iQUOqvIyrpw
 e7jZ4998IDhhNA1tjZRNkKJQwoUM/S6AlOeV0=
X-Google-Smtp-Source: AGHT+IFNVa9o8pdwAk1jjO/OKus9B/GAGkXZaLeoeK5bAoDnc8ucnu/xEKgzNwop4t69O5kpdOYJ7Q==
X-Received: by 2002:a05:620a:45ab:b0:8a4:b9eb:e61e with SMTP id
 af79cd13be357-8b33d2682e8mr93710285a.53.1763703008311; 
 Thu, 20 Nov 2025 21:30:08 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b329431429sm301834785a.14.2025.11.20.21.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Nov 2025 21:30:07 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests: Fix nonnative tests labeled as native
Date: Thu, 20 Nov 2025 23:29:41 -0600
Message-Id: <20251121052941.1276855-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2e;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHRlc3RzIGFzbjFfdGVzdCBhbmQgdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3Qgc2hvdWxkIGJl
IGxhYmVsbGVkIGFzCm5vbm5hdGl2ZSB0ZXN0cyBiZWNhdXNlIHRoZXkgcnVuIHRlc3RzIG9uIHRo
ZSB0YXJnZXQuIEEgY2x1ZSB0aGF0CmluZGljYXRlcyBhIG5vbm5hdGl2ZSB0ZXN0IGlzIHRoZSB1
c2FnZSBvZiB0aGUgZ3J1Yi1zaGVsbCBzY3JpcHQuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNo
YnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIE1ha2VmaWxlLnV0aWwuZGVm
IHwgNCArKy0tCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL01ha2VmaWxlLnV0aWwuZGVmIGIvTWFrZWZpbGUudXRpbC5kZWYKaW5k
ZXggZTU5ZjA4ZjU3OTE3Li4wNDE0NmZmMDM3ZGIgMTAwNjQ0Ci0tLSBhL01ha2VmaWxlLnV0aWwu
ZGVmCisrKyBiL01ha2VmaWxlLnV0aWwuZGVmCkBAIC0xMzAwLDEzICsxMzAwLDEzIEBAIHNjcmlw
dCA9IHsKIH07CiAKIHNjcmlwdCA9IHsKLSAgdGVzdGNhc2UgPSBuYXRpdmU7CisgIHRlc3RjYXNl
ID0gbm9ubmF0aXZlOwogICBuYW1lID0gYXNuMV90ZXN0OwogICBjb21tb24gPSB0ZXN0cy9hc24x
X3Rlc3QuaW47CiB9OwogCiBzY3JpcHQgPSB7Ci0gIHRlc3RjYXNlID0gbmF0aXZlOworICB0ZXN0
Y2FzZSA9IG5vbm5hdGl2ZTsKICAgbmFtZSA9IHRwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0OwogICBj
b21tb24gPSB0ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbjsKIH07Ci0tIAoyLjM0LjEK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
