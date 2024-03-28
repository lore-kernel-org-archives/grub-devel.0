Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E9B63C54E64
	for <grub-devel@archiver.kernel.org>; Thu, 28 Mar 2024 15:11:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rprP9-0007Yo-Dv; Thu, 28 Mar 2024 11:10:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprP7-0007YU-Rt
 for grub-devel@gnu.org; Thu, 28 Mar 2024 11:10:57 -0400
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprP6-0002Yq-8w
 for grub-devel@gnu.org; Thu, 28 Mar 2024 11:10:57 -0400
Received: by mail-qt1-x831.google.com with SMTP id
 d75a77b69052e-43107ccd7b9so5576931cf.3
 for <grub-devel@gnu.org>; Thu, 28 Mar 2024 08:10:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1711638654; x=1712243454; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=eq3AT7pXj0vQG5qtRB/nBOWtX8ZshbTnUcp8uTcSupQ=;
 b=Ohk4PE3ohH8YQtX612gVIbe3BmUxaBF3DMkA/B4T/KbioIoKceqLz8q4KVOg373HIr
 zpz3xAKw7/oIvIGy/0Tyb5qD0PT+BqF10WrroQ/IoWZf66GSwGIL39GTBABRB0EWl5wD
 F3Z5+se+5xhru4ResyyacgSYkMtIlREs8nom0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1711638654; x=1712243454;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=eq3AT7pXj0vQG5qtRB/nBOWtX8ZshbTnUcp8uTcSupQ=;
 b=XBCB/wpQgOmN/PfHl42J0nD+O33RyT6zh26OGlg4Pas7fsTF+x7WoMlohmBggg81UC
 eSTEIyVseXUXCelzPmmpQMey5ZdYTBiUSJ2Yam18LJ4CPhMh35/8qTGRhoRPy+biT1UJ
 sm81DAQCPB5rOn2V+BZEEWW1vcGig0vxFECuVuadO+SVsSFaZJsOA0KY6OCsfF52pR5U
 QIEm8OgJrOVQJEZAXkf7RDlG+WwkUMCjjoBfXxt1ohXxwZbtHPf0uBtU2ZyfH3PQNBxH
 5C63xkGdCuIaLquHd8sZIlkcM7C1R59m17IJ/oMYlhVv7I2p8nYOTOx8rERMg+ZeMaI5
 qcIw==
X-Gm-Message-State: AOJu0YyCS17wvMrImb6na02jBsmUyrvHMgMMmQS3BfUh8P7oHiBA06BH
 mHOdTwkdkwFZJQGvMvxPx58BtEes/R/bnZwdFXsnlb30oQbQQoAoEzfJ7FtzwZ5q8XZmCTNhH15
 Oeg==
X-Google-Smtp-Source: AGHT+IFRiKrVvRemL8kfvC3qN4N8Lcc7JSK3BFibtolaMcbVYPlf+yQnlL6cYNo2NBNzseeKPq4+1w==
X-Received: by 2002:a05:622a:194:b0:432:b960:b10 with SMTP id
 s20-20020a05622a019400b00432b9600b10mr1205534qtw.60.1711638654610; 
 Thu, 28 Mar 2024 08:10:54 -0700 (PDT)
Received: from rossla-lxenia.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 cr7-20020a05622a428700b004313f54aaa9sm696300qtb.5.2024.03.28.08.10.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 28 Mar 2024 08:10:54 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v2 1/3] multiboot2: Add support for the PE binary type
Date: Thu, 28 Mar 2024 15:13:00 +0000
Message-ID: <20240328151302.1451158-2-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20240328151302.1451158-1-ross.lagerwall@citrix.com>
References: <20240328151302.1451158-1-ross.lagerwall@citrix.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-qt1-x831.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.08,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, xen-devel@lists.xenproject.org,
 Daniel Kiper <daniel.kiper@oracle.com>, Daniel Kiper <dkiper@net-space.pl>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@citrix.com>,
 Jan Beulich <jbeulich@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q3VycmVudGx5LCBtdWx0aWJvb3QyLWNvbXBhdGlibGUgYm9vdGxvYWRlcnMgY2FuIGxvYWQgRUxG
IGJpbmFyaWVzIGFuZAphLm91dCBiaW5hcmllcy4gVGhlIHByZXNlbmNlIG9mIHRoZSBhZGRyZXNz
IGhlYWRlciB0YWcgZGV0ZXJtaW5lcwpob3cgdGhlIGJvb3Rsb2FkZXIgdHJpZXMgdG8gaW50ZXJw
cmV0IHRoZSBiaW5hcnkgKGEub3V0IGlmIHRoZSBhZGRyZXNzCnRhZyBpcyBwcmVzZW50IGVsc2Ug
RUxGKS4KCkluIGFkZGl0aW9uIHRvIHRoZSBleGlzdGluZyBhZGRyZXNzIGFuZCBFTEYgbG9hZCB0
eXBlcywgc3BlY2lmeSB0aGF0CmJvb3QgbG9hZGVycyBtYXkgb3B0aW9uYWxseSBzdXBwb3J0IFBF
IGJpbmFyaWVzIGFzIHdlbGwuIFRoaXMgbmV3IHR5cGUKaXMgYSB1c2VmdWwgYWRkaXRpb24gc2lu
Y2UgUEUgYmluYXJpZXMgY2FuIGJlIHNpZ25lZCBhbmQgdmVyaWZpZWQgKGkuZS4KdXNlZCB3aXRo
IFNlY3VyZSBCb290KS4gQm9vdCBsb2FkZXJzIGNhbiBkaXN0aW5ndWlzaCBiZXR3ZWVuIEVMRiBh
bmQgUEUKYmluYXJpZXMgdXNpbmcgbWFnaWMgbnVtYmVycyBzaW5jZSBpdCBpcyBub3QgcG9zc2li
bGUgZm9yIGEgYmluYXJ5IHRvIGJlCmJvdGggYW4gRUxGIGFuZCBQRSBiaW5hcnkgYXQgdGhlIHNh
bWUgdGltZS4KClNpZ25lZC1vZmYtYnk6IFJvc3MgTGFnZXJ3YWxsIDxyb3NzLmxhZ2Vyd2FsbEBj
aXRyaXguY29tPgotLS0KIGRvYy9tdWx0aWJvb3QudGV4aSB8IDE5ICsrKysrKysrKysrLS0tLS0t
LS0KIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2RvYy9tdWx0aWJvb3QudGV4aSBiL2RvYy9tdWx0aWJvb3QudGV4aQppbmRleCBk
ZjhhMGQwNTZlNzYuLmQyNmMzNWI1NGNkNCAxMDA2NDQKLS0tIGEvZG9jL211bHRpYm9vdC50ZXhp
CisrKyBiL2RvYy9tdWx0aWJvb3QudGV4aQpAQCAtNTEwLDEyICs1MTAsMTUgQEAgYXNzdW1lcyB0
aGF0IG5vIGJzcyBzZWdtZW50IGlzIHByZXNlbnQuCiBAZW5kIHRhYmxlCiAKIE5vdGU6IFRoaXMg
aW5mb3JtYXRpb24gZG9lcyBub3QgbmVlZCB0byBiZSBwcm92aWRlZCBpZiB0aGUga2VybmVsIGlt
YWdlCi1pcyBpbiBAc2N7ZWxmfSBmb3JtYXQsIGJ1dCBpdCBtdXN0IGJlIHByb3ZpZGVkIGlmIHRo
ZSBpbWFnZSBpcyBpbiBhLm91dAotZm9ybWF0IG9yIGluIHNvbWUgb3RoZXIgZm9ybWF0LiBXaGVu
IHRoZSBhZGRyZXNzIHRhZyBpcyBwcmVzZW50IGl0IG11c3QKLWJlIHVzZWQgaW4gb3JkZXIgdG8g
bG9hZCB0aGUgaW1hZ2UsIHJlZ2FyZGxlc3Mgb2Ygd2hldGhlciBhbiBAc2N7ZWxmfQotaGVhZGVy
IGlzIGFsc28gcHJlc2VudC4gQ29tcGxpYW50IGJvb3QgbG9hZGVycyBtdXN0IGJlIGFibGUgdG8g
bG9hZAotaW1hZ2VzIHRoYXQgYXJlIGVpdGhlciBpbiBAc2N7ZWxmfSBmb3JtYXQgb3IgY29udGFp
biB0aGUgYWRkcmVzcyB0YWcKLWVtYmVkZGVkIGluIHRoZSBNdWx0aWJvb3QyIGhlYWRlci4KK2lz
IGluIEBzY3tlbGZ9IG9yIEBzY3tQRX0gZm9ybWF0LCBidXQgaXQgbXVzdCBiZSBwcm92aWRlZCBp
ZiB0aGUgaW1hZ2UKK2lzIGluIGEub3V0IGZvcm1hdCBvciBpbiBzb21lIG90aGVyIGZvcm1hdC4g
V2hlbiB0aGUgYWRkcmVzcyB0YWcgaXMKK3ByZXNlbnQgaXQgbXVzdCBiZSB1c2VkIGluIG9yZGVy
IHRvIGxvYWQgdGhlIGltYWdlLCByZWdhcmRsZXNzIG9mCit3aGV0aGVyIGFuIEBzY3tlbGZ9IG9y
IEBzY3tQRX0gaGVhZGVyIGlzIGFsc28gcHJlc2VudC4gQ29tcGxpYW50IGJvb3QKK2xvYWRlcnMg
bXVzdCBiZSBhYmxlIHRvIGxvYWQgaW1hZ2VzIHRoYXQgYXJlIGVpdGhlciBpbiBAc2N7ZWxmfSBm
b3JtYXQKK29yIGNvbnRhaW4gdGhlIGFkZHJlc3MgdGFnIGVtYmVkZGVkIGluIHRoZSBNdWx0aWJv
b3QyIGhlYWRlci4gQ29tcGxpYW50Citib290IGxvYWRlcnMgbWF5IG9wdGlvbmFsbHkgc3VwcG9y
dCBsb2FkaW5nIGltYWdlcyBpbiBAc2N7UEV9IGZvcm1hdC4KK1doZW4gdGhlIGFkZHJlc3MgdGFn
IGlzIG5vdCBwcmVzZW50LCB0aGUgYm9vdCBsb2FkZXIgc2hvdWxkIHVzZSBtYWdpYworbnVtYmVy
cyB0byBpZGVudGlmeSB0aGUgdHlwZSBvZiB0aGUgaW1hZ2UgdG8gZGV0ZXJtaW5lIGhvdyB0byBs
b2FkIGl0LgogCiBAc3Vic2VjdGlvbiBUaGUgZW50cnkgYWRkcmVzcyB0YWcgb2YgTXVsdGlib290
MiBoZWFkZXIKIApAQCAtNTY1LDcgKzU2OCw3IEBAIHN0YXJ0IHJ1bm5pbmcgRUZJIGkzODYgY29t
cGF0aWJsZSBvcGVyYXRpbmcgc3lzdGVtIGNvZGUuCiAKIFRoaXMgdGFnIGlzIHRha2VuIGludG8g
YWNjb3VudCBvbmx5IG9uIEVGSSBpMzg2IHBsYXRmb3Jtcwogd2hlbiBNdWx0aWJvb3QyIGltYWdl
IGhlYWRlciBjb250YWlucyBFRkkgYm9vdCBzZXJ2aWNlcyB0YWcuCi1UaGVuIGVudHJ5IHBvaW50
IHNwZWNpZmllZCBpbiBFTEYgaGVhZGVyIGFuZCB0aGUgZW50cnkgYWRkcmVzcworVGhlbiBlbnRy
eSBwb2ludCBzcGVjaWZpZWQgaW4gRUxGIG9yIFBFIGhlYWRlciBhbmQgdGhlIGVudHJ5IGFkZHJl
c3MKIHRhZyBvZiBNdWx0aWJvb3QyIGhlYWRlciBhcmUgaWdub3JlZC4KIAogQHN1YnNlY3Rpb24g
RUZJIGFtZDY0IGVudHJ5IGFkZHJlc3MgdGFnIG9mIE11bHRpYm9vdDIgaGVhZGVyCkBAIC01OTcs
NyArNjAwLDcgQEAgc3RhcnQgcnVubmluZyBFRkkgYW1kNjQgY29tcGF0aWJsZSBvcGVyYXRpbmcg
c3lzdGVtIGNvZGUuCiAKIFRoaXMgdGFnIGlzIHRha2VuIGludG8gYWNjb3VudCBvbmx5IG9uIEVG
SSBhbWQ2NCBwbGF0Zm9ybXMKIHdoZW4gTXVsdGlib290MiBpbWFnZSBoZWFkZXIgY29udGFpbnMg
RUZJIGJvb3Qgc2VydmljZXMgdGFnLgotVGhlbiBlbnRyeSBwb2ludCBzcGVjaWZpZWQgaW4gRUxG
IGhlYWRlciBhbmQgdGhlIGVudHJ5IGFkZHJlc3MKK1RoZW4gZW50cnkgcG9pbnQgc3BlY2lmaWVk
IGluIEVMRiBvciBQRSBoZWFkZXIgYW5kIHRoZSBlbnRyeSBhZGRyZXNzCiB0YWcgb2YgTXVsdGli
b290MiBoZWFkZXIgYXJlIGlnbm9yZWQuCiAKIEBub2RlIENvbnNvbGUgaGVhZGVyIHRhZ3MKLS0g
CjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
