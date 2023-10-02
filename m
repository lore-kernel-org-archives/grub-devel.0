Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B4739E784BC
	for <grub-devel@archiver.kernel.org>; Mon,  2 Oct 2023 15:18:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnKg8-0003zz-NS; Mon, 02 Oct 2023 11:17:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qnKg6-0003zW-Mj
 for grub-devel@gnu.org; Mon, 02 Oct 2023 11:17:46 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qnKg4-0007wF-Lp
 for grub-devel@gnu.org; Mon, 02 Oct 2023 11:17:46 -0400
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-32163c3ece5so2060525f8f.1
 for <grub-devel@gnu.org>; Mon, 02 Oct 2023 08:17:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20230601; t=1696259862; x=1696864662; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=k9+wtUr1kP/zZ9rM5NxVZ9YKhcauf3Uem1jH4IpkoHI=;
 b=S+PwMP/moE9Rmm4Gkd7P+5u8Fx6BLK7aiOtJnisZR/UluxVeamVsJN+6mkDiQiPyMh
 +PbN4+p+5KiNB44r64wy59aLPALh2iuYCc69NdW/XF/Wucx1r9tt/NLTgWLsTpXQCyW8
 ywpppqsq7eN393xRE+AqEvGQjynka1kwUdI+mCR3h5kSSYXjs9Ig7W5yPJCi+DuIKY6L
 wR4mt1n/T9k5QppBAuAEK+4Lr/Xt6k/pBAUfGC9x5xS3D/cTesUg4lYpHzcHNL/+pGNa
 QoUgFP96Dga30Zkrrj1PXFxFqDXu5HOeKVw7q0vb4U44nUcnEKoKCc24jVzsas8rzYZH
 KfQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696259862; x=1696864662;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=k9+wtUr1kP/zZ9rM5NxVZ9YKhcauf3Uem1jH4IpkoHI=;
 b=alRkJp9oUHruBX7hjvJ9lCdtcqd/r03t2tI3y9gv+irMl4qFMntWHJWa2qUhSNfVwL
 0jzh9EYi5KJz+4pSd6hHBVSN9eRDdCIYzi6jKSbPlc2hTiG/fBQ0cX1OnTf5AfJS+q/3
 iv4E7jll+1RF3QJpVQx2ISd9IHRbMOmTiKsrfe53rpqdioTjdJkGu4DNUqyXTJ120SLU
 fQG8UdKjkzk+YgtJDpizErX0I6lowwu/Zkwfh26bL4aqHjUqpHilseyYhi4VgtWbDoj9
 nQSmsam1bJmfNFYu4FyrLUcMaXvOqRz3D+pWmhNqzLCWQReCg4YDgXr0H41l7hKnIAgB
 MYOA==
X-Gm-Message-State: AOJu0YyIm1gsYo/Ux+puvmmSVlkGJd4O/Sy464oWfOEW9NaX7QQzCO+S
 u4MpgIuTTkX0zfb34yW240QMXPVQP/A=
X-Google-Smtp-Source: AGHT+IHsdaCs9W2US6HEBdQ7A/eu2FTcpVd5Jbhu6Klo7N2Xqizl5Jql3mrnDDR/GO+BJH6HW9d21Q==
X-Received: by 2002:a5d:5151:0:b0:31f:899b:a47 with SMTP id
 u17-20020a5d5151000000b0031f899b0a47mr9998117wrt.4.1696259861305; 
 Mon, 02 Oct 2023 08:17:41 -0700 (PDT)
Received: from [10.89.63.70] (p4fe0f3cd.dip0.t-ipconnect.de. [79.224.243.205])
 by smtp.gmail.com with ESMTPSA id
 h13-20020a170906584d00b00992b8d56f3asm17124199ejs.105.2023.10.02.08.17.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 02 Oct 2023 08:17:40 -0700 (PDT)
Message-ID: <6e57275d-71c2-499d-9bfe-1ca75679b7fb@googlemail.com>
Date: Mon, 2 Oct 2023 17:17:39 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: bli module inclusion gives me just black screen on real hardware
To: Oliver Steffen <osteffen@redhat.com>
References: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
 <20230811161357.f5wd7f5sjw2y7zce@tomti.i.net-space.pl>
 <CA+bRGFpLzEB4SiLVH1VqOtidV9Vxe8jsk8jerhYyooz5bnNz7Q@mail.gmail.com>
 <0899097b-3350-4c52-9a18-27790461d6ce@googlemail.com>
 <20230926155705.quqzjkxwtouelfz6@tomti.i.net-space.pl>
 <CA+bRGFpF0sRyn=1aVVX2qN+JHPPZVwBDyVUGEuT-=GYTvpw7wA@mail.gmail.com>
 <68cc9e84-1790-42f5-b92f-84ca7443eee9@googlemail.com>
 <CA+bRGFpUmumGOK9aZdyuUKJw79=44-oaWDG22HJv9_FxQz7XXg@mail.gmail.com>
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
In-Reply-To: <CA+bRGFpUmumGOK9aZdyuUKJw79=44-oaWDG22HJv9_FxQz7XXg@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-wr1-x42c.google.com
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
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW0gMDIuMTAuMjMgdW0gMTE6MDQgc2NocmllYiBPbGl2ZXIgU3RlZmZlbjoKPiBPbiBNb24sIE9j
dCAyLCAyMDIzIGF0IDY6NTTigK9BTSBUb2JpYXMgUG93YWxvd3NraQo+IDx0b2JpYXMucG93YWxv
d3NraUBnb29nbGVtYWlsLmNvbT4gd3JvdGU6Cj4+IEFtIDI3LjA5LjIzIHVtIDA5OjQzIHNjaHJp
ZWIgT2xpdmVyIFN0ZWZmZW46Cj4+PiBRdW90aW5nIERhbmllbCBLaXBlciAoMjAyMy0wOS0yNiAx
Nzo1NzowNSkKPj4+PiBPbiBTYXQsIEF1ZyAxMiwgMjAyMyBhdCAwMzowMToxOVBNICswMjAwLCBU
b2JpYXMgUG93YWxvd3NraSB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPj4+Pj4gQW0gMTIuMDguMjMg
dW0gMTQ6NTIgc2NocmllYiBPbGl2ZXIgU3RlZmZlbjoKPj4+Pj4+IFF1b3RpbmcgRGFuaWVsIEtp
cGVyICgyMDIzLTA4LTExIDE4OjEzOjU3KQo+Pj4+Pj4+IEhpLAo+Pj4+Pj4+Cj4+Pj4+Pj4gU29y
cnkgZm9yIGxhdGUgcmVwbHkgYnV0IEkgd2FzIG9uIHZhY2F0aW9uLi4uCj4+Pj4+Pj4KPj4+Pj4+
PiBPbiBUdWUsIEp1bCAxOCwgMjAyMyBhdCAwMjozNDowOFBNICswMjAwLCBUb2JpYXMgUG93YWxv
d3NraSB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPj4+Pj4+Pj4gSGksCj4+Pj4+Pj4+Cj4+Pj4+Pj4+
IEkgdHJpZWQgdG8gYWRkIHRoZSBibGkgbW9kdWxlIHRvIG15IHN0YW5kYWxvbmUgZ3J1YiBmb3Ig
bXkgcHJvamVjdC4gSW4gcWVtdQo+Pj4+Pj4+PiB0ZXN0aW5nIGFsbCBpcyBmaW5lLCBpZiB0cnlp
bmcgdG8gYm9vdCBpdCBvbiByZWFsIGhhcmR3YXJlIGdpdmVzIG1lIGp1c3QgYQo+Pj4+Pj4+PiBi
bGFuayBzY3JlZW4gYW5kIGdhbWUgb3Zlci4KPj4+Pj4+IFNvcnJ5IHRvIGhlYXIgdGhhdC4KPj4+
Pj4+IEkganVzdCB0cmllZCBpdCBhZ2FpbiBvbiBhIExlbm92byBUMTRzICh4ODZfNjQpIGFuZCBJ
IGNhbiByZWFjaCB0aGUgbWVudQo+Pj4+Pj4gYW5kIHRoZSBncnViIHNoZWxsIHdpdGhvdXQgcHJv
YmxlbXMuICBXaGF0IGhhcmR3YXJlIGFyZSB5b3UgdXNpbmc/Cj4+Pj4+Pgo+Pj4+Pj4+PiBVc2Vk
IGdydWIgdmVyc2lvbiBpcyAyLjEycmMxLgo+Pj4+Pj4+Pgo+Pj4+Pj4+PiBBbnkgaWRlYXM/Cj4+
Pj4+PiBZb3UgY291bGQgYXBwbHkgZm9sbG93aW5nIHBhdGNoLiAgSXQgYWRkcyBkZWJ1ZyBwcmlu
dHMgdG8gdGhlIGJsaSBtb2R1ZS4KPj4+Pj4+IFRoZW4gZW5hYmxlIGRlYnVnIG91dHB1dCBpbiB5
b3VyIGdydWIuY2ZnIGJ5IHNldHRpbmcKPj4+Pj4+Cj4+Pj4+PiAgICAgICBzZXQgZGVidWc9Ymxp
Cj4+Pj4+PiAgICAgICBzZXQgcGFnZXI9MQo+Pj4+Pj4KPj4+Pj4+IEkgcmVjb21tZW5kIGFkZGlu
Zwo+Pj4+Pj4KPj4+Pj4+ICAgICAgc2xlZXAgMTAgLS12ZXJib3NlIC0taW50ZXJydXB0aWJsZQo+
Pj4+Pj4KPj4+Pj4+IGp1c3QgYWZ0ZXIgdGhlIGxpbmUgbG9hZGluZyB0aGUgYmxpIG1vZHVsZS4g
IFRoaXMgaXMgdG8ga2VlcCB0aGUKPj4+Pj4+IG1lc3NhZ2VzIHZpc2libGUgZm9yIGEgbW9tZW50
IGJlZm9yZSB0aGUgbWVudSBjbGVhcnMgdGhlIHNjcmVlbiAoc2hvdWxkCj4+Pj4+PiBpdCBnZXQg
dG8gdGhlcmUpLgo+Pj4+Pj4gVGhpcyBtaWdodCBnaXZlIHVzIGEgaGludCB3aGVyZSBpdCBnb2Vz
IHdyb25nLgo+Pj4+Pj4KPj4+Pj4+Cj4+Pj4+PiAgICBGcm9tIGNkYTk1YmFhZjBhM2MwZjI3N2E1
ZTM3YWZmMzk5NTc0NjI3YjIyNjMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCj4+Pj4+PiBGcm9t
OiBPbGl2ZXIgU3RlZmZlbiA8b3N0ZWZmZW5AcmVkaGF0LmNvbT4KPj4+Pj4+IERhdGU6IFNhdCwg
MTIgQXVnIDIwMjMgMTQ6MjM6MzEgKzAyMDAKPj4+Pj4+IFN1YmplY3Q6IFtQQVRDSF0gYmxpIGRw
cmludAo+Pj4+Pj4KPj4+Pj4+IC0tLQo+Pj4+Pj4gICAgIGdydWItY29yZS9jb21tYW5kcy9ibGku
YyB8IDE1ICsrKysrKysrKysrKy0tLQo+Pj4+Pj4gICAgIDEgZmlsZSBjaGFuZ2VkLCAxMiBpbnNl
cnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+Pj4+Pj4KPj4+Pj4+IGRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvY29tbWFuZHMvYmxpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMKPj4+Pj4+IGlu
ZGV4IGUwZDhhNTRmNy4uOTVjYWE0ZmViIDEwMDY0NAo+Pj4+Pj4gLS0tIGEvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2JsaS5jCj4+Pj4+PiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMKPj4+Pj4+
IEBAIC04OSwyMyArODksMzAgQEAgc2V0X2xvYWRlcl9kZXZpY2VfcGFydF91dWlkICh2b2lkKQo+
Pj4+Pj4gICAgICAgZ3J1Yl9lcnJfdCBzdGF0dXMgPSBHUlVCX0VSUl9OT05FOwo+Pj4+Pj4gICAg
ICAgY2hhciAqcGFydF91dWlkID0gTlVMTDsKPj4+Pj4+Cj4+Pj4+PiArICBncnViX2RwcmludGYg
KCJibGkiLCAiZ2V0dGluZyBsb2FkZWQgaW1hZ2VcbiIpOwo+Pj4+Pj4gICAgICAgaW1hZ2UgPSBn
cnViX2VmaV9nZXRfbG9hZGVkX2ltYWdlIChncnViX2VmaV9pbWFnZV9oYW5kbGUpOwo+Pj4+Pj4g
ICAgICAgaWYgKGltYWdlID09IE5VTEwpCj4+Pj4+PiAgICAgICAgIHJldHVybiBncnViX2Vycm9y
IChHUlVCX0VSUl9CQURfREVWSUNFLCBOXygidW5hYmxlIHRvIGZpbmQgYm9vdCBkZXZpY2UiKSk7
Cj4+Pj4+Pgo+Pj4+Pj4gKyAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgImdldHRpbmcgYm9vdCBkaXNr
XG4iKTsKPj4+Pj4+ICAgICAgIGRldmljZV9uYW1lID0gZ3J1Yl9lZmlkaXNrX2dldF9kZXZpY2Vf
bmFtZSAoaW1hZ2UtPmRldmljZV9oYW5kbGUpOwo+Pj4+Pj4gICAgICAgaWYgKGRldmljZV9uYW1l
ID09IE5VTEwpCj4+Pj4+PiAgICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURf
REVWSUNFLCBOXygidW5hYmxlIHRvIGZpbmQgYm9vdCBkZXZpY2UiKSk7Cj4+Pj4+Pgo+Pj4+Pj4g
KyAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgImdldHRpbmcgdXVpZFxuIik7Cj4+Pj4+PiAgICAgICBz
dGF0dXMgPSBnZXRfcGFydF91dWlkIChkZXZpY2VfbmFtZSwgJnBhcnRfdXVpZCk7Cj4+Pj4+Pgo+
Pj4+Pj4gICAgICAgaWYgKHN0YXR1cyA9PSBHUlVCX0VSUl9OT05FKQo+Pj4+Pj4gLSAgICBzdGF0
dXMgPSBncnViX2VmaV9zZXRfdmFyaWFibGVfdG9fc3RyaW5nICgiTG9hZGVyRGV2aWNlUGFydFVV
SUQiLAo+Pj4+Pj4gJmJsaV92ZW5kb3JfZ3VpZCwgcGFydF91dWlkLAo+Pj4+Pj4gLSAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgR1JVQl9FRklfVkFSSUFCTEVfQk9PVFNF
UlZJQ0VfQUNDRVNTIHwKPj4+Pj4+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIEdSVUJfRUZJX1ZBUklBQkxFX1JVTlRJTUVfQUNDRVNTKTsKPj4+Pj4+ICsgICAgewo+
Pj4+Pj4gKyAgICAgIGdydWJfZHByaW50ZiAoImJsaSIsICJzZXR0aW5nIHZhclxuIik7Cj4+Pj4+
PiArICAgICAgc3RhdHVzID0gZ3J1Yl9lZmlfc2V0X3ZhcmlhYmxlX3RvX3N0cmluZwo+Pj4+Pj4g
KCJMb2FkZXJEZXZpY2VQYXJ0VVVJRCIsICZibGlfdmVuZG9yX2d1aWQsIHBhcnRfdXVpZCwKPj4+
Pj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgR1JVQl9FRklf
VkFSSUFCTEVfQk9PVFNFUlZJQ0VfQUNDRVNTIHwKPj4+Pj4+ICsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgR1JVQl9FRklfVkFSSUFCTEVfUlVOVElNRV9BQ0NFU1Mp
Owo+Pj4+Pj4gKyAgICB9Cj4+Pj4+PiAgICAgICBlbHNlCj4+Pj4+PiAgICAgICAgIGdydWJfZXJy
b3IgKHN0YXR1cywgTl8oInVuYWJsZSB0byBkZXRlcm1pbmUgcGFydGl0aW9uIFVVSUQgb2YKPj4+
Pj4+IGJvb3QgZGV2aWNlIikpOwo+Pj4+Pj4KPj4+Pj4+ICsgIGdydWJfZHByaW50ZiAoImJsaSIs
ICJjbGVhbnVwXG4iKTsKPj4+Pj4+ICAgICAgIGdydWJfZnJlZSAocGFydF91dWlkKTsKPj4+Pj4+
ICAgICAgIGdydWJfZnJlZSAoZGV2aWNlX25hbWUpOwo+Pj4+Pj4gICAgICAgcmV0dXJuIHN0YXR1
czsKPj4+Pj4+IEBAIC0xMTMsOCArMTIwLDEwIEBAIHNldF9sb2FkZXJfZGV2aWNlX3BhcnRfdXVp
ZCAodm9pZCkKPj4+Pj4+Cj4+Pj4+PiAgICAgR1JVQl9NT0RfSU5JVCAoYmxpKQo+Pj4+Pj4gICAg
IHsKPj4+Pj4+ICsgIGdydWJfZHByaW50ZiAoImJsaSIsICJpbml0IHN0YXJ0XG4iKTsKPj4+Pj4+
ICAgICAgIGdydWJfZWZpX3NldF92YXJpYWJsZV90b19zdHJpbmcgKCJMb2FkZXJJbmZvIiwgJmJs
aV92ZW5kb3JfZ3VpZCwKPj4+Pj4+IFBBQ0tBR0VfU1RSSU5HLAo+Pj4+Pj4gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgR1JVQl9FRklfVkFSSUFCTEVfQk9PVFNFUlZJQ0VfQUNDRVNT
IHwKPj4+Pj4+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJX1ZBUklB
QkxFX1JVTlRJTUVfQUNDRVNTKTsKPj4+Pj4+ICAgICAgIHNldF9sb2FkZXJfZGV2aWNlX3BhcnRf
dXVpZCAoKTsKPj4+Pj4+ICsgIGdydWJfZHByaW50ZiAoImJsaSIsICJpbml0IGVuZFxuIik7Cj4+
Pj4+PiAgICAgfQo+Pj4+PiBIaSBJJ2xsIHRyeSBhZnRlciBteSB2YWNjYXRpb24sIGdpdmUgbWUg
MiB3ZWVrcyBhbmQgSSByZXBvcnQgYmFjay4KPj4+PiBBcmUgeW91IGJhY2s/IENvdWxkIHlvdSBj
aGVjayB0aGUgcGF0Y2ggZnJvbSBPbGl2ZXI/Cj4+Pj4KPj4+PiBEYW5pZWwKPj4+Pgo+Pj4gSSB0
aGluayBpdCBpcyB3b3J0aCBhbHNvIHRyeWluZyB0aGUgR1VJRCBwYXRjaGVzIGRpc2N1c3NlZCBp
biB0aGlzIHRocmVhZDoKPj4+IGh0dHBzOi8vbWFpbC5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnVi
LWRldmVsLzIwMjMtMDkvbXNnMDAwNDUuaHRtbAo+Pj4KPj4+IE9saXZlcgo+Pj4KPj4gSGksCj4+
Cj4+IG9uIGFhcmNoNjQgdGhlIGJsaSBtb2R1bGUgY2F1c2VzIGEgaGFyZCBncnViIGNyYXNoLiBS
ZXByb2R1Y2FibGUgb24gVVRNCj4+IGFuZCBQYXJhbGxlbHMuIEkgdHJ5IHRvIGdldCBkZWJ1Z2dp
bmcgaW5mbyB3aXRoIHBhZ2VyIGFuZCBkZWJ1ZyBzb29uLgo+IElzIHRoaXMgd2l0aCBWbGFkaW1p
cidzIHBhdGNoZXMgYW5kIHRoZSAzMmJpdCBhbGlnbm1lbnQgZm9yIEdVSURzLCBzZWUKPiBodHRw
czovL21haWwuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDIzLTA5L21zZzAwMDQ1
Lmh0bWwgPwo+IElmIG5vdCwgcGxlYXNlIHRyeSB0aG9zZSwgdGhpcyBwcm9ibGVtIG1pZ2h0IHZl
cnkgbGlrZWx5IGJlIGFuIGFsaWdubWVudAo+IGlzc3VlLgo+Cj4gT2xpdmVyCj4KSGkgT2xpdmVy
LAoKb2sgYnVpbHQgZ3J1YiBvbiBhYXJjaDY0IHdpdGggeW91ciBkZWJ1ZyBhbmQgVmxhZGltaXIn
cyBwYXRjaGVzLgoKSGVyZSB0aGUgcmVzdWx0IGFuZCB0aGUgdXNlZCBpc28gaW1hZ2UuIFRlc3Qg
cnVuIG9uIFVUTSBidXQgUGFyYWxsZWxzIAphbHNvIGZhaWxzLgoKaHR0cHM6Ly9wa2didWlsZC5j
b20vfnRwb3dhL2FhcmNoNjQtZ3J1Yi1ibGktZGVidWcvCgpncmVldGluZ3MKClRvYmlhcwoKLS0g
ClRvYmlhcyBQb3dhbG93c2tpCkFyY2ggTGludXggRGV2ZWxvcGVyICh0cG93YSkKaHR0cHM6Ly93
d3cuYXJjaGxpbnV4Lm9yZwp0cG93YUBhcmNobGludXgub3JnCgpBcmNoYm9vdCBEZXZlbG9wZXIK
aHR0cHM6Ly9hcmNoYm9vdC5jb20KClN0LiBNYXJ0aW4tQXBvdGhla2UKSGVyem9nLUdlb3JnLVN0
ci4gMjUKODk0MTUgTGF1aW5nZW4KaHR0cHM6Ly93d3cuc3QtbWFydGluLWFwby5kZQppbmZvQHN0
LW1hcnRpbi1hcG8uZGUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
