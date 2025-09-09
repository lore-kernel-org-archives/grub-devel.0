Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53378CAC589
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 08:10:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvtQg-0007V3-Ig; Tue, 09 Sep 2025 04:10:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQb-0007UB-HF
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:13 -0400
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQS-0007WW-5F
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:12 -0400
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-625e1ef08eeso5343395a12.1
 for <grub-devel@gnu.org>; Tue, 09 Sep 2025 01:10:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757405399; x=1758010199; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GVxsLCxMfj0gRfZRYj3CZSpcZS44IRiLv6cO+1NsP4o=;
 b=XrPVLDF44dtkor9wO3RxFFgAsT1QFuniokt4H3yw4vPCygt5EopbVXNbIRnPJx767c
 ebTWhTaq517zc8N5tx5anH8zYTv+URttfo5Siq4HS4WPSOtorSsYfIlO+hE6y8ANx4Vu
 VSnFwBB2KmmsdmELn6bepzDjakETVr0s50WlnLXZZFci8jYhwoYwehBiZM3ORdEPh0v8
 pPcUoy+32wCfGFtXcwowlCCwigpCK0o3ioqX3tumZsiPKrAS3q7AV36Fh6ESCao3drKJ
 eQogzqleOR2IT37VufYVEdrd1LE/8ZiCXqdJxeccmQEVlZ8AS6CACA1xOUFGrYO+Tk90
 mdww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757405399; x=1758010199;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GVxsLCxMfj0gRfZRYj3CZSpcZS44IRiLv6cO+1NsP4o=;
 b=QpKBeC2dV38sFW9yJWr193T027Tg8LqKDVFH0k04qgnc9fK0CRUCYxAlGkVHniMO00
 zfLW5YDPiWxPSDgmHdXLVc0DstpS9Xmb8S8Ge77yFjgaMfTQ1DmRhbe4r3CWwNyFHsoE
 DDu/H/+HZiz7Id2P5FWrfrq3SoXFvdRaniJporBZrJMYPiyD23vaPVrWNwG2jd4ppPqU
 2+Pm+oY9fCgKF5cLUjocJK4cRWg1rdlfp+FJIvZafxXagTyEV6XAzHzKZ8IypY6W+oCs
 a62jNR35b5K6upykLjxRK7mEy+yIjRFlncqF8lzgQg8hbEq8LHnXwSq4UjS2P7Xv2+an
 khJw==
X-Gm-Message-State: AOJu0Yw+BBs23SYkx65QWk+tmZ8eFH5LFJm61eFd/UMHHPN1IFrRbnZM
 KOiqV1MajACB6rLLgQMKyOE/hcknzMESNHxifbl0hDNtc8gX0cnZPojo3V8C7uXss1+b0ofg/gF
 t1KfZ
X-Gm-Gg: ASbGnct+4u/Wis0ORssuYrZHNPXQuF9QJpxlwuy1sbbTxTyn37wzQFpyb/K2N3AJKBI
 RxfmB/HNQ7KdBlxidNZDm9GGNBPmfSj1ptDxdJcSOZKoO4+KeefAl1Uh+0bYvZ0ns8EP0RGo6x5
 wrGtkHuVzrmDD9PUf7VckMWcNQuaRVzha4RK25BJtKZj3yGOgxoQ+0vhproYYS+AD2HSpi8cq4p
 QIX3gdpZZq+quQdZaJPhvb1/UW5SlxWSLHTi39+0KI/bxqME3vWNwvJR4l2yZthGB/cS8Q5CmKe
 wINQ7l0ZpP/cVLLPwQo8aqExEXRaa0r6QGFfNoZaYXFSdm5e3p4mHb9WVWKyy284VUWvNfBRs6D
 s0zHsM7WBXncEqfQ/nZlLUCbzp6EZ2bAK0cgFemBNd1kFwoGzvzgoXxWiMO8V/67x2HVlhFQCiw
 ==
X-Google-Smtp-Source: AGHT+IF1OuuuVBaUOvWMFVMLXhwM7ixq52WoA/n6ng7PKw4bxerjRDzErFUgWJhEMd6Ix7f8arunDA==
X-Received: by 2002:a05:6402:2347:b0:628:7d38:9ff with SMTP id
 4fb4d7f45d1cf-6287d380cf7mr5506290a12.37.1757405399454; 
 Tue, 09 Sep 2025 01:09:59 -0700 (PDT)
Received: from localhost (111-240-135-247.dynamic-ip.hinet.net.
 [111.240.135.247]) by smtp.gmail.com with UTF8SMTPSA id
 4fb4d7f45d1cf-62bff34919dsm761107a12.23.2025.09.09.01.09.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Sep 2025 01:09:59 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 02/10] lib/hwfeatures-gcry: Introduce functions to manage
 hardware features
Date: Tue,  9 Sep 2025 16:09:36 +0800
Message-ID: <20250909080944.30501-3-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250909080944.30501-1-glin@suse.com>
References: <20250909080944.30501-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=glin@suse.com; helo=mail-ed1-x534.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBjb21taXQgaW50cm9kdWNlcyB0aGUgZ2VuZXJpYyBmdW5jdGlvbnMgdG8gbWFuYWdlIHRo
ZSBoYXJkd2FyZQpmZWF0dXJlcyBpbiBsaWJnY3J5cHQuIFRoZXNlIGZ1bmN0aW9ucyBhcmUgc3R1
YnMgZm9yIGZ1dHVyZQpwbGF0Zm9ybS1zcGVjaWZpYyBpbXBsZW1lbnRhdGlvbnMuCgoqIGdydWJf
Z2NyeV9od2ZfZW5hYmxlZCgpIHJldHVybnMgJ19fZ2NyeV91c2VfaHdmJyB3aGljaCBpbmRpY2F0
ZXMgaWYKICB0aGUgaGFyZHdhcmUgZmVhdHVyZXMgYXJlIGVuYWJsZWQgc3BlY2lmaWNhbGx5IGJ5
CiAgZ3J1Yl9lbmFibGVfZ2NyeV9od2YoKS4KKiBncnViX2VuYWJsZV9nY3J5X2h3ZigpIGludm9r
ZXMgdGhlIGFyY2hpdGVjdHVyZSBzcGVjaWZpYyBlbmFibGVtZW50CiAgZnVuY3Rpb25zIGFuZCBz
ZXRzICdfX2djcnlfdXNlX2h3ZicgdG8gJ3RydWUnLgoqIGdydWJfcmVzZXRfZ2NyeV9od2YoKSBp
bnZva2VzIHRoZSBhcmNoaXRlY3R1cmUgc3BlY2lmaWMgcmVzZXQKICBmdW5jdGlvbnMgYW5kIHNl
dHMgJ19fZ2NyeV91c2VfaHdmJyB0byAnZmFsc2UnLgoKU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+Ci0tLQogTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICAgICB8ICAx
ICsKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgfCAgMSArCiBncnViLWNvcmUvbGli
L2h3ZmVhdHVyZXMtZ2NyeS5jIHwgNDMgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
CiBpbmNsdWRlL2dydWIvaHdmZWF0dXJlcy1nY3J5LmggIHwgMjYgKysrKysrKysrKysrKysrKysr
KysKIDQgZmlsZXMgY2hhbmdlZCwgNzEgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0
IGdydWItY29yZS9saWIvaHdmZWF0dXJlcy1nY3J5LmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNs
dWRlL2dydWIvaHdmZWF0dXJlcy1nY3J5LmgKCmRpZmYgLS1naXQgYS9NYWtlZmlsZS51dGlsLmRl
ZiBiL01ha2VmaWxlLnV0aWwuZGVmCmluZGV4IGY4ZDRhZTdkMy4uMDE5NjkxMWU2IDEwMDY0NAot
LS0gYS9NYWtlZmlsZS51dGlsLmRlZgorKysgYi9NYWtlZmlsZS51dGlsLmRlZgpAQCAtMzYsNiAr
MzYsNyBAQCBsaWJyYXJ5ID0gewogICBjb21tb24gPSBncnViLWNvcmUva2Vybi9taXNjLmM7CiAg
IGNvbW1vbiA9IGdydWItY29yZS9rZXJuL3BhcnRpdGlvbi5jOwogICBjb21tb24gPSBncnViLWNv
cmUvbGliL2NyeXB0by5jOworICBjb21tb24gPSBncnViLWNvcmUvbGliL2h3ZmVhdHVyZXMtZ2Ny
eS5jOwogICBjb21tb24gPSBncnViLWNvcmUvbGliL2pzb24vanNvbi5jOwogICBjb21tb24gPSBn
cnViLWNvcmUvZGlzay9sdWtzLmM7CiAgIGNvbW1vbiA9IGdydWItY29yZS9kaXNrL2x1a3MyLmM7
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgYi9ncnViLWNvcmUvTWFr
ZWZpbGUuY29yZS5kZWYKaW5kZXggZmI5NmY5MmE1Li45YjgzNjBjOTggMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgorKysgYi9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5k
ZWYKQEAgLTE2ODUsNiArMTY4NSw3IEBAIG1vZHVsZSA9IHsKIG1vZHVsZSA9IHsKICAgbmFtZSA9
IGNyeXB0bzsKICAgY29tbW9uID0gbGliL2NyeXB0by5jOworICBjb21tb24gPSBsaWIvaHdmZWF0
dXJlcy1nY3J5LmM7CiAKICAgZXh0cmFfZGlzdCA9IGxpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIv
Y3J5cHRvLmxzdDsKIH07CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2h3ZmVhdHVyZXMtZ2Ny
eS5jIGIvZ3J1Yi1jb3JlL2xpYi9od2ZlYXR1cmVzLWdjcnkuYwpuZXcgZmlsZSBtb2RlIDEwMDY0
NAppbmRleCAwMDAwMDAwMDAuLjY1MmU2N2M0MwotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29y
ZS9saWIvaHdmZWF0dXJlcy1nY3J5LmMKQEAgLTAsMCArMSw0MyBAQAorLyoKKyAqICBHUlVCICAt
LSAgR1JhbmQgVW5pZmllZCBCb290bG9hZGVyCisgKiAgQ29weXJpZ2h0IChDKSAyMDI1ICBGcmVl
IFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4KKyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJl
OiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhl
IHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkK
KyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRo
ZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisg
KgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVz
ZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1w
bGllZCB3YXJyYW50eSBvZgorICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBB
UlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5z
ZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBj
b3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JV
Qi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisj
aW5jbHVkZSA8Z3J1Yi9kbC5oPgorCisjaW5jbHVkZSA8Z3J1Yi9od2ZlYXR1cmVzLWdjcnkuaD4K
KworR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOworCitzdGF0aWMgYm9vbCBfX2djcnlfdXNl
X2h3ZiA9IGZhbHNlOworCitib29sCitncnViX2djcnlfaHdmX2VuYWJsZWQgKHZvaWQpCit7Cisg
IHJldHVybiBfX2djcnlfdXNlX2h3ZjsKK30KKwordm9pZAorZ3J1Yl9lbmFibGVfZ2NyeV9od2Yg
KHZvaWQpCit7CisgIF9fZ2NyeV91c2VfaHdmID0gdHJ1ZTsKK30KKwordm9pZAorZ3J1Yl9yZXNl
dF9nY3J5X2h3ZiAodm9pZCkKK3sKKyAgX19nY3J5X3VzZV9od2YgPSBmYWxzZTsKK30KZGlmZiAt
LWdpdCBhL2luY2x1ZGUvZ3J1Yi9od2ZlYXR1cmVzLWdjcnkuaCBiL2luY2x1ZGUvZ3J1Yi9od2Zl
YXR1cmVzLWdjcnkuaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLjI4ODRm
MDU0YQotLS0gL2Rldi9udWxsCisrKyBiL2luY2x1ZGUvZ3J1Yi9od2ZlYXR1cmVzLWdjcnkuaApA
QCAtMCwwICsxLDI2IEBACisvKgorICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2Fk
ZXIKKyAqICBDb3B5cmlnaHQgKEMpIDIwMjUgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5j
LgorICoKKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0
IGFuZC9vciBtb2RpZnkKKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFs
IFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorICogIHRoZSBGcmVlIFNvZnR3YXJlIEZv
dW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsIG9yCisgKiAgKGF0IHlv
dXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KKyAqCisgKiAgR1JVQiBpcyBkaXN0cmlidXRl
ZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVsLAorICogIGJ1dCBXSVRIT1VUIEFO
WSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mCisgKiAgTUVS
Q0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2VlIHRo
ZQorICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZvciBtb3JlIGRldGFpbHMuCisgKgor
ICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1
YmxpYyBMaWNlbnNlCisgKiAgYWxvbmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93
d3cuZ251Lm9yZy9saWNlbnNlcy8+LgorICovCisKKyNpZm5kZWYgSFdGX0dDUllfSEVBREVSCisj
ZGVmaW5lIEhXRl9HQ1JZX0hFQURFUiAxCisKK2V4dGVybiBib29sIGdydWJfZ2NyeV9od2ZfZW5h
YmxlZCAodm9pZCk7CitleHRlcm4gdm9pZCBncnViX2VuYWJsZV9nY3J5X2h3ZiAodm9pZCk7Citl
eHRlcm4gdm9pZCBncnViX3Jlc2V0X2djcnlfaHdmICh2b2lkKTsKKworI2VuZGlmIC8qIEhXRl9H
Q1JZX0hFQURFUiAqLwotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
