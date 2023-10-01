Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9899CE748ED
	for <grub-devel@archiver.kernel.org>; Sun,  1 Oct 2023 09:27:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qmsjK-0006V5-9i; Sun, 01 Oct 2023 05:27:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qmsjI-0006Ut-RZ
 for grub-devel@gnu.org; Sun, 01 Oct 2023 05:27:12 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qmsjG-0000l0-Rn
 for grub-devel@gnu.org; Sun, 01 Oct 2023 05:27:12 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-3233799e7b8so1526102f8f.0
 for <grub-devel@gnu.org>; Sun, 01 Oct 2023 02:27:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1696152429; x=1696757229; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=MH8Xu1YHZHgVwNEKhS9TR81Y7Fe6ONtL9drHVHe/7Fo=;
 b=YZTPLIP1gZ5iWpM1bcgaY0Oh8K07ToUqOgAUU9Xqd6L7GeGyJKrtNMo6wXLUIRu6JL
 It5rc9VRwq2GYQM/OW2Y9vHaU7PHcvYLqvPTnSHqWx01a2lKTpcE/z9SITwdf2kki4l1
 NbYgr4OwGy1fKhpMILTwXFBUl77e3LeRFQuNSZcezbodnQnfZeEI80F8j5HXUp/7xkVO
 1K8J7NE2mGJvktKHeur4By8AcMmaoT9I5X5gBo4bLeGwj2yZZ2bXBP12UrecjjHSILDi
 768M1jvenNNd5HbsdAImoWMoGsGNAbx8bhepLA7Gt5zqK9zDZKpb+YOxlN3po6MJVOzn
 NKVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696152429; x=1696757229;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=MH8Xu1YHZHgVwNEKhS9TR81Y7Fe6ONtL9drHVHe/7Fo=;
 b=gy3r53ELL4ZWiR/oJ9vmZOEXU8qXhsoNaiIVGXfUBr6ARyesiW2B+4WUkOxgftqdk2
 l5rA3G0RPC22151Ha4b4Q8MSB4K13hwOOXbdhCfCtAEvKgPrY5PurvRPGsA19BXcNqph
 siwtXvEMyXeicoTQ86PIhSmuE5Q6wddrpg4lnvXrR+5H4oCGCHQIKz1NmWq+kyyna2lC
 96KWyQSTw5QXDaQJO839mF4QP180Mhu9G+0uxG4WzZAmRkjn+6+GIOgbHGgs5yBFBbmt
 jgEj1I6rQtiCnx/Gjx7eeDuYPkuHBpSNIFRJWzr4ZPdeJfOOuBkOHG/CZbLDipx1fRfe
 JlTw==
X-Gm-Message-State: AOJu0YxOp1fFpSvW559Jd3pbdS6zeuje+haLJwrp8nE3Do9yR/MXtRVS
 FFn5cdE5IN9yWOxz/mKd4Xg=
X-Google-Smtp-Source: AGHT+IEGG9+oAD3OJ+B19ZXbVSqajwFK7M2Oy5UggDwEDoM4mJkTP/g8yDPQdVfN5PtjReMz2pz3hw==
X-Received: by 2002:a05:600c:4fd2:b0:405:38d1:621 with SMTP id
 o18-20020a05600c4fd200b0040538d10621mr7655639wmq.3.1696152428702; 
 Sun, 01 Oct 2023 02:27:08 -0700 (PDT)
Received: from [10.89.63.70] (p4fe0f3cd.dip0.t-ipconnect.de. [79.224.243.205])
 by smtp.gmail.com with ESMTPSA id
 c5-20020adfef45000000b00326dd5486dcsm3229495wrp.107.2023.10.01.02.27.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 01 Oct 2023 02:27:08 -0700 (PDT)
Message-ID: <c105baab-71b7-4e75-997a-74df9d724a08@googlemail.com>
Date: Sun, 1 Oct 2023 11:27:07 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: bli module inclusion gives me just black screen on real hardware
To: Oliver Steffen <osteffen@redhat.com>, Daniel Kiper <dkiper@net-space.pl>
References: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
 <20230811161357.f5wd7f5sjw2y7zce@tomti.i.net-space.pl>
 <CA+bRGFpLzEB4SiLVH1VqOtidV9Vxe8jsk8jerhYyooz5bnNz7Q@mail.gmail.com>
 <0899097b-3350-4c52-9a18-27790461d6ce@googlemail.com>
 <20230926155705.quqzjkxwtouelfz6@tomti.i.net-space.pl>
 <CA+bRGFpF0sRyn=1aVVX2qN+JHPPZVwBDyVUGEuT-=GYTvpw7wA@mail.gmail.com>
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
In-Reply-To: <CA+bRGFpF0sRyn=1aVVX2qN+JHPPZVwBDyVUGEuT-=GYTvpw7wA@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-wr1-x431.google.com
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
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>, grub-devel@gnu.org
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW0gMjcuMDkuMjMgdW0gMDk6NDMgc2NocmllYiBPbGl2ZXIgU3RlZmZlbjoKPiBRdW90aW5nIERh
bmllbCBLaXBlciAoMjAyMy0wOS0yNiAxNzo1NzowNSkKPj4gT24gU2F0LCBBdWcgMTIsIDIwMjMg
YXQgMDM6MDE6MTlQTSArMDIwMCwgVG9iaWFzIFBvd2Fsb3dza2kgdmlhIEdydWItZGV2ZWwgd3Jv
dGU6Cj4+PiBBbSAxMi4wOC4yMyB1bSAxNDo1MiBzY2hyaWViIE9saXZlciBTdGVmZmVuOgo+Pj4+
IFF1b3RpbmcgRGFuaWVsIEtpcGVyICgyMDIzLTA4LTExIDE4OjEzOjU3KQo+Pj4+PiBIaSwKPj4+
Pj4KPj4+Pj4gU29ycnkgZm9yIGxhdGUgcmVwbHkgYnV0IEkgd2FzIG9uIHZhY2F0aW9uLi4uCj4+
Pj4+Cj4+Pj4+IE9uIFR1ZSwgSnVsIDE4LCAyMDIzIGF0IDAyOjM0OjA4UE0gKzAyMDAsIFRvYmlh
cyBQb3dhbG93c2tpIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+Pj4+Pj4gSGksCj4+Pj4+Pgo+Pj4+
Pj4gSSB0cmllZCB0byBhZGQgdGhlIGJsaSBtb2R1bGUgdG8gbXkgc3RhbmRhbG9uZSBncnViIGZv
ciBteSBwcm9qZWN0LiBJbiBxZW11Cj4+Pj4+PiB0ZXN0aW5nIGFsbCBpcyBmaW5lLCBpZiB0cnlp
bmcgdG8gYm9vdCBpdCBvbiByZWFsIGhhcmR3YXJlIGdpdmVzIG1lIGp1c3QgYQo+Pj4+Pj4gYmxh
bmsgc2NyZWVuIGFuZCBnYW1lIG92ZXIuCj4+Pj4gU29ycnkgdG8gaGVhciB0aGF0Lgo+Pj4+IEkg
anVzdCB0cmllZCBpdCBhZ2FpbiBvbiBhIExlbm92byBUMTRzICh4ODZfNjQpIGFuZCBJIGNhbiBy
ZWFjaCB0aGUgbWVudQo+Pj4+IGFuZCB0aGUgZ3J1YiBzaGVsbCB3aXRob3V0IHByb2JsZW1zLiAg
V2hhdCBoYXJkd2FyZSBhcmUgeW91IHVzaW5nPwo+Pj4+Cj4+Pj4+PiBVc2VkIGdydWIgdmVyc2lv
biBpcyAyLjEycmMxLgo+Pj4+Pj4KPj4+Pj4+IEFueSBpZGVhcz8KPj4+PiBZb3UgY291bGQgYXBw
bHkgZm9sbG93aW5nIHBhdGNoLiAgSXQgYWRkcyBkZWJ1ZyBwcmludHMgdG8gdGhlIGJsaSBtb2R1
ZS4KPj4+PiBUaGVuIGVuYWJsZSBkZWJ1ZyBvdXRwdXQgaW4geW91ciBncnViLmNmZyBieSBzZXR0
aW5nCj4+Pj4KPj4+PiAgICAgIHNldCBkZWJ1Zz1ibGkKPj4+PiAgICAgIHNldCBwYWdlcj0xCj4+
Pj4KPj4+PiBJIHJlY29tbWVuZCBhZGRpbmcKPj4+Pgo+Pj4+ICAgICBzbGVlcCAxMCAtLXZlcmJv
c2UgLS1pbnRlcnJ1cHRpYmxlCj4+Pj4KPj4+PiBqdXN0IGFmdGVyIHRoZSBsaW5lIGxvYWRpbmcg
dGhlIGJsaSBtb2R1bGUuICBUaGlzIGlzIHRvIGtlZXAgdGhlCj4+Pj4gbWVzc2FnZXMgdmlzaWJs
ZSBmb3IgYSBtb21lbnQgYmVmb3JlIHRoZSBtZW51IGNsZWFycyB0aGUgc2NyZWVuIChzaG91bGQK
Pj4+PiBpdCBnZXQgdG8gdGhlcmUpLgo+Pj4+IFRoaXMgbWlnaHQgZ2l2ZSB1cyBhIGhpbnQgd2hl
cmUgaXQgZ29lcyB3cm9uZy4KPj4+Pgo+Pj4+Cj4+Pj4gICBGcm9tIGNkYTk1YmFhZjBhM2MwZjI3
N2E1ZTM3YWZmMzk5NTc0NjI3YjIyNjMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCj4+Pj4gRnJv
bTogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5jb20+Cj4+Pj4gRGF0ZTogU2F0LCAx
MiBBdWcgMjAyMyAxNDoyMzozMSArMDIwMAo+Pj4+IFN1YmplY3Q6IFtQQVRDSF0gYmxpIGRwcmlu
dAo+Pj4+Cj4+Pj4gLS0tCj4+Pj4gICAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jIHwgMTUgKysr
KysrKysrKysrLS0tCj4+Pj4gICAgMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDMg
ZGVsZXRpb25zKC0pCj4+Pj4KPj4+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Js
aS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jCj4+Pj4gaW5kZXggZTBkOGE1NGY3Li45NWNh
YTRmZWIgMTAwNjQ0Cj4+Pj4gLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jCj4+Pj4gKysr
IGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jCj4+Pj4gQEAgLTg5LDIzICs4OSwzMCBAQCBzZXRf
bG9hZGVyX2RldmljZV9wYXJ0X3V1aWQgKHZvaWQpCj4+Pj4gICAgICBncnViX2Vycl90IHN0YXR1
cyA9IEdSVUJfRVJSX05PTkU7Cj4+Pj4gICAgICBjaGFyICpwYXJ0X3V1aWQgPSBOVUxMOwo+Pj4+
Cj4+Pj4gKyAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgImdldHRpbmcgbG9hZGVkIGltYWdlXG4iKTsK
Pj4+PiAgICAgIGltYWdlID0gZ3J1Yl9lZmlfZ2V0X2xvYWRlZF9pbWFnZSAoZ3J1Yl9lZmlfaW1h
Z2VfaGFuZGxlKTsKPj4+PiAgICAgIGlmIChpbWFnZSA9PSBOVUxMKQo+Pj4+ICAgICAgICByZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwgTl8oInVuYWJsZSB0byBmaW5kIGJv
b3QgZGV2aWNlIikpOwo+Pj4+Cj4+Pj4gKyAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgImdldHRpbmcg
Ym9vdCBkaXNrXG4iKTsKPj4+PiAgICAgIGRldmljZV9uYW1lID0gZ3J1Yl9lZmlkaXNrX2dldF9k
ZXZpY2VfbmFtZSAoaW1hZ2UtPmRldmljZV9oYW5kbGUpOwo+Pj4+ICAgICAgaWYgKGRldmljZV9u
YW1lID09IE5VTEwpCj4+Pj4gICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURf
REVWSUNFLCBOXygidW5hYmxlIHRvIGZpbmQgYm9vdCBkZXZpY2UiKSk7Cj4+Pj4KPj4+PiArICBn
cnViX2RwcmludGYgKCJibGkiLCAiZ2V0dGluZyB1dWlkXG4iKTsKPj4+PiAgICAgIHN0YXR1cyA9
IGdldF9wYXJ0X3V1aWQgKGRldmljZV9uYW1lLCAmcGFydF91dWlkKTsKPj4+Pgo+Pj4+ICAgICAg
aWYgKHN0YXR1cyA9PSBHUlVCX0VSUl9OT05FKQo+Pj4+IC0gICAgc3RhdHVzID0gZ3J1Yl9lZmlf
c2V0X3ZhcmlhYmxlX3RvX3N0cmluZyAoIkxvYWRlckRldmljZVBhcnRVVUlEIiwKPj4+PiAmYmxp
X3ZlbmRvcl9ndWlkLCBwYXJ0X3V1aWQsCj4+Pj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgR1JVQl9FRklfVkFSSUFCTEVfQk9PVFNFUlZJQ0VfQUNDRVNTIHwKPj4+
PiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0VGSV9WQVJJ
QUJMRV9SVU5USU1FX0FDQ0VTUyk7Cj4+Pj4gKyAgICB7Cj4+Pj4gKyAgICAgIGdydWJfZHByaW50
ZiAoImJsaSIsICJzZXR0aW5nIHZhclxuIik7Cj4+Pj4gKyAgICAgIHN0YXR1cyA9IGdydWJfZWZp
X3NldF92YXJpYWJsZV90b19zdHJpbmcKPj4+PiAoIkxvYWRlckRldmljZVBhcnRVVUlEIiwgJmJs
aV92ZW5kb3JfZ3VpZCwgcGFydF91dWlkLAo+Pj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgR1JVQl9FRklfVkFSSUFCTEVfQk9PVFNFUlZJQ0VfQUNDRVNTIHwK
Pj4+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJ
X1ZBUklBQkxFX1JVTlRJTUVfQUNDRVNTKTsKPj4+PiArICAgIH0KPj4+PiAgICAgIGVsc2UKPj4+
PiAgICAgICAgZ3J1Yl9lcnJvciAoc3RhdHVzLCBOXygidW5hYmxlIHRvIGRldGVybWluZSBwYXJ0
aXRpb24gVVVJRCBvZgo+Pj4+IGJvb3QgZGV2aWNlIikpOwo+Pj4+Cj4+Pj4gKyAgZ3J1Yl9kcHJp
bnRmICgiYmxpIiwgImNsZWFudXBcbiIpOwo+Pj4+ICAgICAgZ3J1Yl9mcmVlIChwYXJ0X3V1aWQp
Owo+Pj4+ICAgICAgZ3J1Yl9mcmVlIChkZXZpY2VfbmFtZSk7Cj4+Pj4gICAgICByZXR1cm4gc3Rh
dHVzOwo+Pj4+IEBAIC0xMTMsOCArMTIwLDEwIEBAIHNldF9sb2FkZXJfZGV2aWNlX3BhcnRfdXVp
ZCAodm9pZCkKPj4+Pgo+Pj4+ICAgIEdSVUJfTU9EX0lOSVQgKGJsaSkKPj4+PiAgICB7Cj4+Pj4g
KyAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgImluaXQgc3RhcnRcbiIpOwo+Pj4+ICAgICAgZ3J1Yl9l
Zmlfc2V0X3ZhcmlhYmxlX3RvX3N0cmluZyAoIkxvYWRlckluZm8iLCAmYmxpX3ZlbmRvcl9ndWlk
LAo+Pj4+IFBBQ0tBR0VfU1RSSU5HLAo+Pj4+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgR1JVQl9FRklfVkFSSUFCTEVfQk9PVFNFUlZJQ0VfQUNDRVNTIHwKPj4+PiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJX1ZBUklBQkxFX1JVTlRJTUVfQUNDRVNTKTsK
Pj4+PiAgICAgIHNldF9sb2FkZXJfZGV2aWNlX3BhcnRfdXVpZCAoKTsKPj4+PiArICBncnViX2Rw
cmludGYgKCJibGkiLCAiaW5pdCBlbmRcbiIpOwo+Pj4+ICAgIH0KPj4+IEhpIEknbGwgdHJ5IGFm
dGVyIG15IHZhY2NhdGlvbiwgZ2l2ZSBtZSAyIHdlZWtzIGFuZCBJIHJlcG9ydCBiYWNrLgo+PiBB
cmUgeW91IGJhY2s/IENvdWxkIHlvdSBjaGVjayB0aGUgcGF0Y2ggZnJvbSBPbGl2ZXI/Cj4+Cj4+
IERhbmllbAo+Pgo+IEkgdGhpbmsgaXQgaXMgd29ydGggYWxzbyB0cnlpbmcgdGhlIEdVSUQgcGF0
Y2hlcyBkaXNjdXNzZWQgaW4gdGhpcyB0aHJlYWQ6Cj4gaHR0cHM6Ly9tYWlsLmdudS5vcmcvYXJj
aGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMy0wOS9tc2cwMDA0NS5odG1sCj4KPiBPbGl2ZXIKPgpI
aSwKCmknbSBhIGJpdCBmdXJ0aGVyIG5vdywgb24gcHVyZSB3aW5kb3dzIHN5c3RlbXMgaXQgd29y
a3MuIE15IGR1YWwgYm9vdCAKbWFjaGluZSBhbmQgcHVyZSBsaW51eCBzeXN0ZW0gc2hvdyB0aGUg
aGFuZy4gSSBndWVzcyBpdCBoYXMgc29tZXRoaW5nIHRvIApkbyB3aXRoIHRoZSBHVUlEIG9yIEdQ
VCBwYXJ0aXRpb25pbmcuIE9uIHdpbmRvd3Mgb25seSBzeXN0ZW1zIGl0IHNob3dzIGEgCm1lc3Nh
Z2UgYWJvdXQgR1VJRHMgZmlyc3QgYmVmb3JlIHRoZSBzbGVlcCBjb3VudGRvd24gY29tZXMuCgpM
ZXQncyBzZWUgaWYgSSBnZXQgbW9yZSBpbmZvIG91dCBvZiBteSBub3Qgd29ya2luZyBtYWNoaW5l
cy4KCmdyZWV0aW5ncwoKdHBvd2EKCi0tIApUb2JpYXMgUG93YWxvd3NraQpBcmNoIExpbnV4IERl
dmVsb3BlciAodHBvd2EpCmh0dHBzOi8vd3d3LmFyY2hsaW51eC5vcmcKdHBvd2FAYXJjaGxpbnV4
Lm9yZwoKQXJjaGJvb3QgRGV2ZWxvcGVyCmh0dHBzOi8vYXJjaGJvb3QuY29tCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
