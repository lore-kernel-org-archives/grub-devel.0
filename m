Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1562105F78C
	for <grub-devel@archiver.kernel.org>; Fri, 13 Mar 2026 12:40:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w11nk-0004H9-3c; Fri, 13 Mar 2026 08:39:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1w11ni-0004Gl-8X
 for grub-devel@gnu.org; Fri, 13 Mar 2026 08:39:34 -0400
Received: from mail-ot1-x336.google.com ([2607:f8b0:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1w11ng-00047Z-N3
 for grub-devel@gnu.org; Fri, 13 Mar 2026 08:39:33 -0400
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-7d7851e2cc4so497643a34.3
 for <grub-devel@gnu.org>; Fri, 13 Mar 2026 05:39:32 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1773405571; cv=none;
 d=google.com; s=arc-20240605;
 b=ZYalXAnDawaotPJs4CxN3BBiPcHEtSAhUtJru3BzJ/ox908UHYvLUm4rvbXGPez7L4
 OJ85baWplPp6pGLN0N/ZH2K/bAx+VQKmLe0KBMrnfuQDRa9qffbID6AgUrMYV3IcggBC
 sbpiNBoiauwPLQHsZguaXlwGy9nchd2fNb0gtlGJMKURgRWnt4C62VXio8S/DCMCetYf
 tefGKE3Yp/WlKDlhViWOmdp6cm58MaP9Vzvvi3ts4akk5OPYGAmJsmn/IYml3OHtwKqC
 ZqLlqlPs+Kl8U/ioYDOwdHeLhN22g9Q1lOSf+vwHA9sjmLrBnMQ07qNT9Co2/YS2b2lD
 LKlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=5QTEbKsVvAJcBvQpAma7oPHB0Gy2FvcSLSd9ODo4OWs=;
 fh=Q7JbaRJz4kXhTDuYlrhfpbS7CXPVfXCglCuzGwtz6VM=;
 b=iE2uC7GXSCdySNqOf9ESlf8zvlrHg4j0ls0fnE2Y2DkOkDDMpgoTQLbqOiFEaZpmXh
 UxDt5zP+bI2dL5SzJ4KEwKFz1bXvqY6Vxs8Ev7g+OqfM2fvRFfl0Dbmh+0+di1j7Xvdh
 M598Dd7jsCGibOK3BkFeAPInbHqYlmX0U3PosoF1Ep/ags68B0yTZx54OOkiaKwR4nnV
 XRA60fsJhNWoJZ9dL0glMN9d0Mvhk//dwwrZpEy6nb1LM+DJm1NSNoRqJstP3fFdIST4
 zhJkwwMRtgcsG6xkLWyOH1235ROlyaR8aS9ryU1gkT1sYnadY/zGYqJoIn4jG9gqnHXX
 5KCQ==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1773405571; x=1774010371; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5QTEbKsVvAJcBvQpAma7oPHB0Gy2FvcSLSd9ODo4OWs=;
 b=AenzmUR+CbEtSzoIPI3fhmBtf9/+JQELDxMx7rRJhdkYPqR8xkmk5v0hFPCyCmkIJv
 UiW/ggBZLdUouyAzt87G379nWR01yzeqOncSZKPj1BQTOJcwC1aX2t6nqtA+bRjpjgTp
 IytZao03k04apwBWLpn0JfLCwXRU1l4mVISMI/j5vsoOzwFZ3Tq1rhjQnsC0c0jGE/Ov
 DVbfYwX2q1AI4WpRARiWcKJey23lCa+tSp9BqFrZcfAuZQznsGVuDxWoRVwLuYMpK/iF
 oZJbj0NWCWGRWTj8yJivSRl00CaAqAdBULSjNLR4bFxxpZ6OQsJAAK3rK0Hc2txabZki
 eQ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1773405571; x=1774010371;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=5QTEbKsVvAJcBvQpAma7oPHB0Gy2FvcSLSd9ODo4OWs=;
 b=HZgUKGAQ8w9VCoWKtBRv297DC++XoutPE77qj/cGgdxZgzg3ka3RfLCxZJ8LA0vPR8
 8fw4FfFroQWlloZMTb2qQ7UxcED3fYSjB69HO/G8jh8V+75Ba+lp4wlU18RoFVFkeEmn
 iqmeJaQAru0Be8Wdg/ZlXRgTMQWdNBY/H189sTbAgwL3tebqxgpEbQ8rDciMc5FEBX45
 S3GNcuQINXrRDSUQy0aiW/CNUvugkbfsXE1Gjh+B7/g5emMFAtKF355gY56ZiKAbvay3
 6ySPbuSqkxbQG86R9nADH+1DyDywX4SI2tpQU505HDPEMzXkIWFpWPJkOg+1wfSndM7b
 z/hQ==
X-Gm-Message-State: AOJu0YylVA+ztrOwKHRu3cTY19HGRdxg69yRTILybyvVpN4c6xP/Aqvv
 k/CZ6+6904TnvccjjRuJSGTNXCSFCMeHVc9TgLLviXjkj3mcPsNpfyXtrHILt8S1fP49BvB7xWv
 VCmNtIDQ4mcrxeKLBZb5UatAiX6VxLJQEfX03
X-Gm-Gg: ATEYQzz+LfzPVhBVvn7Dyc454bdh32b7UU1cUe+L7B8fB8/e2zXUdukRtq2Tb7Vy4b3
 ZpFwRPr083z3HlradQfMGRGwxY+WKhvwA0MB/i/3abHxTfa27D45afd2wlslprQoE08KDAXDRwE
 b9e0KncbmKvAiDq/1PEs1a6oydpQtW76fEvS8j02WCy6am1ByH0kd9H+sBhqllm/FvIgj2dblqq
 frh6g6BloNhSxvc7/THIkIMABqvUCzAvU93D4e4BFoCANozwGyUSAGpC+dK2WC5VxLgscjirjPt
 HuXFQkIbUgTANocvhBXJR3RSGiafgW14zuXQwjV+1Zr8PRLZ6AriPU1oScF4xxnZ+h+oDToZu/F
 LgJxxysnjaIfqW/D7dmPdlFFb
X-Received: by 2002:a05:6830:6516:b0:7cf:d05f:3e57 with SMTP id
 46e09a7af769-7d7825d3ac0mr1831955a34.25.1773405571186; Fri, 13 Mar 2026
 05:39:31 -0700 (PDT)
MIME-Version: 1.0
References: <20260312163042.2189685-1-lsandova@redhat.com>
 <20260312163042.2189685-2-lsandova@redhat.com>
 <CA+04=DZOG5B6uPRF=zPmMj3bQZXtWdpc1vjE3jKquJvFrB7ACA@mail.gmail.com>
 <CACF7NTjk-AABw-Qt8D7HVSnR_aUjuybspUAUgbuQwTmUhYAGgQ@mail.gmail.com>
In-Reply-To: <CACF7NTjk-AABw-Qt8D7HVSnR_aUjuybspUAUgbuQwTmUhYAGgQ@mail.gmail.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 13 Mar 2026 08:38:54 -0400
X-Gm-Features: AaiRm50DjhDDdKgcNPCXxhOq_9LwzseJozy12_6s--oHhVxqObgFqEZlNrZBqyk
Message-ID: <CAEg-Je9OjVzNyaVQtuLd4DWZ+mqPytGuJf+mg+uv+VihOwebyQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and
 mailing list
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Andrew Hamilton <adhamilt@gmail.com>, Leo Sandoval <lsandova@redhat.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::336;
 envelope-from=ngompa13@gmail.com; helo=mail-ot1-x336.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMTIsIDIwMjYgYXQgMjowMuKAr1BNIExlbyBTYW5kb3ZhbCB2aWEgR3J1Yi1k
ZXZlbAo8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPgo+Cj4KPiBPbiBUaHUsIE1hciAxMiwg
MjAyNiBhdCAxMToyMeKAr0FNIEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPiB3
cm90ZToKPj4KPj4gV2lsbCB0aGlzIGluZm8gYmUgdXBkYXRlZCBvbiB0aGUKPj4gaHR0cHM6Ly93
d3cuZ251Lm9yZy9zb2Z0d2FyZS9ncnViLwo+PiAgc2l0ZT8KPgo+Cj4gWWVzLCB0aGF0IGlzIHRo
ZSBwbGFuLiBJbiBmYWN0LCBub3QganVzdCB0aGUgYWJvdmUgYnV0IGFsc28gdGhlc2UKPgo+Cj4g
LSBNTCBodHRwczovL3d3dy5nbnUub3JnL3NvZnR3YXJlL2dydWIvZ3J1Yi1tYWlsaW5nbGlzdC5o
dG1sCj4gLSBCdWdzIGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz9ncm91cD1ncnViLwo+
IC0gbG9yZSBodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRldmVsLwo+Cj4gVGhlc2UgbWF5
IHRha2Ugc29tZSB0aW1lIGJ1dCB2b2x1bnRlZXJzIGFyZSB3ZWxjb21lIHRvIHNwZWVkIHVwIHRo
ZSBwcm9jZXNzLgo+Cj4+Cj4+IERvIHlvdSB0aGluayB0aGlzIHBhdGNoIHBvc3Qgd2lsbCBnZXQg
dGhlIGF0dGVudGlvbiBmcm9tIGFsbCB0aGUga2V5IHVzZXJzIG9mIEdydWIgKGxpa2UgZGlzdHJp
YnV0aW9uIG1haW50YWluZXJzLCBCdWlsZHJvb3QsIFlvY3RvLCBldGMuKSB0byBzdGFydCBwbGFu
bmluZyB0byB1cGRhdGUgdGhlaXIgYnVpbGQgdG9vbHMgdG8gcG9pbnQgdG8gYSBuZXcgcGxhY2U/
Cj4KPgo+IEkgZG8gbm90IHRoaW5rIHNvLgo+Cj4gV2hhdCBkbyB5b3UgdGhpbmsgaXMgdGhlIGJl
c3Qgd2F5IHRvIHJlYWNoIHRoZSBvdXRzaWRlIGRpc3Ryby9idWlsZHJvb3QvWVAgY29tbXVuaXR5
Pwo+Cj4gQlRXLCBXZSB3aWxsIHNlbmQgYW4gZW1haWwgc29vbiB3aXRoIG1pZ3JhdGlvbiBkZXRh
aWxzIGFzIG1lbnRpb25lZCBpbiB0aGUgY29tbWl0IGRlc2NyaXB0aW9uLgo+Cj4+Cj4+Cj4+IFdp
bGwgc29tZSBwb2ludGVyIGJlIGxlZnQgaW4gcGxhY2UgZnJvbSB0aGUgY3VycmVudCBHaXQgYW5k
IG1haWxpbmcgbGlzdCB0byB0aGUgbmV3IGxvY2F0aW9uLCBhbmQgYXJjaGl2ZSBvZiB0aGUgY3Vy
cmVudCBsaXN0IGZvciBmdXR1cmUgcmVmZXJlbmNlPwo+Cj4KPiBHb29kIHBvaW50cywgSSdtIG5v
dCBzdXJlIG9mIHRoZSBiZXN0IHBhdGggYnV0IGF0IGxlYXN0IHlvdSBwb2ludGVkIG91dCB3aGF0
IGlzIG5lZWRlZC4gTGV0IG1lIHRhbGsgdG8gdGhlIHRlYW0gYWJvdXQgaXQuCj4KCkl0IHNob3Vs
ZCBiZSBwb3NzaWJsZSB0byBpbXBvcnQgdGhlIGV4aXN0aW5nIGdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CmRhdGEgaW50byB0aGUgZmRvIGxpc3QgaW5zdGFuY2UsIHNvIHRoYXQgdGhlIGhpc3Rvcnkg
aXMgcHJlc2VydmVkLiBJCnJlY29tbWVuZCBkb2luZyB0aGF0LgoKCi0tIArnnJ/lrp/jga/jgYTj
gaTjgoLkuIDjgaTvvIEvIEFsd2F5cywgdGhlcmUncyBvbmx5IG9uZSB0cnV0aCEKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
