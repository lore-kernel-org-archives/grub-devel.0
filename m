Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 74B0BC0015E
	for <grub-devel@archiver.kernel.org>; Sat, 12 Aug 2023 13:02:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUoFU-0007iy-Sr; Sat, 12 Aug 2023 09:01:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qUoFH-0007Zv-6j
 for grub-devel@gnu.org; Sat, 12 Aug 2023 09:01:40 -0400
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tobias.powalowski@googlemail.com>)
 id 1qUoFE-00085b-RY
 for grub-devel@gnu.org; Sat, 12 Aug 2023 09:01:30 -0400
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-4fe2d889ad7so1056335e87.1
 for <grub-devel@gnu.org>; Sat, 12 Aug 2023 06:01:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20221208; t=1691845282; x=1692450082;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to;
 bh=q6PhNysE4ULEMGF4oegSyqy+pyUnEG1u4EwYxAQ94Io=;
 b=mBIyl9A1//npvgTSPyGnoDANpJDrnLJJLq4MRULHkcLFeLwasvmxnpxSVjUwYM55X1
 R2NQhbNgwXRzjR1b+/xiyRmkvLHxJE5oVOEsr6ucCmfiOjjAxUw/URA7Ct6sJjI35UxC
 +jCBJJ//yo3VmtemwFmj6TSraQQpDLnLXuUIVKfeTgIEJnZR9FR91hDi48ScmXDmIzJK
 fLYUpq61dCDjrxc2bdsA2PEerz+x/F23Swt8uL2dTf/YlehoXA4Xftt6IRgNCG9v+SeX
 VL1AFr2A07gA/JoGw5BnH/az6z63qgTzenecpS5h5oZb4TLf01UzaLJpBlnDcD6jHDPf
 y2Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691845282; x=1692450082;
 h=content-transfer-encoding:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=q6PhNysE4ULEMGF4oegSyqy+pyUnEG1u4EwYxAQ94Io=;
 b=GS8T8bUwUJc34+kosnEUS7cn64ZobIaqCbkzrqKNd5TqDFZxpsZ59sLGCcju0K5YPL
 k2Kd/Zk0M4bWTVFouohctgEGne8rirlgoiyeezrirUlFOBG/WvqKiE0ZKPYnoV/NJm75
 nshEoL8VwsAKGqK0Shm2n7VIAvEstqn2wDsWL8N1hscNVoyt5dLiMlTwGUXT8e4zZjaA
 XxY1TFq7K7DfY8WLOjzVV2QbT7zcSG1e6W54jc6jVexY2LvWDi+prOcTtkfgjXRQHvfm
 +0UoYyP7udavpZUbydVV5WcDjMYqszFtuyGLhkpFZxFAF0bxEAnNkmnNfx5NX8weTtEK
 8FaA==
X-Gm-Message-State: AOJu0YwVRIlvx54jlD1I6dYzamtCl0X1dte7GJI1GI/xqVBvrdYmT3jN
 0MJM7Wx86XEFs41ZTzouVIaowi1pxKj5vg==
X-Google-Smtp-Source: AGHT+IFI6Kro/IvoT6Tpnoz5XJCUGfl7ZKSdqWWmdePFlHplKMWHeE4hi0QBzQUR8KuLPoMRRjRqPQ==
X-Received: by 2002:a2e:b98f:0:b0:2b9:54bd:caed with SMTP id
 p15-20020a2eb98f000000b002b954bdcaedmr3175533ljp.1.1691845281384; 
 Sat, 12 Aug 2023 06:01:21 -0700 (PDT)
Received: from [10.89.63.70] (p4fe0f3cd.dip0.t-ipconnect.de. [79.224.243.205])
 by smtp.gmail.com with ESMTPSA id
 sa17-20020a170906edb100b00993860a6d37sm3399861ejb.40.2023.08.12.06.01.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Aug 2023 06:01:20 -0700 (PDT)
Message-ID: <0899097b-3350-4c52-9a18-27790461d6ce@googlemail.com>
Date: Sat, 12 Aug 2023 15:01:19 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: bli module inclusion gives me just black screen on real hardware
To: Oliver Steffen <osteffen@redhat.com>, Daniel Kiper <dkiper@net-space.pl>
References: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
 <20230811161357.f5wd7f5sjw2y7zce@tomti.i.net-space.pl>
 <CA+bRGFpLzEB4SiLVH1VqOtidV9Vxe8jsk8jerhYyooz5bnNz7Q@mail.gmail.com>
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
In-Reply-To: <CA+bRGFpLzEB4SiLVH1VqOtidV9Vxe8jsk8jerhYyooz5bnNz7Q@mail.gmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::12d;
 envelope-from=tobias.powalowski@googlemail.com; helo=mail-lf1-x12d.google.com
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

QW0gMTIuMDguMjMgdW0gMTQ6NTIgc2NocmllYiBPbGl2ZXIgU3RlZmZlbjoKPiBRdW90aW5nIERh
bmllbCBLaXBlciAoMjAyMy0wOC0xMSAxODoxMzo1NykKPj4gSGksCj4+Cj4+IFNvcnJ5IGZvciBs
YXRlIHJlcGx5IGJ1dCBJIHdhcyBvbiB2YWNhdGlvbi4uLgo+Pgo+PiBPbiBUdWUsIEp1bCAxOCwg
MjAyMyBhdCAwMjozNDowOFBNICswMjAwLCBUb2JpYXMgUG93YWxvd3NraSB2aWEgR3J1Yi1kZXZl
bCB3cm90ZToKPj4+IEhpLAo+Pj4KPj4+IEkgdHJpZWQgdG8gYWRkIHRoZSBibGkgbW9kdWxlIHRv
IG15IHN0YW5kYWxvbmUgZ3J1YiBmb3IgbXkgcHJvamVjdC4gSW4gcWVtdQo+Pj4gdGVzdGluZyBh
bGwgaXMgZmluZSwgaWYgdHJ5aW5nIHRvIGJvb3QgaXQgb24gcmVhbCBoYXJkd2FyZSBnaXZlcyBt
ZSBqdXN0IGEKPj4+IGJsYW5rIHNjcmVlbiBhbmQgZ2FtZSBvdmVyLgo+IFNvcnJ5IHRvIGhlYXIg
dGhhdC4KPiBJIGp1c3QgdHJpZWQgaXQgYWdhaW4gb24gYSBMZW5vdm8gVDE0cyAoeDg2XzY0KSBh
bmQgSSBjYW4gcmVhY2ggdGhlIG1lbnUKPiBhbmQgdGhlIGdydWIgc2hlbGwgd2l0aG91dCBwcm9i
bGVtcy4gIFdoYXQgaGFyZHdhcmUgYXJlIHlvdSB1c2luZz8KPgo+Pj4gVXNlZCBncnViIHZlcnNp
b24gaXMgMi4xMnJjMS4KPj4+Cj4+PiBBbnkgaWRlYXM/Cj4gWW91IGNvdWxkIGFwcGx5IGZvbGxv
d2luZyBwYXRjaC4gIEl0IGFkZHMgZGVidWcgcHJpbnRzIHRvIHRoZSBibGkgbW9kdWUuCj4gVGhl
biBlbmFibGUgZGVidWcgb3V0cHV0IGluIHlvdXIgZ3J1Yi5jZmcgYnkgc2V0dGluZwo+Cj4gICAg
IHNldCBkZWJ1Zz1ibGkKPiAgICAgc2V0IHBhZ2VyPTEKPgo+IEkgcmVjb21tZW5kIGFkZGluZwo+
Cj4gICAgc2xlZXAgMTAgLS12ZXJib3NlIC0taW50ZXJydXB0aWJsZQo+Cj4ganVzdCBhZnRlciB0
aGUgbGluZSBsb2FkaW5nIHRoZSBibGkgbW9kdWxlLiAgVGhpcyBpcyB0byBrZWVwIHRoZQo+IG1l
c3NhZ2VzIHZpc2libGUgZm9yIGEgbW9tZW50IGJlZm9yZSB0aGUgbWVudSBjbGVhcnMgdGhlIHNj
cmVlbiAoc2hvdWxkCj4gaXQgZ2V0IHRvIHRoZXJlKS4KPiBUaGlzIG1pZ2h0IGdpdmUgdXMgYSBo
aW50IHdoZXJlIGl0IGdvZXMgd3JvbmcuCj4KPgo+ICBGcm9tIGNkYTk1YmFhZjBhM2MwZjI3N2E1
ZTM3YWZmMzk5NTc0NjI3YjIyNjMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCj4gRnJvbTogT2xp
dmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5jb20+Cj4gRGF0ZTogU2F0LCAxMiBBdWcgMjAy
MyAxNDoyMzozMSArMDIwMAo+IFN1YmplY3Q6IFtQQVRDSF0gYmxpIGRwcmludAo+Cj4gLS0tCj4g
ICBncnViLWNvcmUvY29tbWFuZHMvYmxpLmMgfCAxNSArKysrKysrKysrKystLS0KPiAgIDEgZmls
ZSBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdp
dCBhL2dydWItY29yZS9jb21tYW5kcy9ibGkuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibGkuYwo+
IGluZGV4IGUwZDhhNTRmNy4uOTVjYWE0ZmViIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9jb21t
YW5kcy9ibGkuYwo+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9ibGkuYwo+IEBAIC04OSwyMyAr
ODksMzAgQEAgc2V0X2xvYWRlcl9kZXZpY2VfcGFydF91dWlkICh2b2lkKQo+ICAgICBncnViX2Vy
cl90IHN0YXR1cyA9IEdSVUJfRVJSX05PTkU7Cj4gICAgIGNoYXIgKnBhcnRfdXVpZCA9IE5VTEw7
Cj4KPiArICBncnViX2RwcmludGYgKCJibGkiLCAiZ2V0dGluZyBsb2FkZWQgaW1hZ2VcbiIpOwo+
ICAgICBpbWFnZSA9IGdydWJfZWZpX2dldF9sb2FkZWRfaW1hZ2UgKGdydWJfZWZpX2ltYWdlX2hh
bmRsZSk7Cj4gICAgIGlmIChpbWFnZSA9PSBOVUxMKQo+ICAgICAgIHJldHVybiBncnViX2Vycm9y
IChHUlVCX0VSUl9CQURfREVWSUNFLCBOXygidW5hYmxlIHRvIGZpbmQgYm9vdCBkZXZpY2UiKSk7
Cj4KPiArICBncnViX2RwcmludGYgKCJibGkiLCAiZ2V0dGluZyBib290IGRpc2tcbiIpOwo+ICAg
ICBkZXZpY2VfbmFtZSA9IGdydWJfZWZpZGlza19nZXRfZGV2aWNlX25hbWUgKGltYWdlLT5kZXZp
Y2VfaGFuZGxlKTsKPiAgICAgaWYgKGRldmljZV9uYW1lID09IE5VTEwpCj4gICAgICAgcmV0dXJu
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsIE5fKCJ1bmFibGUgdG8gZmluZCBib290
IGRldmljZSIpKTsKPgo+ICsgIGdydWJfZHByaW50ZiAoImJsaSIsICJnZXR0aW5nIHV1aWRcbiIp
Owo+ICAgICBzdGF0dXMgPSBnZXRfcGFydF91dWlkIChkZXZpY2VfbmFtZSwgJnBhcnRfdXVpZCk7
Cj4KPiAgICAgaWYgKHN0YXR1cyA9PSBHUlVCX0VSUl9OT05FKQo+IC0gICAgc3RhdHVzID0gZ3J1
Yl9lZmlfc2V0X3ZhcmlhYmxlX3RvX3N0cmluZyAoIkxvYWRlckRldmljZVBhcnRVVUlEIiwKPiAm
YmxpX3ZlbmRvcl9ndWlkLCBwYXJ0X3V1aWQsCj4gLQkJCQkJICAgICAgR1JVQl9FRklfVkFSSUFC
TEVfQk9PVFNFUlZJQ0VfQUNDRVNTIHwKPiAtCQkJCQkgICAgICBHUlVCX0VGSV9WQVJJQUJMRV9S
VU5USU1FX0FDQ0VTUyk7Cj4gKyAgICB7Cj4gKyAgICAgIGdydWJfZHByaW50ZiAoImJsaSIsICJz
ZXR0aW5nIHZhclxuIik7Cj4gKyAgICAgIHN0YXR1cyA9IGdydWJfZWZpX3NldF92YXJpYWJsZV90
b19zdHJpbmcKPiAoIkxvYWRlckRldmljZVBhcnRVVUlEIiwgJmJsaV92ZW5kb3JfZ3VpZCwgcGFy
dF91dWlkLAo+ICsJCQkJCQlHUlVCX0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1MgfAo+
ICsJCQkJCQlHUlVCX0VGSV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VTUyk7Cj4gKyAgICB9Cj4gICAg
IGVsc2UKPiAgICAgICBncnViX2Vycm9yIChzdGF0dXMsIE5fKCJ1bmFibGUgdG8gZGV0ZXJtaW5l
IHBhcnRpdGlvbiBVVUlEIG9mCj4gYm9vdCBkZXZpY2UiKSk7Cj4KPiArICBncnViX2RwcmludGYg
KCJibGkiLCAiY2xlYW51cFxuIik7Cj4gICAgIGdydWJfZnJlZSAocGFydF91dWlkKTsKPiAgICAg
Z3J1Yl9mcmVlIChkZXZpY2VfbmFtZSk7Cj4gICAgIHJldHVybiBzdGF0dXM7Cj4gQEAgLTExMyw4
ICsxMjAsMTAgQEAgc2V0X2xvYWRlcl9kZXZpY2VfcGFydF91dWlkICh2b2lkKQo+Cj4gICBHUlVC
X01PRF9JTklUIChibGkpCj4gICB7Cj4gKyAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgImluaXQgc3Rh
cnRcbiIpOwo+ICAgICBncnViX2VmaV9zZXRfdmFyaWFibGVfdG9fc3RyaW5nICgiTG9hZGVySW5m
byIsICZibGlfdmVuZG9yX2d1aWQsCj4gUEFDS0FHRV9TVFJJTkcsCj4gICAJCQkJICAgR1JVQl9F
RklfVkFSSUFCTEVfQk9PVFNFUlZJQ0VfQUNDRVNTIHwKPiAgIAkJCQkgICBHUlVCX0VGSV9WQVJJ
QUJMRV9SVU5USU1FX0FDQ0VTUyk7Cj4gICAgIHNldF9sb2FkZXJfZGV2aWNlX3BhcnRfdXVpZCAo
KTsKPiArICBncnViX2RwcmludGYgKCJibGkiLCAiaW5pdCBlbmRcbiIpOwo+ICAgfQoKSGkgSSds
bCB0cnkgYWZ0ZXIgbXkgdmFjY2F0aW9uLCBnaXZlIG1lIDIgd2Vla3MgYW5kIEkgcmVwb3J0IGJh
Y2suCgpUaGFua3MuCgpCZXN0IHJlZ2FyZHMKClRvYmlhcwoKLS0gClRvYmlhcyBQb3dhbG93c2tp
CkFyY2ggTGludXggRGV2ZWxvcGVyICh0cG93YSkKaHR0cHM6Ly93d3cuYXJjaGxpbnV4Lm9yZwp0
cG93YUBhcmNobGludXgub3JnCgpBcmNoYm9vdCBEZXZlbG9wZXIKaHR0cHM6Ly9hcmNoYm9vdC5j
b20KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
