Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84C4BCFA749
	for <grub-devel@archiver.kernel.org>; Fri,  4 Oct 2024 06:14:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swbaB-0005ij-3f; Fri, 04 Oct 2024 02:14:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1swba6-0005h5-Cx
 for grub-devel@gnu.org; Fri, 04 Oct 2024 02:14:26 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1swba4-0006J6-Mu
 for grub-devel@gnu.org; Fri, 04 Oct 2024 02:14:26 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-2fabfc06de3so19881331fa.1
 for <grub-devel@gnu.org>; Thu, 03 Oct 2024 23:14:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1728022463; x=1728627263; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=JIpX5l3fYmHMR4Y39Vnh4Lp/Y+EAC1mOy2VqNF5F+bg=;
 b=IfY6VekZ+ZTkywuuP+H+Vj/vrxus9215KGhQekCynQiniPSWp771k5TlRIXTp1eoAw
 aCi22yYXkgNCnwv6PoAMLF0I2VbaKUarxlT7Ud6JJb3QXSpQgCDpibEVjZSib/Q/0fsO
 e54QNLYrkCqJ4JCKp/1hQR805B2Hsnv/j0fTb9sfBy3AWWNFHrjlzlSSlo5auQoMa8qx
 wMqETvwHb5SLOx24/S4RRrlZ4weimVLiq874X8Ybu0Bw9QApMvPhNvAL4+fAEk8iCVzh
 sALsnFhNYrsid4BIpxZCEflgm6C1ytFpr/BAER2WiNmeiLk3hjj7VI/bPEgVshb/tuJY
 BFPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728022463; x=1728627263;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JIpX5l3fYmHMR4Y39Vnh4Lp/Y+EAC1mOy2VqNF5F+bg=;
 b=rYbZmsoQmaMi/1WPCXcWRJN4wL1K8er0fRQFjJZuFeKOWFMBmVdCMASYxVWlWyVaL/
 p3ZRzPgbwfouYzU46ZdcnKl472Tfpe+xNzHAsmcrUdBBXvD1SercGX/gspklu477jFy3
 nDjaSuMz7Aq6641FMz4U1qQk44rZo6QOvnGdDDaDgGxD6S1o7q3/AXc2OHWAoGBp7YCt
 3Pz7ORezNcXy69cM5y31QjLU82HCoAFhZMtscBy6vQgjVtqezq642mVg501PHf3iL1bW
 gbUURq8salMKbHKXsEk0F7fzmqzCIUmLkv95eHDZX6qFibPzwlke/IryeBaS2yJ2LdHA
 c8dg==
X-Gm-Message-State: AOJu0YwzcabjBYGR0FOTBXRAAbE/ydAl0zZZdjRAkVKp7aeWEe0buPLq
 ck754FQjDk+6ztsOqI4/H1nsSbqKbMX76g4S8LXxeW8S6xL1dYTlN4IV4u3fALM=
X-Google-Smtp-Source: AGHT+IEiqnSpwVEPM1FYHokFtOUYcHT/UF3pmesnuF+ppuCUykwiXPrXdAKhDRVk3RfO5ZmJKdWclg==
X-Received: by 2002:a2e:460a:0:b0:2fa:c0c2:d310 with SMTP id
 38308e7fff4ca-2faf3d9b2d6mr4946581fa.45.1728022462494; 
 Thu, 03 Oct 2024 23:14:22 -0700 (PDT)
Received: from GaryLaptop (111-240-144-4.dynamic-ip.hinet.net. [111.240.144.4])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-71dd9d81521sm2423356b3a.49.2024.10.03.23.14.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Oct 2024 23:14:22 -0700 (PDT)
Date: Fri, 4 Oct 2024 14:14:15 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v19 21/33] tss2: Add TPM2 Software Stack (TSS2) support
Message-ID: <qac5ji53lvo6rech2mzf57c4cogsilyjcnr4rp2m7ksupygpis@ok6is37qoas2>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-22-glin@suse.com>
 <b01a9dbc-c1ea-4a48-b263-528926e91922@linux.ibm.com>
 <20240918072844.7m6rvfwz775eni4g@GaryLaptop>
 <20241001144834.np2dgsdwoa6mdifv@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241001144834.np2dgsdwoa6mdifv@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=glin@suse.com; helo=mail-lj1-x229.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBPY3QgMDEsIDIwMjQgYXQgMDQ6NDg6MzRQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFdlZCwgU2VwIDE4LCAyMDI0IGF0IDAzOjI4OjQ0UE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gT24gVHVlLCBTZXAgMTcsIDIwMjQgYXQgMTE6MTQ6
MzNQTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPiA+ID4gT24gOS82LzI0IDU6MTEgQU0s
IEdhcnkgTGluIHdyb3RlOgo+ID4gPiA+IEEgVHJ1c3RlZCBQbGF0Zm9ybSBNb2R1bGUgKFRQTSkg
U29mdHdhcmUgU3RhY2sgKFRTUykgcHJvdmlkZXMgbG9naWMgdG8KPiA+ID4gPiBjb21wb3NlIGFu
ZCBzdWJtaXQgVFBNIGNvbW1hbmRzIGFuZCBwYXJzZSByZXBvbnNlcy4KPiA+ID4gPgo+ID4gPgo+
ID4gPiA+ICtzdGF0aWMgVFBNX1JDX3QKPiA+ID4gPiArdHBtMl9zdWJtaXRfY29tbWFuZF9yZWFs
IChjb25zdCBUUE1JX1NUX0NPTU1BTkRfVEFHX3QgdGFnLAo+ID4gPiA+ICsJCQkgIGNvbnN0IFRQ
TV9DQ190IGNvbW1hbmRDb2RlLAo+ID4gPiA+ICsJCQkgIFRQTV9SQ190ICpyZXNwb25zZUNvZGUs
Cj4gPiA+ID4gKwkJCSAgY29uc3Qgc3RydWN0IGdydWJfdHBtMl9idWZmZXIgKmluLAo+ID4gPiA+
ICsJCQkgIHN0cnVjdCBncnViX3RwbTJfYnVmZmVyICpvdXQpCj4gPiA+ID4gK3sKPiA+ID4gPiAr
ICBncnViX2Vycl90IGVycjsKPiA+ID4gPiArICBzdHJ1Y3QgZ3J1Yl90cG0yX2J1ZmZlciBidWY7
Cj4gPiA+ID4gKyAgVFBNSV9TVF9DT01NQU5EX1RBR190IHRhZ19vdXQ7Cj4gPiA+ID4gKyAgZ3J1
Yl91aW50MzJfdCBjb21tYW5kX3NpemU7Cj4gPiA+ID4gKyAgZ3J1Yl9zaXplX3QgbWF4X291dHB1
dF9zaXplOwo+ID4gPiA+ICsKPiA+ID4gPiArICAvKiBNYXJzaGFsICovCj4gPiA+ID4gKyAgZ3J1
Yl90cG0yX2J1ZmZlcl9pbml0ICgmYnVmKTsKPiA+ID4gPiArICBncnViX3RwbTJfYnVmZmVyX3Bh
Y2tfdTE2ICgmYnVmLCB0YWcpOwo+ID4gPiA+ICsgIGdydWJfdHBtMl9idWZmZXJfcGFja191MzIg
KCZidWYsIDApOwo+ID4gPiA+ICsgIGdydWJfdHBtMl9idWZmZXJfcGFja191MzIgKCZidWYsIGNv
bW1hbmRDb2RlKTsKPiA+ID4gPiArICBncnViX3RwbTJfYnVmZmVyX3BhY2sgKCZidWYsIGluLT5k
YXRhLCBpbi0+c2l6ZSk7Cj4gPiA+ID4gKwo+ID4gPiA+ICsgIGlmIChidWYuZXJyb3IgIT0gMCkK
PiA+ID4gPiArICAgIHJldHVybiBUUE1fUkNfRkFJTFVSRTsKPiA+ID4gPiArCj4gPiA+ID4gKyAg
Y29tbWFuZF9zaXplID0gZ3J1Yl9zd2FwX2J5dGVzMzIgKGJ1Zi5zaXplKTsKPiA+ID4gPiArICBn
cnViX21lbWNweSAoJmJ1Zi5kYXRhW3NpemVvZiAoZ3J1Yl91aW50MTZfdCldLCAmY29tbWFuZF9z
aXplLAo+ID4gPiA+ICsJICAgICAgIHNpemVvZiAoY29tbWFuZF9zaXplKSk7Cj4gPiA+Cj4gPiA+
IFRoaXMgaXMgb2RkLiBTbyBVRUZJIHJlcXVpcmVzIHRoYXQgdGhlIGNvbW1hbmQgc2l6ZSBpcyBp
biBsaXR0bGUgZW5kaWFuCj4gPiA+IHdoaWxlIHRoZSBUUE0gY29tbWFuZHMgYXJlIHR5cGljYWxs
eSBhbGwgaW4gYmlnIGVuZGlhbiBmb3JtYXQ/IElmIHNvLCBjb3VsZAo+ID4gPiB5b3UgcHVzaCB0
aGlzIGludG8gdGhlIGdydWJfdGNnMl9zdWJtaXRfY29tbWFuZD8gT3RoZXIgZmlybXdhcmUgZG9l
c24ndCBuZWVkCj4gPiA+IHRoaXMgb2RkIGVuZGlhbmVzcyBzd2l0Y2ggYW5kIGNvdWxkIGp1c3Qg
bGVhdmUgdGhlIHNpemUgYXMtaXMgYW5kIGp1c3QgcGFzcwo+ID4gPiB0aGUgVFBNIGNvbW1hbmQg
dG8gdGhlIGRldmljZSB3aXRob3V0IHN3aXRjaGluZyBlbmRpYW5lc3MgYWdhaW4uCj4gPgo+ID4g
RUZJX1RDRzJfUFJPVE9DT0wuU3VibWl0Q29tbWFuZCgpIGV4cGVjdHMgdGhlIGxpdHRsZS1lbmRp
YW4KPiA+IElucHV0UGFyYW1ldGVyQmxvY2tTaXplLCBhbmQgSW5wdXRQYXJhbWV0ZXJCbG9jayBp
biBiaWctZW5kaWFuIGZvciB0aGUKPiA+IFRQTSBjb21tYW5kIHN0cmVhbS4KPiA+Cj4gPiBBY3R1
YWxseSwgdGhlIGNvZGUgaXMgYWxzbyBuZWVkZWQgd2hlbiBydW5uaW5nIGdydWItZW11IG9uIGEK
PiA+IGxpdHRsZS1lbmRpYW4gc3lzdGVtLiBNYXliZSB3ZSBjYW4gYWRkIGFuIGFkZGl0aW9uYWwg
Y2hlY2sgZm9yIHRoZQo+ID4gZW5kaWFubmVzcyBoZXJlIGFuZCBvbmx5IHJ1biB0aGUgY29kZSBm
b3IgdGhlIGxpdHRsZS1lbmRpYW4gc3lzdGVtcy4KPiAKPiBXaHkgZG8gbm90IGRlZmluZSBncnVi
X2NwdV90b190cG0zMigpL2dydWJfdHBtX3RvX2NwdTMyKCkgZXQgY29uc29yZXMKPiBtYWNyb3Mg
YW5kIG1ha2UgdGhlbSBub29wIG9uIHNvbWUgYXJjaHM/Cj4gClRoaXMgc291bmRzIGEgYmV0dGVy
IHNvbHV0aW9uLiBJJ2xsIHdvcmsgb24gdGhhdC4KCkdhcnkgTGluCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
