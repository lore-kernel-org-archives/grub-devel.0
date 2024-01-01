Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3E406C3DA6E
	for <grub-devel@archiver.kernel.org>; Mon,  1 Jan 2024 03:19:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rK8pG-0007za-TR; Sun, 31 Dec 2023 22:18:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rK8p7-0007zI-U3
 for grub-devel@gnu.org; Sun, 31 Dec 2023 22:18:43 -0500
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rK8p6-0002PO-2S
 for grub-devel@gnu.org; Sun, 31 Dec 2023 22:18:41 -0500
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-a27e824d65aso105524466b.1
 for <grub-devel@gnu.org>; Sun, 31 Dec 2023 19:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1704079117;
 x=1704683917; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=zS9NT+x0zcZxpM7xotN/2gpONonQcPQ/9eRtE8dM1bY=;
 b=YSYkiWx/nG05zgcL0RhEAjcX7xxiiaU7G3g5YZOYlE4NwwLF0YmhEMwwPohCdXngSd
 Ii9+stEGnp8FLnHCGFuHcK4MWxk1D1LgPvIemZTz1Nw0tb8+F2DpJvP4SnAss3kBSXf5
 K+o0VRShVYc2PjviMn8o2OQx+DQUi375FQvqt1k7lGH/pgi/5c4muxACHRSGJFNly5mh
 Xte3usMSnpwKVEhtj5rf/5lrrNzztqdje6i2mEnOzj+lAV0FAJum2F5ohYMD/vdmo0YY
 oldmv9AbG/x9j2HgDysJXkroekL62DU6hb0kNSxjfRN2cdhHfndSzeJ+FMrFYNzQilel
 j+ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1704079117; x=1704683917;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=zS9NT+x0zcZxpM7xotN/2gpONonQcPQ/9eRtE8dM1bY=;
 b=KL1n5G3jZqyyQC8+SI1P31zD7Ck7Ivn/UxXMoNbB+VcBBN3XEE9yIhbRrk0CDde+yq
 1J+ZRuFJhc9UIxP1iKb1JQwyZPvrzAPsJYiq9INHZAxrwp+QiMlxeduiAinmta2IvMqu
 Q+W49yluLqJR+DzyRCZ5JMIOWcGbulaatG+E+g8BHxmUp6bDRUgbXtl4Fb8CvrJR0LJV
 farN2TYcx5yk/yKlTeCI0O7gIbhhc3RsGrQTrvtgI+sFJ2XLT/ChVCFMVd+zYNEBbehB
 lltBy9iMoMAOdDI/DV+EI1n0mjuGi9hfEjD+Qsf1JOuqiNfjIBYEH8RBk6MHrawMH102
 bdHA==
X-Gm-Message-State: AOJu0Yxivj2Jy2CDxiTJXdGKhlFIhWgg5LFujo8o70bS3D1G1Gg756Me
 wCcHWGUKlLlBP7anHdKjJOQTqkUFEwWt
X-Google-Smtp-Source: AGHT+IEJbgpr4vQTjuwSyWr64C1ZZfdK9vHfcublUc3OHJeTcz8nx0EJa3FMpYsjdEpznaEXx8JRzw==
X-Received: by 2002:a17:906:6047:b0:a26:aaa1:4ff1 with SMTP id
 p7-20020a170906604700b00a26aaa14ff1mr14139422ejj.13.1704079117566; 
 Sun, 31 Dec 2023 19:18:37 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 n11-20020a17090673cb00b00a268002274csm2902223ejl.52.2023.12.31.19.18.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 31 Dec 2023 19:18:37 -0800 (PST)
Date: Sun, 31 Dec 2023 21:18:26 -0600
From: Glenn Washburn <development@efficientek.com>
To: Dave Pickens <drummer@pobox.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Ard Biesheuvel
 <ardb+git@google.com>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: Severe bug in grub-2.12-for-windows
Message-ID: <20231231211826.34fc5126@crass-HP-ZBook-15-G2>
In-Reply-To: <92ef2aea-3848-4e64-94dd-a668bd99c2e5@pobox.com>
References: <92ef2aea-3848-4e64-94dd-a668bd99c2e5@pobox.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=development@efficientek.com; helo=mail-ej1-x62f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gU3VuLCAzMSBEZWMgMjAyMyAxMzoxMDo0NyAtMDUwMApEYXZlIFBpY2tlbnMgPGRydW1tZXJA
cG9ib3guY29tPiB3cm90ZToKCj4gSGksCj4gCj4gSSBhbSB0aGUgYXV0aG9yIG9mIEdydWIyV2lu
Lgo+IAo+IEluIG9yZGVyIHRvIGdlbmVyYXRlIGtlcm5lbHMgZnJvbSBhIFdpbmRvd3MgZW52aXJv
bm1lbnQsIEkgcmVseSBoZWF2aWx5IG9uIHRoZSBXaW5kb3dzIHZlcnNpb24gKGdydWItMi4xMi1m
b3Itd2luZG93cykKPiAKPiBJbiB0ZXN0aW5nLCBJIGhhdmUgZGlzY292ZXJlZCB0aGF0IHRoZSBF
RkkgNjQgYml0IGtlcm5lbCBnZW5lcmF0ZWQgYnkgdGhlIGdydWItbWtpbWFnZS5leGUgbW9kdWxl
IHdpbGwgbm90IGJvb3QuCj4gVGhlIEVGSSAzMiBiaXQgYW5kIG5vbiBFRkkgaTM4Ni1wYyBrZXJu
ZWxzIHdvcmsgd2VsbCBhbmQgYm9vdCB3aXRoIG5vIHByb2JsZW0uCj4gCj4gSSBoYXZlIHN1Ym1p
dHRlZCBidWcgcmVwb3J0ICM2NTA3MiB3aXRoIGRldGFpbHMsIGEgc2NyZWVuc2hvdCBhbmQgdGhl
IHNjcmlwdCB1c2VkIHRvIGdlbmVyYXRlIHRoZSBrZXJuZWxzLgo+IFRoZSB0ZXh0IG9mIHRoZSBi
dWcgcmVwb3J0IGlzIHNob3duIGJlbG93Lgo+IAo+IEFueSBoZWxwIGZyb20geW91IHdvdWxkIGJl
IGdyZWF0bHkgYXBwcmVjaWF0ZWQgYXMgSSB3b3VsZCBsaWtlIHRvIGluY2x1ZGUgdGhlIDIuMTIg
a2VybmVscyBpbiBteSBzb2Z0d2FyZSBzb29uLgo+IAo+IE1hbnkgdGhhbmtzLAo+IAo+IERhdmUg
UGlja2Vucwo+IAo+IAo+ICoqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioq
KioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioqKioKPiAK
PiAKPiBJIGFtIHRlc3RpbmcgdGhlIG5ld2x5IHJlbGVhc2VkIHZlcnNpb24gMi4xMi4KPiAKPiBV
c2luZyBncnViLW1raW1hZ2UuZXhlIHRvIGNyZWF0ZSBhIGJvb3RhYmxlIDY0IGJpdCBFRkkga2Vy
bmVsLgo+IAo+IFdoZW4gdGhlIGtlcm5lbCBpcyBsb2FkZWQgYXQgYm9vdCB0aW1lIGl0IGdpdmVz
IG1lc3NhZ2UKPiAKPiBzeW1ib2wgJ19zdGFja19jaGtfZ3VhcmQnIG5vdCBmb3VuZAoKSSBzZWUg
aW4geW91ciBvdXRwdXQgdGhhdCBncnViLW1raW1hZ2UuZXhlIGlzIHJlbG9jYXRpbmcgdGhlIHN5
bWJvbAoiX3N0YWNrX2Noa19ndWFyZCIsIGJ1dCBJJ20gbm90IHN1cmUgd2h5LiBHUlVCIHVzZXMg
YSBzaW1pbGFybHkgbmFtZWQKc3ltYm9sIHRoYXQgaGFzIHR3byB1bmRlcnNjb3JlcyBpbiBmcm9u
dCwgbm90IG9uZS4gU28gSSdtIGd1ZXNzaW5nIHRoYXQKc29tZXRoaW5nIGlzIGVhdGluZyB0aGUg
Zmlyc3QgdW5kZXJzY29yZSwgcHJvYmFibHkgaW4gc29tZSBuYW1lCm1hbmdsaW5nIHRoYXQgb25s
eSBoYXBwZW5zIG9uIFdpbmRvd3MuIEkgc2VlIHRoYXQgdGhlcmUgYXJlIG90aGVyCmRvdWJsZSB1
bmRlcnNjb3JlIHN5bWJvbHMgdGhhdCBzaG93dXAgd2l0aCBvbmUgdW5kZXJzY29yZS4gSSB3b25k
ZXIgaWYKdGhpcyBoYXMgdG8gZG8gd2l0aCB0aGUgY29tcGlsZXIgdXNlZCB0byBidWlsZCB0aGUg
a2VybmVsLmltZy4KCkRhbmllbCBob3cgaXMgdGhhdCBleGVjdXRhYmxlIGJ1aWx0PyBDb21waWxp
bmcgb24gV2luZG93cyBvciBjcm9zcwpjb21waWxpbmc/IFdoYXQgY29tcGlsZXIgaXMgdXNlZD8K
CkkgZG9uJ3QgZGV2ZWxvcCBvbiBXaW5kb3dzIHNvIEkgZG9uJ3Qga25vdyBob3cgbXVjaCBtb3Jl
IGhlbHAgSSdsbCBiZQpoZXJlLgoKPiAKPiBTZWUgdGhlIGF0dGFjaGVkIHNjcmVlbnNob3QuCj4g
VGhlbiB0aGUga2VybmVsIGFib3J0cy4KPiAKPiBJIHdhcyBleHRyZW1lbHkgY2FyZWZ1bCB3aGVu
IGdlbmVyYXRpbmcgdGhlIGtlcm5lbCB0byBlbnN1cmUgdGhhdCB0aGUgbWF0Y2hpbmcgbGlicmFy
aWVzIHdlcmUgdXNlZCBieSB0aGUgZ3J1Yi1ta2ltYWdlIGNvbW1hbmQuCj4gVGhlIGxpYnJhcmll
cyBhbmQgY29tbWFuZCBhcmUgYWxsIGluIHRoZSBzYW1lIGRpcmVjdG9yeSwgc28gaXQgaXMgdmVy
eSB1bmxpa2VseSB0aGF0IGEgbWlzbWF0Y2ggb2NjdXJyZWQuCj4gCj4gVGhpcyBidWcgcmVuZGVy
cyBncnViLTIuMTItZm9yLXdpbmRvd3MgdXNlbGVzcy4KPiBUaGUga2VybmVsIHdpbGwgbm90IGJv
b3QuCj4gCj4gSSBoYXZlIGFsc28gYXR0YWNoZWQgdGhlIFdpbmRvd3MgLmJhdCBzY3JpcHQgSSB1
c2VkIHRvIGdlbmVyYXRlIHRoZSBrZXJuZWxzLgo+IAo+IE5vdGU6IFRoZSAzMiBiaXQgaTM4Ni1l
ZmkgYW5kIG5vbiBFRkkgaTM4Ni1wYyBrZXJuZWxzIHdvcmsgZmluZS4KPiBUaGUgcHJvYmxlbSBp
cyBzdHJpY3RseSB3aXRoIHRoZSA2NCBiaXQgeDg2XzY0LWVmaSBrZXJuZWwuCgpUaGlzIEkgZmlu
ZCBzdXJwcmlzaW5nLgoKR2xlbm4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
