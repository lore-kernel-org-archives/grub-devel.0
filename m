Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1DA07C41535
	for <grub-devel@archiver.kernel.org>; Tue, 19 Dec 2023 06:15:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rFTNa-0007eg-61; Tue, 19 Dec 2023 01:14:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rFTNX-0007eR-6j
 for grub-devel@gnu.org; Tue, 19 Dec 2023 01:14:55 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rFTNU-00082g-VN
 for grub-devel@gnu.org; Tue, 19 Dec 2023 01:14:54 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-33671384e50so496712f8f.0
 for <grub-devel@gnu.org>; Mon, 18 Dec 2023 22:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1702966491;
 x=1703571291; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=NzS1glb7tO0RHfsKA9js68UCu8Nz6Q2SYH/UBp7Xulc=;
 b=DaqpMvenLm85iRjNGBKxOe4yMX/LkHvIrT1DSCGYxaGmOJipsSfHX14jhLasGVvkD/
 cAZ6A58otruIUL8EC0extPrpouGhUT4nlnrUj6TNRw1qm6Q3z016jsq8jTifPOKM0DpC
 W1LzNyyw7z2wHYxrqqOFy58DQ5Z/akdh6kOTzUx6XGmTulclk2WfRdtkEfwTY79VUBhH
 T8is0kkPRetk+DLcimMa6ACcicj1jGV44wfoP84/+dV6yTB4YXGNs4bTpPgLvqqZeYMS
 yG8dt+kJSv8Igobfka2HvIF3iy4OUX9C+0Dv06uqgDaqS7JkF6S0fazI8bpo/+0Cfidh
 5f5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702966491; x=1703571291;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=NzS1glb7tO0RHfsKA9js68UCu8Nz6Q2SYH/UBp7Xulc=;
 b=n39dVaNOh7HtFZVUkMSsco/7+CQDu+49HhPe7hQco1SEKcnHY/FbBEtgYMnmtkBFrJ
 oAm1o4Jleto/DifL7DSdoZ00/tujXD7Dl9r1IDRN9CEvB4fjzMN26kWftY1NIAeEvVBR
 cxR3w5MoU251Q9piwWeRTsTnWVE+JPMTAoZTgNxTGWDxdI+W4ablZhXIPiP+JnBnDIwc
 eT+YyU5M0WPVt+ikDsZqUmv8EmBerXdR86biIxE0WJTX+tcFMRn44dvjdR7feAIqEEgH
 t/6wWhdUBJePrf6S8/yEoecGLDpeOxdPcCM1boiKiDO8qFkjHq/BStLNZaDYF9oumDuK
 H2RA==
X-Gm-Message-State: AOJu0YwhflMKuXVphJY6GVPEcHo7mQk/L4HfPCdOV68tthkKlIJKyBv6
 LOJ3l6SUYy6mouIap0Fp95FXq505UCf2X29SJgU=
X-Google-Smtp-Source: AGHT+IHgtGTeOPL+1X/8GOaV0jPFYKV9YZPSnEXYtxnyPtWJn3J6o4F63cgSZgun8NOwMIXC8kB07g==
X-Received: by 2002:a05:6000:1547:b0:336:6a55:4dd7 with SMTP id
 7-20020a056000154700b003366a554dd7mr1328409wry.32.1702966491216; 
 Mon, 18 Dec 2023 22:14:51 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 h15-20020a5d504f000000b00336566b885csm10531315wrt.87.2023.12.18.22.14.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 18 Dec 2023 22:14:51 -0800 (PST)
Date: Tue, 19 Dec 2023 00:14:37 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Heinrich Schuchardt
 <xypron.glpk@gmx.de>, Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Subject: Re: [PATCH v2 1/3] efi: Initialize canary to non-zero value
Message-ID: <20231219001437.265b4b6f@crass-HP-ZBook-15-G2>
In-Reply-To: <20231213202407.47iwp24tujvyfe5c@tomti.i.net-space.pl>
References: <cover.1702321396.git.development@efficientek.com>
 <a993f050ce895f761dd1cb5a2a89ffbe5cdd1911.1702321396.git.development@efficientek.com>
 <20231213202407.47iwp24tujvyfe5c@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=development@efficientek.com; helo=mail-wr1-x433.google.com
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

T24gV2VkLCAxMyBEZWMgMjAyMyAyMToyNDowNyArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBNb24sIERlYyAxMSwgMjAyMyBhdCAwMToyNzo0OFBN
IC0wNjAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IFRoZSBjYW5hcnksIF9fc3RhY2tfY2hr
X2d1YXJkLCBpcyBpbiB0aGUgQlNTIGFuZCBzbyB3aWxsIGdldCBpbml0aWFsaXplZCB0bwo+ID4g
emVybyBpZiBpdCBpcyBub3QgZXhwbGljaXRseSBpbml0aWFsaXplZC4gSWYgdGhlIFVFRkkgZmly
bXdhcmUgZG9lcyBub3QKPiA+IHN1cHBvcnQgdGhlIFJORyBwcm90b2NvbCwgdGhlbiB0aGUgY2Fu
YXJ5IHdpbGwgbm90IGJlIHJhbmRvbWl6ZWQgYW5kIHdpbGwKPiA+IGJlIHplcm8uIFRoaXMgc2Vl
bXMgbGlrZSBhIHBvc3NpYmx5IGVhc2llciB2YWx1ZSB0byB3cml0ZSBieSBhbiBhdHRhY2tlci4K
PiA+IEluaXRpYWxpemUgY2FuYXJ5IHRvIHN0YXRpYyByYW5kb20gYnl0ZXMsIHNvIHRoYXQgaXQg
aXMgc3RpbGwgcmFuZG9tIHdoZW4KPiA+IHRoZXJlIGlzIG5vIFJORyBwcm90b2NvbC4gU2V0IGF0
IGxlYXN0IG9uZSBieXRlIHRvIE5VTEwgdG8gcHJvdGVjdCBhZ2FpbnN0Cj4gCj4gcy9OVUxML05V
TC8/IElmIHllcyB0aGVuIHBsZWFzZSBmaXggb3RoZXIgcGxhY2VzIHRvby4KCkkndmUgYWx3YXlz
IHdyaXR0ZW4gaXQgYXMgTlVMTCB3aGljaCBjb3JyZXNwb25kcyB0byB0aGUgQyBtYWNybywgc28g
aXQKd2FzIG5vdCBhIHR5cG8uIEkgZG9uJ3QgcmVhbGx5IGNhcmUgdGhvdWdoLCBzbyBJJ2xsIG1h
a2UgdGhlIGNoYW5nZS4KCj4gPiBzdHJpbmcgYnVmZmVyIG92ZXJmbG93IGF0dGFja3MuCj4gCj4g
SSB0aGluayBJIGNhbiBpbWFnaW5lIGhvdyBpdCB3b3JrcyBidXQgaW5zdGVhZCBvZiBndWVzc2lu
ZyBJIHdvdWxkCj4gcHJlZmVyIHRvIGhhdmUgdGhpcyB3cml0dGVuIGRvd24gaW4gdGhlIGNvbW1p
dCBtZXNzYWdlLgoKSSdsbCBtYWtlIHNvbWUgYWRkaXRpb25zLgoKPiBBZGRpdGlvbmFsbHksIHRv
IGhhdmUgY29uc2lzdGVudCBiZWhhdmlvciBvdmVyIHRoZSBjb2RlIEkgd291bGQgemVybyBvdXQK
PiBoaWdoZXN0IG9yZGVyIGJ5dGUgd2hlbiB0aGV5IGNvbWUgZnJvbSBSTkcgdG9vLgoKSSB3YXNu
J3Qgc3VyZSB0aGlzIHdhcyBkZXNpcmFibGUgZm9yIHJ1bi10aW1lIHJhbmRvbSBjYW5hcmllcy4g
QWRkaW5nIGEKTlVMTCBieXRlIGRlY3JlYXNlcyBlbnRyb3B5IG9mIHRoZSBjYW5hcnkgd2hpbGUg
bWFraW5nIGNhbmFyeSBmb3JnZXJ5CmltcG9zc2libGUgaW4gY29kZSB0aGF0IHRlcm1pbmF0ZXMg
b24gTlVMTC4gSSdtIHRoaW5raW5nIG5vdyB0aGF0IG1heWJlCml0IGlzIGRlc2lyYWJsZS4gQW4g
YXJ0aWNsZSBmcm9tIFNBTlNbMV0gc3VnZ2VzdHMgaW5kaXJlY3RseSB0aGF0IGl0CnNob3VsZCBi
ZSB1c2VkLCBlc3BlY2lhbGx5IGlmIGd1ZXNzaW5nIHRoZSBjYW5hcnkgYnl0ZSBieSBieXRlIGNh
biBub3QKYmUgZG9uZSAod2hpY2ggc2VlbXMgdG8gYmUgdHJ1ZSBmb3IgdGhlIHJ1bi10aW1lIHJh
bmRvbSBjYW5hcnksIGJ1dApub3QgdGhlIGJ1aWxkLXRpbWUgY2FuYXJ5KS4KCkFub3RoZXIgdGhp
bmcgSSdtIGp1c3Qgbm93IHRoaW5raW5nIG9mIGlzIHRoYXQgYSBzaW5nbGUgTlVMTCB3aWxsIG5v
dAp0ZXJtaW5hdGUgVVRGLTE2IHN0cmluZ3MsIHNvIHdlIGRvbid0IGdldCBwcm90ZWN0aW9uIG9m
IFVURi0xNiBzdHJpbmcKb3BlcmF0aW9ucy4gSSBoYXZlbid0IGF1ZGl0ZWQgdGhlIGNvZGUgdG8g
ZGV0ZXJtaW5lIGlmIHRoYXQgbWlnaHQgYmUgYQpsaWtlbHkgb3IgY29tbW9uIGF0dGFjayB2ZWN0
b3IsIG5vciBoYXZlIEkgc2VlbiB0aGlzIHJlZmVyZW5jZWQgaW4gdGhlCmxpdGVyYXR1cmUsIGJ1
dCBpdCBzZWVtcyBsaWtlIGl0IG1pZ2h0IGJlIGNvbnNpZGVyaW5nIFVFRkkgdXNlcyBVVEYtMTYK
ZXZlcnl3aGVyZS4gQWRkaW5nIHR3byBOVUxMIGJ5dGVzIG1pZ2h0IHN0aWxsIHByb3ZpZGUgZW5v
dWdoIGVudHJvcHkgdG8KbWFrZSBndWVzc2luZyB0aGUgY2FuYXJ5IHVubGlrZWx5IGZvciA2NC1i
aXQgc3lzdGVtcywgYnV0IHNldmVyZWx5CmRlY3JlYXNlcyB0aGUgZW50cm9weSBvbiAzMi1iaXQg
c3lzdGVtcy4gTWF5YmUgd2UgcmVhbGx5IHNob3VsZG4ndCBjYXJlCnNvIG11Y2ggYWJvdXQgMzIt
Yml0IHN5c3RlbXMuCgo+IC4uLiBhbmQgaXQgc2VlbXMgdG8gbWUgdGhpcyB3aWxsIG5vdCB3b3Jr
IGZvciBiaWcgZW5kaWFuIENQVXMuCj4gZ3J1Yl9iZV90b19jcHU2NF9jb21waWxlX3RpbWUoKT8K
ClNvIEkgaGFkIG1lbnRpb25lZCBwcmV2aW91c2x5IGFib3V0IHVzaW5nCmdydWJfY3B1X3RvX2Jl
NjRfY29tcGlsZV90aW1lKCkgcHJldmlvdXNseSB0byBoYXZlIHRoZSBOVUxMIGJ5dGUgYmUgaW4K
dGhlIGxvd2VzdCBieXRlIGFkZHJlc3Mgb2YgdGhlIGluIG1lbW9yeSBieXRlIHN0cmluZyByZXBy
ZXNlbnRhdGlvbiBvZgp0aGUgY2FuYXJ5LiBJIGhhZCBpbXBsZW1lbnRlZCB0aGlzLCBidXQgdGhl
biByZWFsaXplZCB0aGF0IGl0IGRvZXMgbm90CndvcmsgZm9yIEdSVUIncyBhcm02NCBhcmNoaXRl
Y3R1cmUuIEFybTY0IHVzZXMgQkUtMzJbM10gZW5kaWFuLCB3aGljaAppcyB3b3JkIGludmFyaWFu
dCwgY2F1c2luZyB0aGUgdXBwZXIgYW5kIGxvd2VyIHdvcmRzIHRvIGJlIHN3YXBwZWQsIGJ1dApu
b3QgdGhlIGJ5dGVzIHdpdGhpbiB0aGUgd29yZHMuIFNvIHRoZSBpbiBtZW1vcnkgcmVwcmVzZW50
YXRpb24gZGlkIG5vdApoYXZlIHRoZSBsb3dlc3QgYnl0ZSBhZGRyZXNzIGFzIE5VTEwuIFRoaXMg
d291bGQgcmVxdWlyZSBzcGVjaWFsCm1hY3Jvcywgd2hpY2ggSSBkaWRuJ3QgY2FyZSB0byBhZGQu
IEFsc28sIHRoZSBtYWNybyB3aWxsIG5vdCBjb21waWxlIG9uCjY0LWJpdCBhcmNoaXRlY3R1cmVz
IHRvIGluaXRpYWxpemUgZ2xvYmFsIHZhcmlhYmxlcyAod2h5IGlzIHRoZSA2NC1iaXQKdmVyc2lv
biBub3Qgd3JpdHRlbiBsaWtlIHRoZSAzMiBhbmQgMTYtYml0IHZlcnNpb25zPykuIEl0cyBwcmV0
dHkKdHJpdmlhbCB0byBmaXggdGhlIG1hY3JvLCBidXQgSSBkaWRuJ3QgdGhpbmsgdGhhdCBraW5k
IG9mIGNoYW5nZSB3b3VsZApiZSBhY2NlcHRhYmxlIGZvciB0aGUgcmVsZWFzZS4KCkZ1cnRoZXJt
b3JlLCBJIG5vdyBkb24ndCB0aGluayBpdCByZWFsbHkgbWF0dGVycyB3aGljaCBieXRlIGlzIE5V
TEwuIElmCnRoZSBhdHRhY2tlciBpcyBleHBsb2l0aW5nIGEgYnVmZmVyIG92ZXJmbG93IGluIGEg
c3RyaW5nIG9wZXJhdGlvbiB0aGF0CnRlcm1pbmF0ZXMgb24gTlVMTCwgdGhlbiBhIGNhbmFyeSBm
b3JnZXJ5IGlzIGltcG9zc2libGUgbm8gbWF0dGVyIHdoaWNoCmJ5dGUgb2YgdGhlIGNhbmFyeSBp
cyBOVUxMLgoKPiBMYXN0IGJ1dCBub3QgbGVhc3QsIEkgdGhpbmsgaXQgd291bGQgYmUgbmljZSB0
byBoYXZlIHRoaXMgZmVhdHVyZQo+IGF2YWlsYWJsZSBvbiBub24tRUZJIHBsYXRmb3JtcyB0b28u
IEl0IHdvdWxkIGhlbHAgdXMgZmFzdGVyIGRldGVjdAo+IHZhcmlvdXMgb3ZlcndyaXRlcyBpbiB0
aGUgY29kZSB3aGljaCBtYXkgc2xpcCB0aHJvdWdoIGNyYWNrcy4KClRoaXMgc2VlbXMgbGlrZSBh
IGdvb2QgaWRlYS4KCkFub3RoZXIgaWRlYSwgdGhhdCdzIGp1c3QgY29tZSB0byBtZSBidXQgSSBo
YXZlbid0IHNlZW4gZGlzY3Vzc2VkCmFueXdoZXJlIChwcm9iYWJseSBiZWNhdXNlIG5vdCBtdWNo
IGlzIGZvY3VzZWQgb24gc3RhY2sgcHJvdGVjdGlvbgpvdXRzaWRlIG9mIHRoZSBvcGVyYXRpbmcg
c3lzdGVtKSBpcyBmYWxsaW5nIGJhY2sgdG8gYSBjYW5hcnkgdmFsdWUKYmFzZWQgb24gYSBjbG9j
ayB2YWx1ZSBpZiB0aGUgUk5HIGlzIG5vdCBhdmFpbGFibGUuIFRoaXMgd291bGQgc2VlbQpiZXR0
ZXIgdGhhbiBhIGJ1aWxkLXRpbWUgY2FuYXJ5IGJlY2F1c2UgaXQgd291bGQgYmUgbW9yZSBkaWZm
aWN1bHQgZm9yCnRoZSBhdHRhY2tlciB0byBndWVzcy4KCj4gQW55d2F5LCBJIHdvdWxkIHdhbnQg
dG8gaGF2ZSB0aGlzIHBhdGNoIHNldCBpbiB0aGUgcmVsZWFzZS4gU28sIHBsZWFzZQo+IGFkZHJl
c3MgZmlyc3QgdHdvIGNvbW1lbnRzIEFTQVAgKGlmIG5vdGhpbmcgYmxvd3MgdXAgYWdhaW4gSSB3
YW50IHRvCj4gY3V0IHRoZSByZWxlYXNlIGF0IHRoZSBiZWdnaW5nIG9mIG5leHQgd2VlaykuIFRo
ZSBvdGhlciB0d28gdGhpbmdzIGNhbgo+IGJlIGFkZHJlc3NlZCBhZnRlciB0aGUgcmVsZWFzZS4K
CkkgY291bnQgNSBkaXN0aW5jdCB0aGluZ3MuCgogKiBzL05VTEwvTlVMLwogKiBNb3JlIGV4cGxh
bmF0aW9uIGluIGNvbW1pdCBtZXNzYWdlCiAqIEFkZCBOVUwgYnl0ZSB0byBSTkcgY3JlYXRlZCBj
YW5hcnkKICogdXNlIGdydWJfYmVfdG9fY3B1NjRfY29tcGlsZV90aW1lKCkKICogQWRkIHN0YWNr
IHByb3RlY3Rpb24gb24gbm9uLUVGSSBwbGF0Zm9ybXMKCkdsZW5uCgo+IAo+IERhbmllbAoKWzFd
Cmh0dHBzOi8vd3d3LnNhbnMub3JnL2Jsb2cvc3RhY2stY2FuYXJpZXMtZ2luZ2VybHktc2lkZXN0
ZXBwaW5nLXRoZS1jYWdlLwpbMl0gaHR0cHM6Ly9zMy5ldXJlY29tLmZyL2RvY3MvaWZpcDE4X2Jp
ZXJiYXVtZXIucGRmI3BhZ2U9MwpbM10gaHR0cHM6Ly9zdGFja292ZXJmbG93LmNvbS9hLzQyODc3
OTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
