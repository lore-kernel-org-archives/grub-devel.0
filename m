Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9D37CCA1012
	for <grub-devel@archiver.kernel.org>; Thu,  4 Sep 2025 10:05:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uu6qP-0003cf-82; Thu, 04 Sep 2025 06:05:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1uu6qE-0003aQ-83
 for grub-devel@gnu.org; Thu, 04 Sep 2025 06:05:22 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1uu6q2-0004N6-O6
 for grub-devel@gnu.org; Thu, 04 Sep 2025 06:05:15 -0400
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-61d143aa4acso1238955a12.2
 for <grub-devel@gnu.org>; Thu, 04 Sep 2025 03:05:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1756980302; x=1757585102; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=pF7YM3KMbJHdEEME8MzcbsMZDmQ1NQ0EA9hXAksIGRw=;
 b=Y0UQ6n1pK50cLh6mT+tyCgfgQDDq8O8dnWggM2vVYPoIODLAIB15s6feugxdzw2e6F
 eNw1cIx7jeqzyoipadRHbxoAKmiDtCJwMWdglZNdZPH1S2a7vBuc70kwGBU0QrR0ygJu
 lBrDZxmIlWeCKBQUcGdjIu/9vWSE/w+Szan/xgs7WIPOKFhUBSIPo6bkgO87TKQ4VdDs
 QdVQ3ADBudFY90N52/zYrwxWsu8U10IgN+f0q0J0VOhP4mwuASHFjCbC6xeu5arwL6Im
 D0G7E0CZuScmkV6eN9oVzweNvzPd/kNYJXD6FFyxmPDxHYOQNP5cDdmPsQ6e1fIFs32Y
 LqCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756980302; x=1757585102;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=pF7YM3KMbJHdEEME8MzcbsMZDmQ1NQ0EA9hXAksIGRw=;
 b=XoSXX2HoY7epeMFKxWd+8LsGiHoVwWtLBwZ3gTwLbC4ss8wbQR/aeMPG672riiaBwl
 7OSF3zAQiFzqMEZPEKEz6kg+OKFCZGx10lAoRg+DLIRvnivkmO61bd47lqEH2butVbNR
 uuhNIMwI6J/kwIYJd1RfyWeWdKeD2DeMJZJFqm5hWEXdE89XqKVf/4SifSJjCVFhRREv
 lU8X7o3QPZDlrBM67YDstGUK2nRUwXWmQdl5z7Fc7I0QitVswHZuOnrXHUspJ20dAkqy
 yxg/2gzp1Au3ZuZF3nC1aq3kwJEipF0scstyKRWqZs8xAIYgqeeGp0qRlXILlC4r0pwc
 2Pdg==
X-Forwarded-Encrypted: i=1;
 AJvYcCUm40OYINtjjgoBpMdD3Tizxks459q8Cs87fDdD9tM/0yhqUL7sXl83FxH3gudEL02+c5bkEqGcmKGx@gnu.org
X-Gm-Message-State: AOJu0Yy+1amlqif4y/Iw6tSWA7HV1UzlsXde7eZ42GyseihK+m5ko4Ks
 D3E9tWqi2ScO29fzQxn+4Q6f+Mmft2Q5jZCBBDRIeMxhG6pjIY3aiTZz
X-Gm-Gg: ASbGncswZTpJBNBw2kr/2A5dOQiTBddjq62jpw9KPFN1h1Owpu1BW08Jg/ahsjBRgo2
 0FwJY45LyFAqRgA1ZMu7LKQub3+8nMwakxClyVEyWBZRRwy7Sn88QaTCi6VhQBpR6YRPa+B/k18
 hJ2DXi7BH9S6+mf7GX6mq3xwoN2KaUKtwufVmk1DxBAwlj4HrtJnbyRwmuaydGiXoxurjIPQsxl
 DOOp0WiEZ1zzKB/hBK6QSVdE3QNWHfYvMxkXFFusfXMomMLOdv+K8ORMEoy3bNdkBzZeJa/zH9t
 Y5PmXK+z/JKogUdEJXWdbK4rqAbjhkscWj2XwO2IE3g44RRIfYFu9QqBDr4LrCPEgYMfFKqTWEK
 4AmE+L51Y4edEhTVfYNXr93o6AyRd+7j5yg9+mkseqJCy5ok+LI76E2EHCRHqtFHigXABHInwnb
 2uxcOL4m1A
X-Google-Smtp-Source: AGHT+IHwEttS1awXpqLtWflGTdnKK/xjdNItl06P1ZyW6/7y07qpufhNsx4M5BpcDaNNxKC++5V9/A==
X-Received: by 2002:a05:6402:210c:b0:61e:a5c8:e830 with SMTP id
 4fb4d7f45d1cf-61ea5c8e868mr11095546a12.1.1756980302063; 
 Thu, 04 Sep 2025 03:05:02 -0700 (PDT)
Received: from [10.89.63.70] (p57a1a59c.dip0.t-ipconnect.de. [87.161.165.156])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-61cfc5319afsm14015354a12.48.2025.09.04.03.05.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 04 Sep 2025 03:05:01 -0700 (PDT)
Message-ID: <da65d6cb-eee2-43df-8af6-186f78a2b1d6@googlemail.com>
Date: Thu, 4 Sep 2025 12:05:00 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: BUG: Bisection finished: Re: Cannot boot from IA32 system a 64bit
 x86_64 kernel.
To: Mate Kukri <mate.kukri@canonical.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <05f4c4e7-6d2e-4c91-b7ba-80ff21b16fdd@googlemail.com>
 <b6fb1de4-1b8e-4e48-a099-67b885813d67@googlemail.com>
 <20250902235516.779ab31a@crass-HP-ZBook-15-G2>
 <98b4d1c4-1927-450b-a3a8-044819fb1a34@googlemail.com>
 <CAAfJHto7_tA-eJzzSUOcYt=to5PGZU19p-k-q107ceTs25g3LQ@mail.gmail.com>
Content-Language: en-US, de-DE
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
In-Reply-To: <CAAfJHto7_tA-eJzzSUOcYt=to5PGZU19p-k-q107ceTs25g3LQ@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-ed1-x533.google.com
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

QW0gMDQuMDkuMjUgdW0gMTE6NTcgc2NocmllYiBNYXRlIEt1a3JpOgo+IEFyZSB5b3UgcmVhbGx5
IHJ1bm5pbmcgb24gMzItYml0IElBMzIgVUVGST8gQmVjYXVzZSB0aGF0IGlzIGxlZ2FjeSBhbmQK
PiBkZXByZWNhdGVkIGFuZCBydW5zIHdpdGggcGFnaW5nIGRpc2FibGVkIGFuZCBuZXZlciBoYWQg
bm9yIGV2ZXIgd2lsbAo+IGhhdmUgTlggc3VwcG9ydC4KPgo+IFNvIGl0IHNob3VsZCBwcm9iYWJs
eSBoYXZlIE5YIGNvbXBpbGVkIG91dCBpbiBHUlVCIGFueXdheXMsIEkgZG9uJ3QKPiB0aGluayBh
bnkgVUVGSSBncnViIG1haW50YWluZXJzIHRlc3QgMzItYml0IElBMzIgVUVGSSB0aGVzZSBkYXlz
Cj4gYmVjYXVzZSBpdCBpcyBhIGRlYWQgcGxhdGZvcm0uCj4KV2VsbCB0aGVyZSBhcmUgc3RpbGwg
c29tZSBvbGTCoCBib2FyZHMgd2l0aCBzdWNoIHNldHVwcyBvdXQgdGhlcmUuCgpJIGRvbid0IG93
biBhbnkgb2YgdGhvc2UgcGh5c2ljYWxseSwgc28gbXkgb25seSB3YXkgdG8gdGVzdCB0aGlzIGZv
ciAKYXJjaGJvb3QgaXMgdGhlIHFlbXUgd2F5LgoKRURLMiBPVk1GIHdpdGggcWVtdS14ODZfNjQt
c3lzdGVtLiBNeSBwcm9qZWN0IGFuZCBBcmNoIExpbnV4IGl0c2VsZiAKc3VwcG9ydHMgeDg2XzY0
IG1hY2hpbmVzIGZyb20gMjAwNyB1cCB0byBub3cuCgpJIHRoaW5rIHNvbWUgcG9wdWxhciBTdXJm
YWNlIG9yIEludGVsIE1hY3MgaGFkIHRoaXMgY29tYmluYXRpb24gb2YgClVFRkktMzIgYW5kIG5v
dCBVRUZJLTY0LgoKU3VyZSBpbiB0aGUgZnV0dXJlLCBJJ2xsIHN0cmlwIG91dCB0aGUgVUVGSSBN
SVggTU9ERSBhbmQgSSBkb24ndCBoYXZlIHRvIApjYXJlIGFib3V0IGl0IGFueW1vcmUuCgpCZXN0
IHJlZ2FyZHMKClRvYmlhcwoKLS0gClRvYmlhcyBQb3dhbG93c2tpCkFyY2ggTGludXggRGV2ZWxv
cGVyICh0cG93YSkKaHR0cHM6Ly93d3cuYXJjaGxpbnV4Lm9yZwp0cG93YUBhcmNobGludXgub3Jn
CgpBcmNoYm9vdCBEZXZlbG9wZXIKaHR0cHM6Ly9hcmNoYm9vdC5jb20KClN0LiBNYXJ0aW4tQXBv
dGhla2UKSGVyem9nLUdlb3JnLVN0ci4gMjUKODk0MTUgTGF1aW5nZW4KaHR0cHM6Ly93d3cuc3Qt
bWFydGluLWFwby5kZQppbmZvQHN0LW1hcnRpbi1hcG8uZGUKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
