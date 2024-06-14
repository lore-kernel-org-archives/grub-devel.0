Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49BD9C27C6E
	for <grub-devel@archiver.kernel.org>; Fri, 14 Jun 2024 16:26:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sI9kg-0004Ft-Lk; Fri, 14 Jun 2024 12:26:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1sI9kf-0004F7-KE
 for grub-devel@gnu.org; Fri, 14 Jun 2024 12:26:09 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1sI9kc-0002g6-NX
 for grub-devel@gnu.org; Fri, 14 Jun 2024 12:26:09 -0400
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 820FD3F680
 for <grub-devel@gnu.org>; Fri, 14 Jun 2024 16:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718382363;
 bh=XUSbM8Bh8GrgVmqZSjmeOjWH1GPotMuXyc0R6L2wuHQ=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=tOi/ZBVot+zFkBaa+mClNGfjeuvpGLsuplW7Hi4PgKRCi12GiIXNy4QUmxGdD9sk6
 R6hJ1g03IUE8q9xK+3gDZHaxxyKdxpqJushN/8zPkiQ+KpbzDTOyC8jk3UDSfCE5UQ
 70j/iqELxbxXPT/3/ZOlVY26AV0tCVwNCOukwJJqUGEIwLwJsJOGmxsW4EgOFEgFHm
 OhN+lUf+AXoafMsGvSCejT4SmUF7F9SiBbUPZVJlh1Okr4M9rJrIWceutKoLBus3KV
 YU8CQPgaQEAvhnf+eKzpmzesZdohHx6JgGKjrXWiP5UpbfYTlgVaGCWfWB+Li1mrJq
 YobvfurFCPFZg==
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-a6ef6ac6e0aso125122466b.0
 for <grub-devel@gnu.org>; Fri, 14 Jun 2024 09:26:03 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718382363; x=1718987163;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=XUSbM8Bh8GrgVmqZSjmeOjWH1GPotMuXyc0R6L2wuHQ=;
 b=MOfN+AdHQLfe7bOoVLi34NABF8PELqnCUjwOWxk1Ny1zBoWC8nDqA3J5Lg3k51d0uq
 wN4KA87TSG+sairgBc/qRFnbwg4i/j4EJyoftc4MgJ6zZGpO9OBrclQTj/yD0e95w49h
 993eEjFI4/DQ4yl9zfK1/JCuXiem8TI11nvEgRPFogSg+3aWwcQJzjfrU9OyCkU3qCRz
 +KdXXgpqNCqFcXPDZpnoyJJX2Y6sNggLyAAtv4/ar7zRJ/A6FrHgdMz/sed8VFdq7d3+
 2rIRXSKImz182wRpkYvZ9lCGia+rDJ4y9AfMqS5eyKvUsk7jJ6TP1KXPGFZj9QlNjEO9
 dSZw==
X-Gm-Message-State: AOJu0YwRJxMsgfZ5FxsN6piYL6kA9yHzVJSzlXRTJN4rpK136ZCniFKY
 z06krCLXvstsypuFUK5jTWqqGNOiJZLBzFowCeq9I7wo8GOEhGu1VEQ0Nqr9ePVxO6Ya1pmnc3M
 C/b4Maho/5cmt5ig0TnCu193Mb39e3n7+jlSc/hpjmmlF0EKBDA2pdF3DyTZqYwLdyOpePIAQ
X-Received: by 2002:a17:906:a00c:b0:a6f:d5b:20c3 with SMTP id
 a640c23a62f3a-a6f60de6224mr218424266b.74.1718382363143; 
 Fri, 14 Jun 2024 09:26:03 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHzQmLLGUZCen5JgLnI5gWKQDHthx7D51owufK6+9CtIhCYlLmjDTWwkrW9hamiU6dWK90BVA==
X-Received: by 2002:a17:906:a00c:b0:a6f:d5b:20c3 with SMTP id
 a640c23a62f3a-a6f60de6224mr218422866b.74.1718382362651; 
 Fri, 14 Jun 2024 09:26:02 -0700 (PDT)
Received: from shodan.l0w.de
 (p200300eeaf23e700741e2cf146769ab5.dip0.t-ipconnect.de.
 [2003:ee:af23:e700:741e:2cf1:4676:9ab5])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a6f57ed951dsm193511566b.196.2024.06.14.09.26.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Jun 2024 09:26:02 -0700 (PDT)
Date: Fri, 14 Jun 2024 18:26:00 +0200
From: Tobias Heider <tobias.heider@canonical.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 1/2] loader/efi/fdt: Add fdtdump command to access device
 tree
Message-ID: <vnue6r4qzzg6wx42e4yqrwfgr3e7pmgtr2hlnatbplmc7ex4er@ssnjgk3hewrj>
References: <20240612111229.737034-1-tobias.heider@canonical.com>
 <20240614160323.uy6wpkesyoz5z6xf@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240614160323.uy6wpkesyoz5z6xf@tomti.i.net-space.pl>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=tobias.heider@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.144,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdW4gMTQsIDIwMjQgYXQgMDY6MDM6MjNQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFdlZCwgSnVuIDEyLCAyMDI0IGF0IDAxOjEyOjI4UE0gKzAyMDAsIFRvYmlhcyBI
ZWlkZXIgd3JvdGU6Cj4gPiBUaGUgZmR0ZHVtcCBjb21tYW5kIGFsbG93cyBkdW1waW5nIGFyYml0
cmFyeSBkZXZpY2UgdHJlZSBwcm9wZXJ0aWVzCj4gPiBhbmQgc2F2aW5nIHRoZW0gdG8gYSB2YXJp
YWJsZSBzaW1pbGFyIHRvIHRoZSBzbWJpb3MgY29tbWFuZC4KPiA+Cj4gPiBUaGlzIGlzIHVzZWZ1
bCBpbiBzY3JpcHRzIHdoZXJlIGZ1cnRoZXIgYWN0aW9ucyBzdWNoIGFzIHNlbGVjdGluZyBhCj4g
PiBrZXJuZWwgb3IgbG9hZGluZyBhbm90aGVyIGRldmljZSB0cmVlIGRlcGVuZCBvbiB0aGUgY29t
cGF0aWJsZSBvcgo+ID4gbW9kZWwgdmFsdWVzIG9mIHRoZSBkZXZpY2UgdHJlZSBwcm92aWRlZCBi
eSB0aGUgZmlybXdhcmUuCj4gPgo+ID4gRm9yIG5vdyBvbmx5IHRoZSByb290IGxldmVsIHByb3Bl
cnRpZXMgb2YgdGhlIGR0YiBhcmUgZXhwb3NlZC4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBUb2Jp
YXMgSGVpZGVyIDx0b2JpYXMuaGVpZGVyQGNhbm9uaWNhbC5jb20+Cj4gPiAtLS0KPiA+ICBncnVi
LWNvcmUvbG9hZGVyL2VmaS9mZHQuYyB8IDUxICsrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKystCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDUwIGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvZmR0LmMgYi9n
cnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYwo+ID4gaW5kZXggNDM5OTY0YjljLi44ZmEwYjNiMDkg
MTAwNjQ0Cj4gPiAtLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9mZHQuYwo+ID4gKysrIGIvZ3J1
Yi1jb3JlL2xvYWRlci9lZmkvZmR0LmMKPiA+IEBAIC0xLDYgKzEsNyBAQAo+ID4gIC8qCj4gPiAg
ICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKPiA+ICAgKiAgQ29weXJpZ2h0
IChDKSAyMDEzLTIwMTUgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgo+ID4gKyAqICBD
b3B5cmlnaHQgKEMpIDIwMjQgICAgICAgQ2Fub25pY2FsLCBMdGQuCj4gPiAgICoKPiA+ICAgKiAg
R1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9k
aWZ5Cj4gPiAgICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVibGlj
IExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5Cj4gPiBAQCAtMTgsMTUgKzE5LDE4IEBACj4gPgo+ID4g
ICNpbmNsdWRlIDxncnViL2ZkdC5oPgo+ID4gICNpbmNsdWRlIDxncnViL21tLmg+Cj4gPiArI2lu
Y2x1ZGUgPGdydWIvZW52Lmg+Cj4gPiAgI2luY2x1ZGUgPGdydWIvZXJyLmg+Cj4gPiAgI2luY2x1
ZGUgPGdydWIvZGwuaD4KPiA+ICAjaW5jbHVkZSA8Z3J1Yi9jb21tYW5kLmg+Cj4gPiArI2luY2x1
ZGUgPGdydWIvZXh0Y21kLmg+Cj4gPiAgI2luY2x1ZGUgPGdydWIvZmlsZS5oPgo+ID4gICNpbmNs
dWRlIDxncnViL2VmaS9lZmkuaD4KPiA+ICAjaW5jbHVkZSA8Z3J1Yi9lZmkvZmR0bG9hZC5oPgo+
ID4gICNpbmNsdWRlIDxncnViL2VmaS9tZW1vcnkuaD4KPiA+ICAjaW5jbHVkZSA8Z3J1Yi9jcHUv
ZWZpL21lbW9yeS5oPgo+ID4KPiA+ICtzdGF0aWMgdm9pZCAqZndfZmR0Owo+ID4gIHN0YXRpYyB2
b2lkICpsb2FkZWRfZmR0Owo+ID4gIHN0YXRpYyB2b2lkICpmZHQ7Cj4gPgo+ID4gQEAgLTM2LDYg
KzQwLDEzIEBAIHN0YXRpYyB2b2lkICpmZHQ7Cj4gPiAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBzaXplb2YgKEZEVF9BRERSX0NFTExTX1NUUklORykgKyBcCj4gPiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBzaXplb2YgKEZEVF9TSVpFX0NFTExTX1NUUklORykpCj4gPgo+ID4g
K3N0YXRpYyBjb25zdCBzdHJ1Y3QgZ3J1Yl9hcmdfb3B0aW9uIG9wdGlvbnNfZmR0ZHVtcFtdID0g
ewo+ID4gKyAgeyJwcm9wIiwJJ3AnLCAwLCBOXygiR2V0IHByb3BlcnR5LiIpLCBOXygicHJvcCIp
LCBBUkdfVFlQRV9TVFJJTkd9LAo+ID4gKyAgeyJzZXQiLCAgICAgICAnXDAnLCAwLCBOXygiU3Rv
cmUgdGhlIHZhbHVlIGluIHRoZSBnaXZlbiB2YXJpYWJsZSBuYW1lLiIpLAo+ID4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICBOXygidmFyaWFibGUiKSwgQVJHX1RZUEVfU1RSSU5HfSwKPiA+ICsg
IHswLCAwLCAwLCAwLCAwLCAwfQo+ID4gK307Cj4gPiArCj4gPiAgdm9pZCAqCj4gPiAgZ3J1Yl9m
ZHRfbG9hZCAoZ3J1Yl9zaXplX3QgYWRkaXRpb25hbF9zaXplKQo+ID4gIHsKPiA+IEBAIC01MSw3
ICs2Miw3IEBAIGdydWJfZmR0X2xvYWQgKGdydWJfc2l6ZV90IGFkZGl0aW9uYWxfc2l6ZSkKPiA+
ICAgIGlmIChsb2FkZWRfZmR0KQo+ID4gICAgICByYXdfZmR0ID0gbG9hZGVkX2ZkdDsKPiA+ICAg
IGVsc2UKPiA+IC0gICAgcmF3X2ZkdCA9IGdydWJfZWZpX2dldF9maXJtd2FyZV9mZHQoKTsKPiA+
ICsgICAgcmF3X2ZkdCA9IGZ3X2ZkdDsKPiAKPiBUaGlzIGNoYW5nZSBzZWVtcyBzdXNwaWNpb3Vz
IGZvciBtZS4gQ291bGQgeW91IGV4cGxhaW4gd2h5IGl0IGlzIG5lZWRlZD8KClNpbmNlIEkgYWRk
ZWQgZ3J1Yl9lZmlfZ2V0X2Zpcm13YXJlX2ZkdCgpIHRvIG1vZHVsZSBpbml0IGZ1bmN0aW9uIGFu
ZCB0aGUKZGV2aWNlIHRyZWUgcGFzc2VkIGJ5IHRoZSBmaXJtd2FyZSBpcyBhIGZhaXJseSBzdGF0
aWMgcHJvcGVydHkgaXQgbWFkZQpzZW5zZSB0byBtZSB0byB1c2UgdGhlIGFkZHJlc3Mgd2UgaGF2
ZSBpbnN0ZWFkIG9mIHJlcmVhZGluZyBpdCBpbiBncnViX2ZkdF9sb2FkKCkuCgpJZiB5b3UgYXJl
IG1vcmUgY29tZm9ydGFibGUgaWYgSSBkb24ndCB0b3VjaCB0aGF0IGNvZGUgcGF0aCBJIGNhbiBk
cm9wIHRoYXQKY2hhbmdlIGFuZCBzaW1wbHkgcmVhZCBpdCB0d2ljZS4KCj4gCj4gPiAgICBpZiAo
cmF3X2ZkdCkKPiA+ICAgICAgICBzaXplID0gZ3J1Yl9mZHRfZ2V0X3RvdGFsc2l6ZSAocmF3X2Zk
dCk7Cj4gPiBAQCAtMTY3LDEwICsxNzgsNDcgQEAgb3V0Ogo+ID4gICAgcmV0dXJuIGdydWJfZXJy
bm87Cj4gPiAgfQo+ID4KPiA+ICtzdGF0aWMgZ3J1Yl9lcnJfdAo+ID4gK2dydWJfY21kX2ZkdGR1
bXAgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LAo+ID4gKyAgICAgICAgICAgICAgICAgaW50
IGFyZ2MgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAo+ID4gKyAgICAgICAgICAgICAgICAgY2hh
ciAqKmFyZ3YgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpKQo+ID4gK3sKPiA+ICsgIHN0cnVjdCBn
cnViX2FyZ19saXN0ICpzdGF0ZSA9IGN0eHQtPnN0YXRlOwo+ID4gKyAgY29uc3QgY2hhciAqdmFs
dWUgPSBOVUxMOwo+ID4gKwo+ID4gKyAgaWYgKGZ3X2ZkdCA9PSBOVUxMKQo+ID4gKyAgICAgIHJl
dHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9JTywKPiA+ICsgICAgICAgICAgICAgICAgICAgICAg
ICAgTl8oIk5vIGRldmljZSB0cmVlIGZvdW5kIikpOwo+ID4gKwo+ID4gKyAgaWYgKHN0YXRlWzBd
LnNldCkKPiA+ICsgICAgewo+ID4gKyAgICAgIHZhbHVlID0gZ3J1Yl9mZHRfZ2V0X3Byb3AoZndf
ZmR0LCAwLCBzdGF0ZVswXS5hcmcsIE5VTEwpOwo+IAo+IE1pc3Npbmcgc3BhY2UgYmVmb3JlICIo
Ii4KPiAKPiA+ICsgICAgfQo+IAo+IFBsZWFzZSBkcm9wIHJlZHVuZGFudCBjdXJseSBicmFjZXMu
CgpUaGFua3MgZm9yIHRoZSByZXZpZXcsIEknbGwgc2VuZCBhbiB1cGRhdGUgd2l0aCB0aG9zZSBm
aXhlZCBhbmQgdGhlIHR3byBjb21taXRzIG1lcmdlZC4KCj4gCj4gPiArICBpZiAodmFsdWUgPT0g
TlVMTCkKPiA+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwK
PiA+ICsgICAgICAgICAgICAgICAgICAgICAgIE5fKCJmYWlsZWQgdG8gcmV0cmlldmUgdGhlIHBy
b3AgZmllbGQiKSk7Cj4gPiArCj4gPiArICBpZiAoc3RhdGVbMV0uc2V0KQo+ID4gKyAgICBncnVi
X2Vudl9zZXQgKHN0YXRlWzFdLmFyZywgdmFsdWUpOwo+ID4gKyAgZWxzZQo+ID4gKyAgICBncnVi
X3ByaW50ZiAoIiVzXG4iLCB2YWx1ZSk7Cj4gPiArCj4gPiArICByZXR1cm4gR1JVQl9FUlJfTk9O
RTsKPiA+ICt9Cj4gCj4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
