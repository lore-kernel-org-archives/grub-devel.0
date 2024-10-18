Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 803A1D2FFF5
	for <grub-devel@archiver.kernel.org>; Fri, 18 Oct 2024 11:49:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1lTG-00056l-1f; Fri, 18 Oct 2024 07:48:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1t1lTC-00056B-Iu
 for grub-devel@gnu.org; Fri, 18 Oct 2024 07:48:40 -0400
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1t1lTA-0000za-H7
 for grub-devel@gnu.org; Fri, 18 Oct 2024 07:48:38 -0400
Received: by mail-wm1-x341.google.com with SMTP id
 5b1f17b1804b1-431137d12a5so20497835e9.1
 for <grub-devel@gnu.org>; Fri, 18 Oct 2024 04:48:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1729252113; x=1729856913; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=Xu5T+Aqc3lii4qcyKOXZ7K0Hp1mC3VvdKrUNnkJ/Rzc=;
 b=AENyJz9BpiK4MI8P9NaRRS19ivgui14hATmvH8M4CXU3AL/8VYW1McPk0/miiWvMup
 AxI+FNo+GdVX0rmz7WfmUJXAUVhBNJkE3nC9NGlD5GxYdyEIe+zTjlmGAivivr85FGnh
 9unSajr3a3gnv8BN1wbcI1e2zuhS/wia5PgUUEPy17pThcVe66B1bfYcVEVdWXhpKQM+
 a2sEPxcXTTxoffBmjWdS84syiFwGp3HwQDyOBnFJkmdV0Ord9VKyyLorcosKA+bWkRiZ
 6K+xEw/CGxJ4sU2MN9bU0yFxU7QO1PQTPm+TjPnYV5oyvUCN5MhIVOCjpW3uefbiaryc
 JkxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729252113; x=1729856913;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Xu5T+Aqc3lii4qcyKOXZ7K0Hp1mC3VvdKrUNnkJ/Rzc=;
 b=bPxnnU4SvuxOGu9cIShTAyS8/aeg+i/1nD34E9soJT8beCNxbCSEYVrNqIEpAD708F
 yxEW3JmAHDCM8/oEsgOFIodFf0zV0bP0QXQTRXuppTKu/XTcYTH8WswHabNHM4zMxoI4
 ZVTifAGPRFmAmlS/pMiqFV65A+jJzQcurwOJZa3c82EEgruN6BP+e/NfxXp0+lK035pV
 M+XCHqH73zmzVHnPNVyf6FlNSCO73sOdb6BSaa7VeijiMpDDBcwPEpJPUkatK1eY+aju
 Ke+iCpNK05dRJRxw5h5TIvXR8bdKpWFc79N9K2EhiXLSSGNEt5sJOGTRn1uou+kq+uVx
 BocQ==
X-Gm-Message-State: AOJu0YwgqxPy62WbgV+F+BKBN+atpQdN6gRJrU7YR7pMS7IGXKIelV9J
 LEUBH+MWON24zs1MntfLtDaxLcDWoU31WdSBfEAjuNWpOYOLWmM4JxKWED5ZEnQ=
X-Google-Smtp-Source: AGHT+IHLZ5ui7wNoZtA7tXwZBjLFVNuwP/uvecraLOg2VRisS/JVRSgw3i7/+OWQRmBgBVUv2GJQHQ==
X-Received: by 2002:a05:600c:8718:b0:42c:b9c7:f54b with SMTP id
 5b1f17b1804b1-4316163b9c5mr20005425e9.16.1729252111398; 
 Fri, 18 Oct 2024 04:48:31 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b42b-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b42b:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37ecf133885sm1740932f8f.108.2024.10.18.04.48.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Oct 2024 04:48:31 -0700 (PDT)
Date: Fri, 18 Oct 2024 19:48:24 +0800
To: zhangqiumiao <zhangqiumiao1@huawei.com>
Subject: Re: [PATCH] efinet: Skip virtual VLAN devices during card enumeration
Message-ID: <c6kleencenomz7n5kptovvoqgq3nqosp3cr4ka2xzqnjf6qf4b@gere45ffn3ms>
References: <233d567325794050a83aa7143c6ef221@huawei.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <233d567325794050a83aa7143c6ef221@huawei.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::341;
 envelope-from=mchang@suse.com; helo=mail-wm1-x341.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 "daniel.kiper@oracle.com" <daniel.kiper@oracle.com>, "Fengtao \(fengtao,
 Euler\)" <fengtao40@huawei.com>, "Yanan \(Euler\)" <yanan@huawei.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBPY3QgMTgsIDIwMjQgYXQgMDg6MDg6MjhBTSBHTVQsIHpoYW5ncWl1bWlhbyB3cm90
ZToKPiA+IE9uIFRodSwgT2N0IDAzLCAyMDI0IGF0IDAzOjIzOjE1UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPj4gU2ltaWxhciB0byB0aGUgZml4IGluIGNv
bW1pdCAiYzUyYWU0MDU3IGVmaW5ldDogc2tpcCB2aXJ0dWFsIElQdjQgYW5kCj4gPj4gSVB2NiBk
ZXZpY2VzIGR1cmluZyBjYXJkIGVudW1lcmF0aW9uIiwgdGhlIFVFRkkgUFhFIGRyaXZlciBjcmVh
dGVzCj4gPj4gYWRkaXRpb25hbCBWTEFOIGNoaWxkIGRldmljZXMgd2hlbiBhIFZMQU4gSUQgaXMg
Y29uZmlndXJlZCBvbiBhIG5ldHdvcmsKPiA+PiBpbnRlcmZhY2UgYXNzb2NpYXRlZCB3aXRoIGEg
cGh5c2ljYWwgTklDLiBUaGVzZSB2aXJ0dWFsIFZMQU4gZGV2aWNlcwo+ID4+IG11c3QgYmUgc2tp
cHBlZCBkdXJpbmcgY2FyZCBlbnVtZXJhdGlvbiB0byBlbnN1cmUgdGhhdCB0aGUgc3Vic2VxdWVu
dAo+ID4+IFNOUCBleGNsdXNpdmUgb3BlbiBvcGVyYXRpb24gdGFyZ2V0cyB0aGUgY29ycmVjdCBw
aHlzaWNhbCBjYXJkCj4gPj4gaW5zdGFuY2VzLCBvdGhlcndpc2UgcGFja2V0IHRyYW5zZmVyIHdv
dWxkIGZhaWwuCj4gPj4KPiA+PiBFeGFtcGxlIGRldmljZSBwYXRoIHdpdGggVkxBTiBub2RlczoK
PiA+Pgo+ID4+IC9NQUMoMTIzNDU2Nzg5QUJDLDB4MSkvVmxhbigyMCkvSVB2NCgwLjAuMC4wLDB4
MCxESENQLDAuMC4wLjAsMC4wLjAuMCwwLjAuMC4wKQo+ID4+Cj4gPj4gU2lnbmVkLU9mZi1ieTog
TWljaGFlbCBDaGFuZyA8bWNoLi4uQHN1c2UuY29tPgo+ID4KPiA+IFJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raS4uLkBvcmFjbGUuY29tPgo+ID4KPiA+IERhbmllbAo+IAo+IEkg
c3VibWl0dGVkIGFsbW9zdCB0aGUgc2FtZSBwYXRjaCBpbiBBdWd1c3QgdGhpcyB5ZWFyLCBtb3Jl
IHRoYW4gYSBtb250aCBlYXJsaWVyIHRoYW4gTWljaGFlbCBDaGFuZydzIHBhdGNoLiBXaHkgZGlk
IHRoZSBjb21tdW5pdHkgaWdub3JlIG15IHBhdGNoIGFuZCBhY2NlcHQgaGlzIHBhdGNoIGluc3Rl
YWQ/CgpIaSB6aGFuZ3FpdW1pYW8sCgpJIGRvbid0IHRoaW5rIGl0IHdhcyBpbnRlbnRpb25hbC4g
VGhlcmUgd2VyZSB0aW1lcyBteSBwYXRjaCB3YXMKb3Zlcmxvb2tlZCBhcyB3ZWxsLiBXaXRoIHRo
ZSBtYWlsaW5nIGxpc3QgY29uc3RhbnRseSBmbG9vZGVkIHdpdGggbmV3CnBhdGNoZXMgZXZlcnkg
ZGF5LCBpdCdzIHBvc3NpYmxlIHRoYXQgaXQgc2ltcGx5IGdvdCBidXJpZWQgYW5kIHdlbnQKdW5u
b3RpY2VkLiBJbiBzdWNoIGNhc2VzLCByZXNlbmRpbmcgdGhlIHBhdGNoIG1pZ2h0IGhlbHAgcmVt
aW5kIHRoZQptYWludGFpbmVyLgoKPiAKPiBUaGUgcGF0Y2ggSSBzdWJtaXR0ZWQgaW4gQXVndXN0
Ogo+IGh0dHBzOi8vd3d3Lm1haWwtYXJjaGl2ZS5jb20vZ3J1Yi1kZXZlbEBnbnUub3JnL21zZzM4
ODYwLmh0bWwKClVuZm9ydHVuYXRlbHkgSSBvdmVybG9va2VkIHlvdXJzIGZpeCBpbiB0aGUgbWFp
bGluZyBsaXN0IGFzIHdlbGwgd2hlbgp0cnlpbmcgdG8gc29sdmVkIHRoZSByZXBvcnRlZCBpc3N1
ZSAoYW5kIGNvaW5jaWRlbnRseSB0aGF0IHdhcyByZXBvcnRlZApvbiBhIGh1YXdlaSBzeXN0ZW0g
dG9vKS4KCkFueXdheSwgTGV0J3MgcGluZyBEYW5pZWwgaWYgaGUgY2FuIGhlbHAgdG8gZHJvcCBt
aW5lIGFuZCBjb21taXQgeW91cnMuCgpIaSBEYW5pZWwsCgpDb3VsZCB5b3UgcGxlYXNlIGhlbHAg
b24gdGhhdCA/IAoKVGhhbmtzLApNaWNoYWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
