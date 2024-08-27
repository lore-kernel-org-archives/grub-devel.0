Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 77D52C5320E
	for <grub-devel@archiver.kernel.org>; Tue, 27 Aug 2024 08:44:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sirnl-0002Vf-3c; Tue, 27 Aug 2024 04:43:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sirnj-0002VO-Gi
 for grub-devel@gnu.org; Tue, 27 Aug 2024 04:43:43 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sirnh-00016Y-M8
 for grub-devel@gnu.org; Tue, 27 Aug 2024 04:43:43 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2f4f5dbd93bso38263111fa.2
 for <grub-devel@gnu.org>; Tue, 27 Aug 2024 01:43:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1724748218; x=1725353018; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=mU6TJ4yVjTcrdGqJW0HH88LpOoiVzoL3/TTW2ku2/J8=;
 b=Fzg2mCm+QRosEWGQlM4tcod5SiKlG/9fXZxQDpVEwPxb1QRbhtg2+zQsv9eGpMa9L0
 FLfAvlhNkKTQiaXVjhzDlp4TDHPL/K0zI/sF/45LCBs6J8FVf3Mj+uOaeD+LOAdDUXDm
 59Sl6ElZQQD0oeITCgAiZDjgKP9LnPVYV1O6/igxLvOQSjbI+wO/Uf0cA+RZNF9QfhD1
 WMBLD4Qw9m8hm92yteTLnQ819SwbUUw1DTlKQeJP96w8gbb2ZdCFi1kw3q32u37iHaAo
 u9Iv6Ke5ycXsiv28+gq6HRwmOdqLvGcUIbeNsvSpxFjLbYowqFnzigrLrDV5hUc9Ztn8
 eRdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1724748218; x=1725353018;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=mU6TJ4yVjTcrdGqJW0HH88LpOoiVzoL3/TTW2ku2/J8=;
 b=sdJuY/IyPX3BiUg6oEpyt+1Ki+q5/6gJ6wNiizGQuvQsBWWetpGR7wAXVXK9mxrbqy
 2XzQKQ4sMIQBNqMhMVF2OmKAVf+XIIfJRennHdDdlborkKKNpX71oP6UOAT0aRA4lRKY
 zxWOx5bmAI7lJNUOS6/xMsayyXT838WZA6CKCe7OnUElzvlra0sr/aBz5lxR4smMv7Nk
 f1Dv+3+Oj1G4MRDffthCw2t0tDrcTi/oyGKcdRxcydkEuwCP+BMuk/SIFdJ4qUqFuys+
 Gv69g5WKvDHijQfhlQSbLap/xVNsemFVJNcPq/NJu0Yc/dYR+/pAzCfNvKaP8mZkX9Xf
 v/Yw==
X-Gm-Message-State: AOJu0YwB0hNJrZ3NB4pKAlFgruzRBun57Qw7FWe+04qJkrrw5BNYljHE
 Px+74hav1GL2r6jMjnVXGDIJuy6VZ6b7IRH80xjsSf1U1FCv/9C2uKHzhdOclbE=
X-Google-Smtp-Source: AGHT+IEg96S5XeoPCn4t+dotqMfk1kLXfaorMivL0zAm36PKj7nts5G+ya9iw8AcqXpmjni3jG2dIg==
X-Received: by 2002:a2e:b704:0:b0:2f1:6821:d163 with SMTP id
 38308e7fff4ca-2f4f4909f89mr67848621fa.21.1724748217826; 
 Tue, 27 Aug 2024 01:43:37 -0700 (PDT)
Received: from GaryLaptop (111-240-149-166.dynamic-ip.hinet.net.
 [111.240.149.166]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-204e31ba644sm8426325ad.290.2024.08.27.01.43.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 27 Aug 2024 01:43:37 -0700 (PDT)
Date: Tue, 27 Aug 2024 16:43:32 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v18 00/25] Automatic Disk Unlock with TPM2
Message-ID: <20240827084332.lcylujc6cjglcqy5@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240826143733.ttgond4rbcvjks53@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240826143733.ttgond4rbcvjks53@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=glin@suse.com; helo=mail-lj1-x229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBBdWcgMjYsIDIwMjQgYXQgMDQ6Mzc6MzNQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgSnVuIDI4LCAyMDI0IGF0IDA0OjE4OjQzUE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gR0lUIHJlcG8gZm9yIHYxODogaHR0cHM6Ly9naXRo
dWIuY29tL2xjcC9ncnViMi90cmVlL3RwbTItdW5sb2NrLXYxOAo+ID4KPiA+IFRoaXMgcGF0Y2gg
c2VyaWVzIGlzIGJhc2VkIG9uICJBdXRvbWF0aWMgVFBNIERpc2sgVW5sb2NrIigqMSkgcG9zdGVk
IGJ5Cj4gPiBIZXJuYW4gR2F0dGEgdG8gaW50cm9kdWNlIHRoZSBrZXkgcHJvdGVjdG9yIGZyYW1l
d29yayBhbmQgVFBNMiBzdGFjawo+ID4gdG8gR1JVQjIsIGFuZCB0aGlzIGNvdWxkIGJlIGEgdXNl
ZnVsIGZlYXR1cmUgZm9yIHRoZSBzeXN0ZW1zIHRvCj4gPiBpbXBsZW1lbnQgZnVsbCBkaXNrIGVu
Y3J5cHRpb24uCj4gPgo+ID4gVG8gc3VwcG9ydCBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdCgqMiks
IHBhdGNoIDF+Niw4LTEwIGFyZSBncmFiYmVkIGZyb20KPiA+IERhbmllbCBBeHRlbnMncyAiYXBw
ZW5kZWQgc2lnbmF0dXJlIHNlY3VyZSBib290IHN1cHBvcnQiICgqMykgdG8gaW1wb3J0Cj4gPiBs
aWJ0YXNuMSBpbnRvIGdydWIyLiBCZXNpZGVzLCB0aGUgbGlidGFzbjEgdmVyc2lvbiBpcyB1cGdy
YWRlZCB0bwo+ID4gNC4xOS4wIGluc3RlYWQgb2YgNC4xNi4wIGluIHRoZSBvcmlnaW5hbCBwYXRj
aC4KPiA+Cj4gPiBQYXRjaCA3IGZpeGVzIGEgcG90ZW50aWFsIGJ1ZmZlciBvdmVycnVuIGluIGxp
YnRhc24xLgo+ID4gKGh0dHBzOi8vZ2l0bGFiLmNvbS9nbnV0bHMvbGlidGFzbjEvLS9pc3N1ZXMv
NDkpCj4gPgo+ID4gUGF0Y2ggMTEgYWRkcyB0aGUgZG9jdW1lbnQgZm9yIGxpYnRhc24xIGFuZCB0
aGUgc3RlcHMgdG8gdXBncmFkZSB0aGUKPiA+IGxpYnJhcnkuCj4gPgo+ID4gUGF0Y2ggMTJ+MTgg
YXJlIGJhc2VkIG9uIEhlcm5hbiBHYXR0YSdzIHBhdGNoZXMgd2l0aCB0aGUgZm9sbG93LXVwIGZp
eGVzCj4gPiBhbmQgaW1wcm92ZW1lbnRzOgo+ID4gLSBDb252ZXJ0aW5nIDggc3BhY2VzIGludG8g
MSB0YWIKPiA+IC0gTWVyZ2luZyB0aGUgbWlub3IgYnVpbGQgZml4IGZyb20gTWljaGFlbCBDaGFu
Zwo+ID4gICAtIFJlcGxhY2luZyAibHUiIHdpdGggIlBSSXVHUlVCX1NJWkUiIGZvciBncnViX2Rw
cmludGYKPiA+ICAgLSBBZGRpbmcgImVuYWJsZSA9IGVmaSIgdG8gdGhlIHRwbTIgbW9kdWxlIGlu
IGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+ID4gLSBSZWJhc2luZyAiY3J5cHRvZGlzazog
U3VwcG9ydCBrZXkgcHJvdGVjdG9ycyIgdG8gdGhlIGdpdCBtYXN0ZXIKPiA+IC0gUmVtb3Zpbmcg
dGhlIG1lYXN1cmVtZW50IG9uIHRoZSBzZWFsZWQga2V5Cj4gPiAgIC0gQmFzZWQgb24gdGhlIHBh
dGNoIGZyb20gT2xhZiBLaXJjaCA8T0tpckBzdXNlLmNvbT4KPiA+IC0gQWRqdXN0aW5nIHRoZSBp
bnB1dCBwYXJhbWV0ZXJzIG9mIFRQTTJfRXZpY3RDb250cm9sIHRvIG1hdGNoIHRoZSBvcmRlcgo+
ID4gICBpbiAiVENHIFRQTTIgUGFydDMgQ29tbWFuZHMiCj4gPiAtIERlY2xhcmluZyB0aGUgaW5w
dXQgYXJndW1lbnRzIG9mIFRQTTIgZnVuY3Rpb25zIGFzIGNvbnN0Cj4gPiAtIFJlc2VuZGluZyBU
UE0yIGNvbW1hbmRzIG9uIFRQTV9SQ19SRVRSWQo+ID4gLSBBZGRpbmcgY2hlY2tzIGZvciB0aGUg
cGFyYW1ldGVycyBvZiBUUE0yIGNvbW1hbmRzCj4gPiAtIFBhY2tpbmcgdGhlIG1pc3NpbmcgYXV0
aG9yaXphdGlvbiBjb21tYW5kIGZvciBUUE0yX1BDUl9SZWFkCj4gPiAtIFR3ZWFraW5nIHRoZSBU
UE0yIGNvbW1hbmQgZnVuY3Rpb25zIHRvIGFsbG93IHNvbWUgcGFyYW1ldGVycyB0byBiZQo+ID4g
ICBOVUxMIHNvIHRoYXQgd2UgZG9uJ3QgaGF2ZSB0byBkZWNsYXJlIGVtcHR5IHZhcmlhYmxlcwo+
ID4gLSBVc2luZyBncnViX2NwdV90b19iZSooKSBpbiB0aGUgVFBNMiBzdGFjayBpbnN0ZWFkIG9m
IGdydWJfc3dhcF9ieXRlcyooKQo+ID4gICB3aGljaCBtYXkgY2F1c2UgcHJvYmxlbXMgaW4gYmln
LWluZGlhbiBtYWNoaW5lcwo+ID4gLSBDaGFuZ2luZyB0aGUgc2hvcnQgbmFtZSBvZiAiLS1wcm90
ZWN0b3IiIG9mICJjcnlwdG9tb3VudCIgZnJvbSAiLWsiIHRvCj4gPiAgICItUCIgdG8gYXZvaWQg
dGhlIGNvbmZsaWN0IHdpdGggIi0ta2V5LWZpbGUiCj4gPiAtIFN1cHBvcnRpbmcgVFBNIDIuMCBL
ZXkgRmlsZSBGb3JtYXQgYmVzaWRlcyB0aGUgcmF3IHNlYWxlZCBrZXkKPiA+IC0gQWRkaW5nIHRo
ZSBleHRlcm5hbCBsaWJ0YXNuMSBkZXBlbmRlbmN5IHRvIGdydWItcHJvdGVjdCB0byB3cml0ZSB0
aGUKPiA+ICAgVFBNIDIuMCBLZXkgZmlsZXMKPiA+IC0gRXh0ZW5kaW5nIHRoZSBUUE0yIFRTUyBz
dGFjayB0byBzdXBwb3J0IGF1dGhvcml6ZWQgcG9saWN5Cj4gPgo+ID4gUGF0Y2ggMTkgaW1wbGVt
ZW50cyB0aGUgYXV0aG9yaXplZCBwb2xpY3kgc3VwcG9ydC4KPiA+Cj4gPiBQYXRjaCAyMCBpbXBs
ZW1lbnRzIHRoZSBtaXNzaW5nIE5WIGluZGV4IG1vZGUuIChUaGFua3MgdG8gUGF0cmljayBDb2xw
KQo+ID4KPiA+IFBhdGNoIDIxIGltcHJvdmVzIHRoZSAnY3J5cHRvbW91bnQnIGNvbW1hbmQgdG8g
ZmFsbCBiYWNrIHRvIHRoZQo+ID4gcGFzc3BocmFzZSBtb2RlIHdoZW4gdGhlIGtleSBwcm90ZWN0
b3IgZmFpbHMgdG8gdW5sb2NrIHRoZSBlbmNyeXB0ZWQKPiA+IHBhcnRpdGlvbi4gKEFub3RoZXIg
cGF0Y2ggZnJvbSBQYXRyaWNrIENvbHApCj4gPgo+ID4gUGF0Y2ggMjIgYW5kIDIzIGZpeCB0aGUg
cG90ZW50aWFsIHNlY3VyaXR5IGlzc3VlcyBzcG90dGVkIGJ5IEZhYmlhbiBWb2d0Lgo+ID4KPiA+
IFBhdGNoIDI0IGFuZCAyNSBpbXBsZW1lbnQgdGhlIFRQTTIga2V5IHVuc2VhbGluZyB0ZXN0Y2Fz
ZXMuCj4gCj4gSXQgc2VlbXMgdG8gbWUgdGhpcyBwYXRjaCBzZXQgbWlzc2VzIHVzYWdlIGRvY3Vt
ZW50YXRpb24gd2l0aCBleGFtcGxlcy4KPiBDb3VsZCB5b3UgYWRkIGl0IHRvIHRoZSBkb2NzL2dy
dWIudGV4aT8KPiAKT2suIEkgY2FuIGFkZCBhIGZldyBleGFtcGxlcyBpbmNsdWRpbmcgaG93IHRv
IHNldCB1cCBzd3RwbSBpbnN0YW5jZSBmb3IKZ3J1Yi1lbXUuCgpHYXJ5IExpbgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
