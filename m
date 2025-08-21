Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A890CA0EE6
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 03:09:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uovfp-0008Fb-UI; Wed, 20 Aug 2025 23:09:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uovfo-0008Ec-Mt
 for grub-devel@gnu.org; Wed, 20 Aug 2025 23:09:08 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uovfl-0002uO-C8
 for grub-devel@gnu.org; Wed, 20 Aug 2025 23:09:08 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3b9dc5c6521so241843f8f.1
 for <grub-devel@gnu.org>; Wed, 20 Aug 2025 20:09:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1755745741; x=1756350541; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=YmGSUPM9dcbpjrPVu5o+wWVvut/54sv67kakxOqHWxI=;
 b=S9PEpPEyKZkLEffM667iVA3X2vzSAFt/87Xjn6ayL9qLCYxIfF++ZXAlyLpiyGe7MR
 xtVWbFXPAosvpU3pvmozvk7L4Rp+vRsXmFwGIKNWKq3SbyV2qcbgwx0ioE0oygb3GCgf
 oMzYnAXguBEj2j01BXFFn/95E3qztocmgbMlhHPpNN2X5ZYq5F22KPOhMbLy03zFPluB
 fk2CXdC1wwv0gxyHdrbo5ORfB1IaATi8N+pjIi1JP41B+zhOQRktYmAvVHvwKOFqyUw9
 g0P4NnciPotZoT4BwnGY4AHVv/Ezb6cDFbF52jPdVyDnJCuoaoALOyn9ldrUyuca2J2u
 1HNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755745741; x=1756350541;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=YmGSUPM9dcbpjrPVu5o+wWVvut/54sv67kakxOqHWxI=;
 b=b/o8K4z2mRvmEwMPYQwmQ3n31i9Fu6aLd0mI0eCxiZuApI8qXz+C6ip99EC0eSasRX
 asQDLBseJdvI1O1bUyaIRryC0ccPo3hO32ToZSosnv4/UIz7UbJit+sBTvTtEOcLYs9f
 CnY7FKcmbSC7frOEd3EgBqRO/D+uNg+g3dBAxMEBaLsjkAyrn5vIBmdeUdirHe+5qwrg
 zL8Ze9CTWJG/OqGLBpUXhwvHqqmL3jWdQYyAehxseLJZsXiCtOYk/0EFtKEo9sS03QfL
 EMsOdvwKpkP2cwWwAYWgcEMWE58BJaRFHeeKkC34Ulp5LsF28CVTD0PSwYr+ZvWxVv81
 IaDA==
X-Gm-Message-State: AOJu0Yy4rEpg7RRVXL0mIJxt3KMEuQkuxCF1l0VTIdJ0oVjPnMEpILAv
 65txqiHfN4qSDdxTaeCYKMxpnIlc5TRKlHPogTvznf+8ek69K2uuGxnn/u5VVGc76xs=
X-Gm-Gg: ASbGnct/SL0dQePundm+rnwsc3Bm9a5mZYZohg80Rqa2YqkULIm0xD8bv43o1hayE2j
 fOb7YMMZ/DAYCmTrTOI2wuaWJ2LqW+LWwKOB0FzOfoO0/UP2HcMlRuEXkgEA3cny3BSSTs2PNd5
 +easpujWFQBTw4zBdeyOctbK70Br5Q8kWezvaO3U+UQSc4NU4xneubljmyGz5N+1oON/szIrhUy
 K92+qPTXON9RbPAJ+IL6ReZlxcwzZGV/QcxfaS1+kkQcGxu/DLTaBDe3bh91jgnTGTW4m0svnjn
 pCuZCGmo5xflfjWr23EnTV3gqIYTDataFSmvKmoaNnnJSW79rNWR7yK8Cu8gw0Z7OJRchopyVUN
 hs5CSAWUqkHRzUiPTlkeDtdOaUQnbc3bOBsYhC55wa97mxS4fRaGOtA==
X-Google-Smtp-Source: AGHT+IHwEHN0WzvcbBVeVl/OhgklDOXYm6gy957wndm37DWyP1vKsf1eEXNIAFwHThQhzB+/3di8kw==
X-Received: by 2002:a5d:64ec:0:b0:3b8:d1a4:bacb with SMTP id
 ffacd0b85a97d-3c4965fa51bmr630439f8f.42.1755745741308; 
 Wed, 20 Aug 2025 20:09:01 -0700 (PDT)
Received: from GaryLaptop (111-240-144-117.dynamic-ip.hinet.net.
 [111.240.144.117]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-76e7d0ffe93sm6720450b3a.28.2025.08.20.20.08.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 20 Aug 2025 20:09:00 -0700 (PDT)
Date: Thu, 21 Aug 2025 11:08:54 +0800
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH v7 12/20] appended signatures: Create db and dbx lists
Message-ID: <ay6aeyrjplma2sa3ra2iixqpyxblk67zrjh5q5gohepkc5tldu@yjaq5rebfzss>
References: <20250819131323.57631-1-sudhakar@linux.ibm.com>
 <20250819131323.57631-13-sudhakar@linux.ibm.com>
 <oux5mb4ewqqcj5sayshmtvcjsqb26i7frxucx2ekf3yqlnzfz4@7hvqxpiw74n3>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <oux5mb4ewqqcj5sayshmtvcjsqb26i7frxucx2ekf3yqlnzfz4@7hvqxpiw74n3>
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com, sridharm@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBBdWcgMjEsIDIwMjUgYXQgMTA6MzQ6MThBTSArMDgwMCwgR2FyeSBMaW4gd3JvdGU6
Cj4gT24gVHVlLCBBdWcgMTksIDIwMjUgYXQgMDY6NDM6MTVQTSArMDUzMCwgU3VkaGFrYXIgS3Vw
cHVzYW15IHdyb3RlOgo+ID4gSWYgc2VjdXJlIGJvb3QgaXMgZW5hYmxlZCB3aXRoIHN0YXRpYyBr
ZXkgbWFuYWdlbWVudCBtb2RlLCB0aGUgdHJ1c3RlZAo+ID4gY2VydGlmaWNhdGVzIHdpbGwgYmUg
ZXh0cmFjdGVkIGZyb20gdGhlIEdSVUIgRUxGIE5vdGUgYW5kIGFkZGVkIHRvIGRiIGxpc3QuCj4g
PiBUaGlzIGlzIGludHJvZHVjZWQgYnkgYSBzdWJzZXF1ZW50IHBhdGNoLgo+ID4gCj4gPiBJZiBz
ZWN1cmUgYm9vdCBpcyBlbmFibGVkIHdpdGggZHluYW1pYyBrZXkgbWFuYWdlbWVudCBtb2RlLCB0
aGUgdHJ1c3RlZAo+ID4gY2VydGlmaWNhdGVzIGFuZCBjZXJ0aWZpY2F0ZS9iaW5hcnkgaGFzaCB3
aWxsIGJlIGV4dHJhY3RlZCBmcm9tIHRoZSBQS1MKPiA+IGFuZCBhZGRlZCB0byBkYiBsaXN0LiBU
aGUgZGlzdHJ1c3RlZCBjZXJ0aWZpY2F0ZXMsIGNlcnRpZmljYXRlL2JpbmFyeSBoYXNoCj4gPiBh
cmUgcmVhZCBmcm9tIHRoZSBQS1MgYW5kIGFkZGVkIHRvIGRieCBsaXN0LiBCb3RoIGRieCBhbmQg
ZGIgbGlzdHMgYXJlIGludHJvZHVjZWQgYnkKPiA+IGEgc3Vic2VxdWVudCBwYXRjaC4KPiA+IAo+
ID4gTm90ZTotCj4gPiAKPiA+IElmIHRoZSBjZXJ0aWZpY2F0ZSBvciB0aGUgY2VydGlmaWNhdGUg
aGFzaCBleGlzdHMgaW4gdGhlIGRieCBsaXN0LCB0aGVuCj4gPiBkbyBub3QgYWRkIHRoYXQgY2Vy
dGlmaWNhdGUvY2VydGlmaWNhdGUgaGFzaCB0byB0aGUgZGIgbGlzdC4KPiA+IAo+ID4gU2lnbmVk
LW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgo+ID4g
UmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPiA+IFJl
dmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gPiAtLS0K
PiA+ICBncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyB8IDQ1MiAr
KysrKysrKysrKysrKysrKystCj4gPiAgaW5jbHVkZS9ncnViL2NyeXB0by5oICAgICAgICAgICAg
ICAgICAgICAgICAgfCAgIDEgKwo+ID4gIGluY2x1ZGUvZ3J1Yi9lZmkvcGtzLmggICAgICAgICAg
ICAgICAgICAgICAgIHwgMTEyICsrKysrCj4gPiAgaW5jbHVkZS9ncnViL3R5cGVzLmggICAgICAg
ICAgICAgICAgICAgICAgICAgfCAgIDQgKwo+ID4gIDQgZmlsZXMgY2hhbmdlZCwgNTYzIGluc2Vy
dGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCj4gPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUv
Z3J1Yi9lZmkvcGtzLmgKPiA+IAoKLS0+OC0tCj4gPiArLyogQWRkIHRoZSBjZXJ0aWZpY2F0ZS9i
aW5hcnkgaGFzaCBpbnRvIHRoZSBkYi9kYnggbGlzdC4gKi8KPiA+ICtzdGF0aWMgZ3J1Yl9lcnJf
dAo+ID4gK2FkZF9oYXNoIChjb25zdCBncnViX3VpbnQ4X3QgKipkYXRhLCBjb25zdCBncnViX3Np
emVfdCBkYXRhX3NpemUsCj4gRG8geW91IGludGVuZCB0byBtYWtlICdkYXRhJyBhIGNvbnN0IHZh
cmlhYmxlIGluICdhZGRfaGFzaCgpJz8gSWYgc28sIGl0Cj4gc2hvdWxkIGJlICdncnViX3VpbnQ4
X3QgKiogY29uc3QgZGF0YScuIFdpdGggJ2NvbnN0IGdydWJfdWludDhfdCAqKicsCj4gJ2RhdGEn
IGJlY29tZXMgYSBwb2ludGVyIHRvIGEgY29uc3RhbnQsIGFuZCBpdCBkb2Vzbid0IG1hdGNoIHRo
ZQo+IHBhcmFtZXRlciBwYXNzZWQgaW4gY3JlYXRlX2RieF9saXN0KCkuCj4gCj4gPiArICAgICAg
ICAgIGdydWJfdWludDhfdCAqKipzaWduYXR1cmVfbGlzdCwgZ3J1Yl9zaXplX3QgKipzaWduYXR1
cmVfc2l6ZV9saXN0LAo+ID4gKyAgICAgICAgICBncnViX3VpbnQzMl90ICpzaWduYXR1cmVfbGlz
dF9lbnRyaWVzKQo+ID4gK3sKPiA+ICsgIGdydWJfdWludDhfdCAqKnNpZ25hdHVyZXM7Cj4gPiAr
ICBncnViX3NpemVfdCAqc2lnbmF0dXJlX3NpemU7Cj4gPiArICBncnViX3VpbnQzMl90IHNpZ25h
dHVyZV9lbnRyaWVzID0gKnNpZ25hdHVyZV9saXN0X2VudHJpZXM7Cj4gPiArCj4gPiArICBpZiAo
KmRhdGEgPT0gTlVMTCB8fCBkYXRhX3NpemUgPT0gMCkKPiA+ICsgICAgcmV0dXJuIGdydWJfZXJy
b3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgImNlcnRpZmljYXRlL2JpbmFyeS1oYXNoIGRhdGEg
b3Igc2l6ZSBpcyBub3QgYXZhaWxhYmxlIik7Cj4gPiArCj4gPiArICBzaWduYXR1cmVzID0gZ3J1
Yl9yZWFsbG9jICgqc2lnbmF0dXJlX2xpc3QsIHNpemVvZiAoZ3J1Yl91aW50OF90ICopICogKHNp
Z25hdHVyZV9lbnRyaWVzICsgMSkpOwo+ID4gKyAgaWYgKHNpZ25hdHVyZXMgPT0gTlVMTCkKPiA+
ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksICJvdXQgb2Yg
bWVtb3J5Iik7Cj4gPiArCj4gPiArICBzaWduYXR1cmVfc2l6ZSA9IGdydWJfcmVhbGxvYyAoKnNp
Z25hdHVyZV9zaXplX2xpc3QsCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
c2l6ZW9mIChncnViX3NpemVfdCkgKiAoc2lnbmF0dXJlX2VudHJpZXMgKyAxKSk7Cj4gPiArICBp
ZiAoc2lnbmF0dXJlX3NpemUgPT0gTlVMTCkKPiA+ICsgICAgewo+ID4gKyAgICAgIC8qCj4gPiAr
ICAgICAgICogQWxsb2NhdGVkIG1lbW9yeSB3aWxsIGJlIGZyZWVkIGJ5Cj4gPiArICAgICAgICog
ZnJlZV9kYl9saXN0L2ZyZWVfZGJ4X2xpc3QuCj4gPiArICAgICAgICovCj4gPiArICAgICAgc2ln
bmF0dXJlc1tzaWduYXR1cmVfZW50cmllcyArIDFdID0gTlVMTDsKPiA+ICsgICAgICAqc2lnbmF0
dXJlX2xpc3QgPSBzaWduYXR1cmVzOwo+ID4gKyAgICAgICpzaWduYXR1cmVfbGlzdF9lbnRyaWVz
ID0gc2lnbmF0dXJlX2VudHJpZXMgKyAxOwo+ID4gKwo+ID4gKyAgICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCAib3V0IG9mIG1lbW9yeSIpOwo+ID4gKyAgICB9
Cj4gPiArCgo+ID4gKyAgc2lnbmF0dXJlc1tzaWduYXR1cmVfZW50cmllc10gPSAoZ3J1Yl91aW50
OF90ICopICpkYXRhOwo+ID4gKyAgc2lnbmF0dXJlX3NpemVbc2lnbmF0dXJlX2VudHJpZXNdID0g
ZGF0YV9zaXplOwo+ID4gKyAgc2lnbmF0dXJlX2VudHJpZXMrKzsKPiA+ICsgICpkYXRhID0gTlVM
TDsKSXQgc2VlbXMgdGhhdCB5b3Ugd2FudCB0byB1c2UgdGhlIG1lbW9yeSBmcm9tICcqZGF0YScg
ZGlyZWN0bHkgaW5zdGVhZCBvZgphbGxvY2F0aW5nIGEgbmV3IGJ1ZmZlciBmb3IgdGhlIHNpZ25h
dHVyZSBlbnRyeS4gSXQgbWF5IGJlIGZpbmUgZm9yIHNvbWUKbG9jYWwgdmFyaWFibGVzIGluIG90
aGVyIGZ1bmN0aW9ucywgYnV0ICdncnViX3Brc19rZXlzdG9yZS5kYltdLmRhdGEnIGFuZAonZ3J1
Yl9wa3Nfa2V5c3RvcmUuZGJ4W10uZGF0YScgYXJlIGFsc28gdGhlIGNhbmRpZGF0ZXMgb2YgJ2Rh
dGEnLiBCeQpzZXR0aW5nICcqZGF0YScgdG8gJ05VTEwnLCB0aGUgZGF0YSBwb2ludGVycyBvZiBQ
S1MgdmFyaWFibGVzIHdlcmUgY2xlYW4KdXAgYWZ0ZXIgaW52b2tpbmcgJ2FkZF9oYXNoKCknLiBJ
dCBkb2Vzbid0IGxvb2sgYW4gZXhwZWN0ZWQgYmVoYXZpb3IgdG8KbWUuCgpJJ2Qgc3VnZ2VzdCB0
byBkZWNsYXJlICdkYXRhJyBhcyAnZ3J1Yl91aW50OF90IConIG9yICdncnViX3VpbnQ4X3QgKgpj
b25zdCcgYW5kIGFsbG9jYXRlIGEgbmV3IGJ1ZmZlciBmb3Igc2lnbmF0dXJlc1tzaWduYXR1cmVf
ZW50cmllc10uClRoaXMga2VlcHMgdGhlICdkYXRhJyBwb2ludGVyIHZhbGlkIGFmdGVyIGludm9r
aW5nICdhZGRfaGFzaCgpJyBhbmQKYWxzbyBwcmV2ZW50cyB0aGUgJ2FkZHJlc3Mtb2YtcGFja2Vk
LW1lbWJlcicgZXJyb3IgbWVudGlvbmVkIGluIHRoZQpwcmV2aW91cyBtYWlsLgoKQ2hlZXJzLAoK
R2FyeSBMaW4KCj4gPiArCj4gPiArICAqc2lnbmF0dXJlX2xpc3QgPSBzaWduYXR1cmVzOwo+ID4g
KyAgKnNpZ25hdHVyZV9zaXplX2xpc3QgPSBzaWduYXR1cmVfc2l6ZTsKPiA+ICsgICpzaWduYXR1
cmVfbGlzdF9lbnRyaWVzID0gc2lnbmF0dXJlX2VudHJpZXM7Cj4gPiArCj4gPiArICByZXR1cm4g
R1JVQl9FUlJfTk9ORTsKPiA+ICt9Cj4gPiArCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
