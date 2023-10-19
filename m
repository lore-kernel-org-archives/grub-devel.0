Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 850A3CDB465
	for <grub-devel@archiver.kernel.org>; Thu, 19 Oct 2023 11:50:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qtRXf-0002MS-MP; Thu, 19 Oct 2023 07:50:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qtRXe-0002MH-0M
 for grub-devel@gnu.org; Thu, 19 Oct 2023 07:50:18 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qtRXc-00052p-9w
 for grub-devel@gnu.org; Thu, 19 Oct 2023 07:50:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1697716215;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XjBv5wEPqEAhWi+BmBk3GQEKzmGpAmCmW1eVSLOarYw=;
 b=RRBJxLzcdrRpPbiVNxtgL1g1cwwHXtCeADWiRBY4RJUFY26QMmW6TjqGUn4/ic2Zy1r5Ng
 Vmg/DY1oDVwWNzC2qNPP7tjyhokaXwRpRDaIhJF3VYBl1WpoEgl6BCOmv5Gh1Aeqghp678
 C41DoI/kEOBhL7K2CQHetCIJCmZiVqM=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-463-szPh6bk_PeKE25LguVCnVQ-1; Thu, 19 Oct 2023 07:50:13 -0400
X-MC-Unique: szPh6bk_PeKE25LguVCnVQ-1
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-2c5161838d8so51167611fa.1
 for <grub-devel@gnu.org>; Thu, 19 Oct 2023 04:50:13 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1697716212; x=1698321012;
 h=content-transfer-encoding:to:subject:message-id:date:user-agent
 :from:references:in-reply-to:mime-version:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=XjBv5wEPqEAhWi+BmBk3GQEKzmGpAmCmW1eVSLOarYw=;
 b=nrFyY97adJ2LNgZlqXiKA7RdvJ6dYKB4NkuF27IsODXd9T3DPL0UVtn8uWA1F43AEO
 b15Nvr4WKmb3Xjjjn6518o0eHvD6k5GpMyfgklE75a9vvDqRyqo4i28050r/ftbYAaEK
 LOajnTk/omzHvj7EIOqwhm4MnPIOWW7ZBEHEGU509xqMeBhQDWrTQhJ+9aXRfSBEIRXR
 Nl2N7rnjgKIuskwYHiy6y7nJbhrc+P/QPx3GSnYoYWFEOOG/yxOCZ3m4Ab5a1kwUcPg7
 yxCQuId73tjxOStQFNAHP22lg3Wlt0DRyrplLqH2ImAuaiK6dCTkKcin3EFlllYnYQk0
 gfGw==
X-Gm-Message-State: AOJu0YwDL56adzCHe2XjWMxSdyEEk2pXxDXxQAIzWakXsCUP52tHG0/C
 LeBalj2iA1AV4s4fHmUsrWtooT+HGosPZl9ti9hYh4nxVH+BuLD3Gu9p0hAs10hN0ABPU6NExUu
 SWHSR3Dv8vgL0QBXdbQw15DEKSguUiK/ZQ68=
X-Received: by 2002:a05:651c:221b:b0:2c0:cfa:a1a0 with SMTP id
 y27-20020a05651c221b00b002c00cfaa1a0mr1417157ljq.46.1697716211871; 
 Thu, 19 Oct 2023 04:50:11 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHFI6VyK6ulGvqOOcdEhEs+wwUs7a+Nk+7EHEHhUltKSJNnbVxmLnNlKiuxFDhH/X1ExDRccIoOW/sH2H0qheo=
X-Received: by 2002:a05:651c:221b:b0:2c0:cfa:a1a0 with SMTP id
 y27-20020a05651c221b00b002c00cfaa1a0mr1417148ljq.46.1697716211532; Thu, 19
 Oct 2023 04:50:11 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 19 Oct 2023 04:50:10 -0700
MIME-Version: 1.0
In-Reply-To: <176B18AB-FFA9-4CA0-BA67-CC69957BC7F5@axtens.net>
References: <CA+bRGFqEZ8hJzH58Yw4vSgmq+8kGXSpa3DF3nm1U6ow+sr3jQw@mail.gmail.com>
 <176B18AB-FFA9-4CA0-BA67-CC69957BC7F5@axtens.net>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Thu, 19 Oct 2023 04:50:10 -0700
Message-ID: <CA+bRGFpz3-CdTRB2XtJk4QCwSMeS5=W2adqqQjWUK94sPa66vg@mail.gmail.com>
Subject: Re: Module dependencies
To: Daniel Axtens <dja@axtens.net>,
 The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UXVvdGluZyBEYW5pZWwgQXh0ZW5zICgyMDIzLTEwLTA1IDA4OjA3OjQ3KQo+IChVbmxlc3MgYW55
dGhpbmcgaGFzIGNoYW5nZWQgZHJhbWF0aWNhbGx5IGluIHRoZSBsYXN0IHllYXI6KSBEZXBlbmRl
bmNpZXMgYXJlIGNhbGN1bGF0ZWQgYXV0b21hdGljYWxseSBvbiB0aGUgYmFzaXMgb2Ygc3ltYm9s
cyB0aGF0IHlvdSB1c2UgaW4geW91ciBtb2R1bGUuIElmIHlvdSBsb29rIGF0IGdlbm1vZGRlcC5h
d2sgYW5kIHdvcmsgb3V0IGZyb20gdGhlcmUgeW91IGNhbiBnZXQgYSBoYW5kbGUgb24gdGhlIHBy
b2Nlc3MuIElmIHlvdSBvbmx5IHVzZSBzeW1ib2xzIHByb3ZpZGVkIGJ5IHRoZSDigJhrZXJuZWzi
gJksIHRoZW4geW91IHdvbuKAmXQgaGF2ZSBhbnkgZGVwZW5kZW5jaWVzLgo+ClRoYW5rcyBmb3Ig
dGhlIGluZm8sIHRoYXQgbWFrZXMgc2Vuc2UuCgo+IElmIHlvdSBhcmUgd3JpdGluZyBhIG5ldyBt
b2R1bGUsIG1ha2Ugc3VyZSBpdOKAmXMgc3BlY2lmaWVkIGluIE1ha2VmaWxlLmNvcmUuZGVmIGFu
ZCB5b3XigJl2ZSByZWdlbmVyYXRlZCB0aGUgbmVjZXNzYXJ5IGZpbGVzLiAoRnJvbSBtZW1vcnkg
SSB1c2VkIHRvIG5lZWQgYSBmdWxsIGJvb3RzdHJhcCB0byBnZXQgY2hhbmdlcyB0byBwZXJjb2xh
dGUgdGhyb3VnaC4pCj4KPiBLaW5kIHJlZ2FyZHMsCj4gRGFuaWVsCgpUaGVyZSBpcyB0aGUgcHJv
YmxlbSB3aXRoIHRoZSBuZXcgYmxpIG1vZHVsZSwgdGhhdCBpdCByZXF1aXJlcyB0aGUKcGFydF9n
cHQgbW9kdWxlIHRvIGJlIGxvYWRlZCBiZWZvcmVoYW5kLCBidXQgdGhlIG1vZHVsZSBkZXBlbmRl
bmN5IGxpc3QKZm9yIGJsaSBpcyBlbXBsdHkgKHNlZSBtb2RkZXAubHN0KS4KClRoZSBwYXJ0X2dw
dCBtb2R1bGUgb25seSBleHBvcnRzIG9uZSBmdW5jdGlvbiwKZ3J1Yl9ncHRfcGFydGl0aW9uX21h
cF9pdGVyYXRlKCkuIFRoaXMgaXMgbm90IHVzZWQgaW4gdGhlIGJsaSBtb2R1bGUuCkhvd2V2ZXIs
IGlmIHBhcnRfZ3B0IGlzIG5vdCBsb2FkZWQgZ3J1YiBkb2VzIG5vdCBrbm93IGhvdyB0byB3b3Jr
IHdpdGgKZ3B0IGZvcm1hdHRlZCBkaXNrcyBhbmQgdGhlc2UgYXJlIG5vdCB2aXNpYmxlLgpUaGUg
YmxpIG1vZHVsZSB0aGVuIGNhbid0IHVzZSBncnViX2RldmljZV9vcGVuKCksIGdydWJfZGlza19v
cGVuKCksIGV0Yy4KdG8gZ2V0IHRoZSBwYXJ0aXRpb24gVVVJRCBvZiB0aGUgRVNQLgoKQWRkaW5n
IHRoaXMgZHVtbXkgY2FsbCB0byBibGkuYyBjYXVzZXMgcGFydF9ncHQgdG8gYXBwZWFyIGFzIGEK
ZGVwZW5kZW5jeToKICAodm9pZCkgZ3J1Yl9ncHRfcGFydGl0aW9uX21hcF9pdGVyYXRlIChOVUxM
LCBOVUxMLCBOVUxMKTsKClRoYW5rcywgSSB1bmRlcnN0YW5kIHRoZSBwcm9ibGVtIG5vdy4KCk9s
aXZlcgoKPiA+IE9uIDQgT2N0IDIwMjMsIGF0IDg6MzEgcG0sIE9saXZlciBTdGVmZmVuIDxvc3Rl
ZmZlbkByZWRoYXQuY29tPiB3cm90ZToKPiA+Cj4gPiBIaSwKPiA+Cj4gPiBJcyB0aGVyZSBhIHdh
eSB0byBzcGVjaWZ5IGRlcGVuZGVuY2llcyBmb3IgYSBtb2R1bGU/IEFzIGluIGEgbGlzdCBvZgo+
ID4gb3RoZXIgbW9kdWxlcyB0aGF0IG5lZWQgdG8gYmUgbG9hZGVkIGJlZm9yZT8KPiA+Cj4gPiBJ
IGZvdW5kIGEgbWFjcm8gbmFtZWQgR1JVQl9NT0RfREVQIGluIGRoLmgsIGJ1dCB3aGVuIEkgdXNl
IGl0IGluIHRoZQo+ID4gbW9kdWxlJ3MgLmMgZmlsZSBJIGdldCBlcnJvcnMgYWJvdXQgYSBtaXNz
aW5nIC5tb2RkZXBzIHNlY3Rpb24uIEl0IGFsc28KPiA+IGRvZXMgbm90IHNlZW0gdG8gYmUgaW4g
dXNlIGFueXdoZXJlLgo+ID4KPiA+IEhvdyBhcmUgZGVwZW5kZW5jaWVzIGhhbmRsZWQ/IEkgbG9v
a2VkIGF0IG1vZGRlcC5sc3QgYW5kIGl0IGRvZXMgbm90Cj4gPiBzaG93IGFueXRoaW5nIGxpc3Rl
ZCBmb3IgdGhlIG1vZHVsZSBJIGFtIHdvcmtpbmcgb24sIHdoaWxlIG90aGVyIG1vZHVsZXMKPiA+
IGhhdmUgYSBsaXN0IG9mIGRlcGVuZGVuY2llcy4gV2hhdCBhbSBJIG1pc3NpbmcgaGVyZT8KPiA+
Cj4gPiBUaGFua3MgYSBsb3QsCj4gPgo+ID4gT2xpdmVyCj4gPgo+ID4KPiA+IF9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gPiBHcnViLWRldmVsIG1haWxp
bmcgbGlzdAo+ID4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gPiBodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCj4KPgo+IF9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnVi
LWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCgotLQrwn46pT2xpdmVyIFN0ZWZmZW4gKGhlL2hpbSkgLSBTb2Z0d2FyZSBFbmdp
bmVlciwgVmlydHVhbGl6YXRpb24KUmVkIEhhdCBHbWJIIDxodHRwczovL3d3dy5yZWRoYXQuY29t
L2RlL2dsb2JhbC9kYWNoPiwKUmVnaXN0ZXJlZCBzZWF0OiBXZXJuZXItdm9uLVNpZW1lbnMtUmlu
ZyAxMiwgRC04NTYzMCBHcmFzYnJ1bm4sIEdlcm1hbnkKQ29tbWVyY2lhbCByZWdpc3RlcjogQW10
c2dlcmljaHQgTcO8bmNoZW4vTXVuaWNoLCBIUkIgMTUzMjQzLApNYW5hZ2luZyBEaXJlY3RvcnM6
IFJ5YW4gQmFybmhhcnQsIENoYXJsZXMgQ2FjaGVyYSwgTWljaGFlbCBPJ05laWxsLApBbXkgUm9z
cwoKRXZlcnlvbmUgaGFzIGRpZmZlcmVudCB3b3JraW5nIGhvdXJz4oCmIFBsZWFzZSBkbyBub3Qg
ZmVlbCBvYmxpZ2F0ZWQgdG8KcmVwbHkgb3V0c2lkZSBvZiB5b3VyIG5vcm1hbCB3b3JrIHNjaGVk
dWxlLgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
