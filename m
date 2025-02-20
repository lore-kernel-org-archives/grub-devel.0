Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71D9FC021B1
	for <grub-devel@archiver.kernel.org>; Thu, 20 Feb 2025 11:27:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tl4i9-0002Jq-Lk; Thu, 20 Feb 2025 06:27:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1tl4i7-0002JJ-0o
 for grub-devel@gnu.org; Thu, 20 Feb 2025 06:27:19 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1tl4i5-00084i-1G
 for grub-devel@gnu.org; Thu, 20 Feb 2025 06:27:18 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-38f6287649eso586394f8f.3
 for <grub-devel@gnu.org>; Thu, 20 Feb 2025 03:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1740050834; x=1740655634; darn=gnu.org;
 h=content-transfer-encoding:autocrypt:subject:from:to
 :content-language:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to;
 bh=yQ3L9DDWLFoBz3BrF0GCkNStOvwKisM3PDmvBlquDd8=;
 b=DmLV5AyGdOghQ1eQuSNhUVuvPUP4wboTWMjYdpcrXkNr1wfgl9wsGAlCKtJQyqll3Y
 QnuUlkGvddHv0JauDKH9xfzeQ6OGPY6XhyVGuXB84BaH1+uldQBLte9XjdRru1x+TJtn
 eRjvix1WJmvwwpM3tV7hjPSCRjtZzMtVKjUSs5poeINZ5iJZ7rB+7MeDyrHmBHsnIsl2
 gVhndiY6tJQw9voi7AKXnEi3nNm+QvfUdF+zGPXDpdsjc4C3cJO9kVM4xKM5stJhzvI3
 np3kw2qtaNnof/5LhxR/Eo2C5JDGDKowCvGTBZcFMlPTpSVOpfST/SdLqn/SzFANWx6n
 46MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740050834; x=1740655634;
 h=content-transfer-encoding:autocrypt:subject:from:to
 :content-language:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=yQ3L9DDWLFoBz3BrF0GCkNStOvwKisM3PDmvBlquDd8=;
 b=up+kxlePnxsgfLrOLoB7QZnZlZ+ORhNW2UxC4F2ck2sropFwNZGiLkYbpwr5SohZYV
 S0FFUWIH0VgIINfo8DHBF3N3h7a0PMkLS8lqdBYrya3IzbMoQPgs8MDbG7B102fRQoae
 G6PSVgbS2FwYx+7BrAg4GEymKsPQZEUsbJNkKs8AM6HewOR/xFLfAghWGlNuxWZOL8H0
 YI3P1rr8yuhVXFVXZ7+pAkq+nz9WPU1a4lsydRdcNhAe+p1Za8MgGvO/cYvGmKoQVuOK
 OrHFnh94Dq8qXQscfoWNAy7T+luiOR27XSdgi98U6TqtsuFOxDHjf/0X1cGPSyQpd2Qi
 HNGw==
X-Gm-Message-State: AOJu0Ywxk+inPrfbZEzI2NAuPSeydKF8DNl3NuMoDH+1UKQH4W941rqh
 IqMHtq1UStbDXED0+eHp9Uuir0RTe5WUP8wnKTOSzKt/bxH590u2CrRNESbfKFs=
X-Gm-Gg: ASbGncs8zx78ZV24yxEpc4UjE6h2mx8i/XkB2oSeWMJk4Xmn7XKuC+ArVDeSPDDmknR
 y1MTtzicG9opUHjUwK1WtRGE9oSnaT4XVmHJGmAwwY8GZKtdijwDjMSc+FVoi9F0BN2xKuZBkph
 t0UqdFAgbbClINvgcTJWn0K5udU1rjua2goeP6J0SDHC+ag8pJSpRnrpSupPnGEmKRN2sjxXnK7
 /XFf4adLhMOTf8lnK1MJAEbHFmZ3d4zquRqWaFCVcEteEZdBligU2ioDDuE0SCEpyyEIFkDGzuC
 rBh47z/aRrymT/+NUix3RBy4I0R+BR76fd3cm1UuwIYhJL7YHRHsZD7bEBeQiMXU
X-Google-Smtp-Source: AGHT+IEvrc5K5N2SSeBw3HPzBrBhcsIKX+vufeJ85Yre46lwS22OEdtKwnwldJnntD6yVWNZxUgxig==
X-Received: by 2002:a05:6000:1ac5:b0:38d:e3db:9058 with SMTP id
 ffacd0b85a97d-38f33f381a7mr16498678f8f.12.1740050834043; 
 Thu, 20 Feb 2025 03:27:14 -0800 (PST)
Received: from [10.89.63.70] (p4ff1f227.dip0.t-ipconnect.de. [79.241.242.39])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-38f259d5d8bsm20374100f8f.70.2025.02.20.03.27.13
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 20 Feb 2025 03:27:13 -0800 (PST)
Message-ID: <24fb88cb-b5b5-43e3-a02a-a2598b67a93c@googlemail.com>
Date: Thu, 20 Feb 2025 12:27:12 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US, de-DE
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Arch Linux latest git snapshot has too many issues to be a new
 release base
Autocrypt: addr=tobias.powalowski@googlemail.com; keydata=
 xsBNBE4j2kMBCADIc5H8FTVyhxTV1ucwPYD16xFm2ksvoIxRqUU60OJSoUIN14J9aUrpa226
 P1MDnuUnnYeOq4OEP+N1I+CyfhhdldfaXMS5weEILDrWNSYof5R3y4gHc5cqTdoxqcw8VO4n
 9WDS9bYh2y8hXOutKpij+DKmdG7TD71dBIu3pIFACsTmN990LDzTdBn1gznmBHU3qEnYy6YN
 V62t9hHTh8I3i1Qty0diLfLXhHkmEP2hdZ2hAW8qkxXPSAgqzcij6bqzXaIEtPIPZq9g5yLI
 N5jq1zprSZ7rxkjYw9nRl/C0OYWzB2Fu8h4kwK9ay+Kb7uyVs8W+13kfPp/23akLKc1nABEB
 AAHNNFRvYmlhcyBQb3dhbG93c2tpIDx0b2JpYXMucG93YWxvd3NraUBnb29nbGVtYWlsLmNv
 bT7CwNIEEwEIAIYFgmLJeDkECwkIBwkQdx32Yn7faB9HFAAAAAAAHgAgc2FsdEBub3RhdGlv
 bnMuc2VxdW9pYS1wZ3Aub3Jn3lzsTJodXa4iAHOuS+AXVbfyQcYAgueL7KMTfXCdJUIDFQgK
 BBYCAwECF4ACGwMCHgEWIQRbfj+3G38QMpocA6t3HfZift9oHwAAnccH/3shtmvo0UJ6jYNM
 V3s4GCZTvtTNMt2wPWMcN+TfByFfju1Gp+JF08IlP20jSXtxe2A3tsUt30zUVa0vFRuJwcHW
 RMx3yvT9xpIHY0N6axkV8JdibCXIy2bPU7RtxgbpWlNzdzyYVrSPqROoHfZcd8n1HGb6//m3
 MHOJnGipO7gHn+pgzyLHRkcqAaSssH4vhnd7q1fIY+Nxi0Ct9xZ+ZiHPWfvKdU89IfzAGC8H
 5kou0Kqb7cW/WUaygDIom0Rhed1aG0BVK6ZpMajEb990Pe1/X0SzPtPzLQCEC70erSJ1dRLy
 bZmK9KkYvz1MG1m8lIRxw8VFoSNiIq3nD+whSJzOwE0ETiPaQwEIALiTKWbjLeBkbyfQ3Nqp
 3tTCGfGmsfAdP5YzZtI01pFq1PVYtsCO09Sitxlo37IukDBfIp1KvOpKCAOvDQvpCIYkMehq
 C8vrjmRxYVe2wjRe9QSQ3UNbVP4pEAUUe9jj3h+EDazwNkHBZUf8ps8p2CzBtezRXhDckBqp
 cacrpvOYsR1OWzV4ARu/QS/5HDzMzY75FL5ms08v4UXAM2kjV5wNMUl0silDwEB+oej5Piht
 xGrqCGTsDMHU3McLL1aNFuMKKyZixxaHnk9kPS/xwWd/KnCjLWUV8EtfGt0b1zOwSnPnMFgZ
 K5KEx2Tr9rXYGXRW/9Qt8LltwIAM8up2BbsAEQEAAcLAvgQYAQgAcgWCYsl4OQkQdx32Yn7f
 aB9HFAAAAAAAHgAgc2FsdEBub3RhdGlvbnMuc2VxdW9pYS1wZ3Aub3Jn5EnEZyR1I6mUNjYl
 r8+ud2+SBPaGL1bNdTTpNSBovKMCGwwWIQRbfj+3G38QMpocA6t3HfZift9oHwAAVggH/1cE
 NNnXQy73l3bjfpGPlPMdP7OEPOgrmHAPnSH8hKrcjm6KMFnwansP/MRmAsphHZ6eXKzuJM2t
 Xpoe42Ikp2QQC/fC6glCU3D8HTXciNXdRUYEbYoZIXxyYx+0F4GzoJqc5hpdno/8NjpbKbFj
 WCD4bjJJ/WC2d1LPuB0mz4njMaKOlLJMMJo4oAcTWGzVEiITF/nHagSoGS6bSBxF1QE36kTh
 pz0bVKfwlxgfCwLoqVHO8QMSZ8V7S1EhN2qd2PCOx1uRA95ShACh1UggbgqGGQRgGKnuRvZ2
 R+F5fiya9va1HLXsYfCbgX5HEAG3dcLteyNHLyuJuXnK4D+BuXM=
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-wr1-x42b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
From: Tobias Powalowski via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgRGFuaWVsLAoKYWNjb3JkaW5nIHRvIG15IHVuYW5zd2VyZWQgbWFpbCAyIGRheXMgYWdvLCB3
ZSB0cmllZCB0byBidW1wIGdydWIgdG8gCmxhdGVzdCBnaXQgc25hcHNob3QuCgpJdCBmYWlsZWQg
Zm9yIG15IGNvLW1haW50YWluZXIgaW4gMiBjYXNlczoKCi0gbG9vcGJhY2sgZGV2aWNlIHNlZW1z
IHRvIGJlIGJyb2tlbgoKLSBlbmNyeXB0ZWQgZGV2aWNlcyBpcyBub3Qgd29ya2luZyBhbnltb3Jl
IGZvciBoaW0KCldlIGRlY2lkZWQgdG8gcmVtb3ZlIGl0IGZyb20gb3VyIFt0ZXN0aW5nXSByZXBv
c2l0b3J5IGFnYWluLCBpbiBvcmRlciB0byAKbm90IGJyZWFrIHVzZXJzIHN5c3RlbXMuCgpTbyBh
Z2FpbiBJIGFtIGFza2luZyBob3cgc2hvdWxkIHdlIGRlYWwgd2l0aCB0aGUgc2VjdXJpdHkgZmxh
d3MgdGhhdCAKd2VyZSBtZW50aW9uZWQsCgppZiBubyBuZXcgcmVsZWFzZSBpcyB1cGNvbWluZywg
d2hpY2ggZW5zdXJlcyBhdCBsZWFzdCB0byBmdW5jdGlvbiBhcyB0aGUgCmxhc3QgcG9pbnQgcmVs
ZWFzZS4KClRoYW5rcyBmb3IgeW91ciBhbnN3ZXIuCgpCZXN0IHJlZ2FyZHMKClRvYmlhcwoKLS0g
ClRvYmlhcyBQb3dhbG93c2tpCkFyY2ggTGludXggRGV2ZWxvcGVyICh0cG93YSkKaHR0cHM6Ly93
d3cuYXJjaGxpbnV4Lm9yZwp0cG93YUBhcmNobGludXgub3JnCgpBcmNoYm9vdCBEZXZlbG9wZXIK
aHR0cHM6Ly9hcmNoYm9vdC5jb20KClN0LiBNYXJ0aW4tQXBvdGhla2UKSGVyem9nLUdlb3JnLVN0
ci4gMjUKODk0MTUgTGF1aW5nZW4KaHR0cHM6Ly93d3cuc3QtbWFydGluLWFwby5kZQppbmZvQHN0
LW1hcnRpbi1hcG8uZGUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
