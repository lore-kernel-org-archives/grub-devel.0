Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 610A3C52D7B
	for <grub-devel@archiver.kernel.org>; Thu,  8 Aug 2024 15:47:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sc5M3-0002kh-TZ; Thu, 08 Aug 2024 11:47:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1sc5M2-0002kS-DA
 for grub-devel@gnu.org; Thu, 08 Aug 2024 11:47:06 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tobias.heider@canonical.com>)
 id 1sc5Lz-0008Ah-Vi
 for grub-devel@gnu.org; Thu, 08 Aug 2024 11:47:06 -0400
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id A223C3F17F
 for <grub-devel@gnu.org>; Thu,  8 Aug 2024 15:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1723132021;
 bh=Ua+W+QJ8ce1/6Du7VvFXWHsbzOXoOepis9l2Iloten4=;
 h=Date:From:To:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=QjV3vi2ds/6P/XdIiI+KlkVC6bY3t93ZJPKmE753eTDrqBcAljm81+qJCKlY/RPZe
 QkJfdxlt1VjwUK6qI2XDAi8Gs1Zs6Mz2YLVduj4UCNbRlCqdLYri4VzXA4vvS7Kire
 2NCc68hYBqybJP6QZD1Dm2Q/ZuBgSaZSglqVHu7gamRbQJKkE5Q74Sk4lh6t8JVEDi
 bxEtyKbwVpb3vqQ/J37tUAeTzVkKbNEfWFAAHTK3SA5Ev3JyetEAOYqq/c054Z72Ms
 Ir/5CYZ0SmvBxIbhdPKaPWQ034j4/isZANRp6Dk43YvtE9lMaWlmajF7Nx230CErwl
 9qjWVx4JihFxw==
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-a7ab644746eso87174766b.1
 for <grub-devel@gnu.org>; Thu, 08 Aug 2024 08:47:01 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723132021; x=1723736821;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ua+W+QJ8ce1/6Du7VvFXWHsbzOXoOepis9l2Iloten4=;
 b=hC35RkCgzaQuKgUGNtAan3QVh3xaFIDSr5rX827dEr8QMb5xvrPc34c3YrMjIabnFg
 qCd7N6SRcuqxOurRy5od6PSg0gMKwQ9w2KLdZ9m+oH+PUL4IXl7OcOFC+lacl7jRw5GB
 RwthQQ0OGvNHxwC2Vqz3MjlaqIv9i+pbD1yHYQa9JWIhnDy5mIeLQp/G6HO3t59vyWhb
 9EfAXtRF/I2c2pwayNymw24fqn+fQ0QfqZNTocXktvHOiG1ZRM+yQiNkKSBbQuYlW7cz
 kMAZHmivbFz6l6ebJVBp6LBizA0Gi/Xot+B9OsrxUTyzIeSl+B36/GkBD4t4Enar8wA7
 jgzQ==
X-Gm-Message-State: AOJu0YxUhfDtFEE+JuN+PUYRbLt/F6kYLNf/tb/Sz/rwf33Kk/OKc9Va
 +bIoDRzVK7xDh17n67imaMUTWayPHVPvxRRRdDt3zcDGc97KWhSPdbm5aE2MfL6w5sZyrNN1d26
 FwSbAEQPpPOOSi3rnceiPHgTsecSpJM3+JqXqv3hypiLL6+Di58RTcgHmvdDgjy3AjauIk+LJKe
 M=
X-Received: by 2002:a17:907:f1ca:b0:a7a:ab8a:38f with SMTP id
 a640c23a62f3a-a8090db5855mr177701566b.41.1723132021123; 
 Thu, 08 Aug 2024 08:47:01 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGmHTHePIYJukoMkMkFmBNxHyIPR6e8VBTJERr9qQbaciFk+yRFaqjYbT2Qf8KxGXRbCPgRXw==
X-Received: by 2002:a17:907:f1ca:b0:a7a:ab8a:38f with SMTP id
 a640c23a62f3a-a8090db5855mr177699466b.41.1723132020616; 
 Thu, 08 Aug 2024 08:47:00 -0700 (PDT)
Received: from shodan.l0w.de
 (p200300eeaf1d08006311238b970e59d0.dip0.t-ipconnect.de.
 [2003:ee:af1d:800:6311:238b:970e:59d0])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a7dc9bcc86asm750866766b.28.2024.08.08.08.47.00
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 08 Aug 2024 08:47:00 -0700 (PDT)
Date: Thu, 8 Aug 2024 17:46:58 +0200
From: Tobias Heider <tobias.heider@canonical.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH 2/2] fdtdump: add optional node argument to access nested
 properties
Message-ID: <n7ousxyslx5hlrxvanjazxzcw44zjdat7yibash5jcyobhzrjm@sihbnshcejuv>
References: <20240808153747.121030-1-tobias.heider@canonical.com>
 <20240808153747.121030-2-tobias.heider@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240808153747.121030-2-tobias.heider@canonical.com>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=tobias.heider@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.141,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBBdWcgMDgsIDIwMjQgYXQgMDU6Mzc6NDdQTSArMDIwMCwgVG9iaWFzIEhlaWRlciB3
cm90ZToKPiBGcm9tOiBUb2JpYXMgSGVpZGVyIDxtZUB0b2JoZS5kZT4KClRoaXMgd2FzIGFsc28g
bWVhbnQgdG8gYmUgIkZyb206IFRvYmlhcyBIZWlkZXIgPHRvYmlhcy5oZWlkZXJAY2Fub25pY2Fs
LmNvbT4iLgoKPiAKPiBXaXRoIHRoaXMgY2hhbmdlIGl0IGlzIHBvc3NpYmxlIHRvIGFjY2VzcyBw
cm9wZXJ0aWVzIGluIHN1Ym5vZGVzCj4gdXNpbmcgdGhlIC1uIGFyZ3VtZW50IGFzIGluICdmZHRk
dW1wIC1uIGNob3NlbiAtcCBzdGRvdXQtcGF0aCcuCj4gSXQgaXMgYWxzbyBwb3NzaWJsZSB0byBh
Y2Nlc3MgZGVlcGVyIG5lc3RlZCBwcm9wZXJ0aWVzIGJ5IHBhc3NpbmcKPiBhIHBhdGggc2VwYXJh
dGVkIGJ5ICcvJyBzdWNoIGFzICdmZHRkdW1wIC1uIHBhdGgvdG8vbm9kZScKPiAKPiBTaWduZWQt
b2ZmLWJ5OiBUb2JpYXMgSGVpZGVyIDx0b2JpYXMuaGVpZGVyQGNhbm9uaWNhbC5jb20+Cj4gLS0t
Cj4gIGRvY3MvZ3J1Yi50ZXhpICAgICAgICAgICAgIHwgIDYgKysrKystCj4gIGdydWItY29yZS9s
b2FkZXIvZWZpL2ZkdC5jIHwgMzIgKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0KPiAg
MiBmaWxlcyBjaGFuZ2VkLCAzMCBpbnNlcnRpb25zKCspLCA4IGRlbGV0aW9ucygtKQo+IAo+IGRp
ZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCj4gaW5kZXggYTA1MGRj
MGZjLi4wNmQ0MWZhMDMgMTAwNjQ0Cj4gLS0tIGEvZG9jcy9ncnViLnRleGkKPiArKysgYi9kb2Nz
L2dydWIudGV4aQo+IEBAIC00OTA5LDEzICs0OTA5LDE3IEBAIHN1Y2ggYXMgQGNvZGV7aWZ9IGFu
ZCBAY29kZXt3aGlsZX0gKEBweHJlZntTaGVsbC1saWtlIHNjcmlwdGluZ30pLgo+ICBAc3Vic2Vj
dGlvbiBmZHRkdW1wCj4gIAo+ICBAZGVmZm4gQ29tbWFuZCBmZHRkdW1wIEAKPiArIFtAb3B0aW9u
ey0tbm9kZX0gQHZhcntub2RlfV0gQAo+ICAgW0BvcHRpb257LS1wcm9wfSBAdmFye3Byb3B9XSBA
Cj4gICBbQG9wdGlvbnstLXNldH0gQHZhcnt2YXJpYWJsZX1dCj4gIFJldHJpZXZlIGRldmljZSB0
cmVlIGluZm9ybWF0aW9uLgo+ICAKPiAgVGhlIEBjb21tYW5ke2ZkdGR1bXB9IGNvbW1hbmQgcmV0
dXJucyB0aGUgdmFsdWUgb2YgYSBwcm9wZXJ0eSBpbiB0aGUgZGV2aWNlCj4gIHRyZWUgcHJvdmlk
ZWQgYnkgdGhlIGZpcm13YXJlLiAgVGhlIEBvcHRpb257LS1wcm9wfSBvcHRpb24gZGV0ZXJtaW5l
cyB3aGljaAo+IC1wcm9wZXJ0eSB0byBzZWxlY3QuCj4gK3Byb3BlcnR5IHRvIHNlbGVjdC4gQnkg
ZGVmYXVsdCBmZHRkdW1wIHJldHVybnMgcHJvcGVydGllcyBmcm9tIHRoZSByb290IG9mCj4gK3Ro
ZSBkZXZpY2UgdHJlZSB1bmxlc3MgYSBkaWZmZXJlbnQgQHZhcntub2RlfSBpcyBzcGVjaWZpZWQg
d2l0aCB0aGUKPiArQG9wdGlvbnstLW5vZGV9IG9wdGlvbi4gQHZhcntub2RlfSBjYW4gYmUgdGhl
IG5hbWUgb2YgYSByb290IHN1Ym5vZGUgb3IgYSBwYXRoCj4gK2Zyb20gdGhlIHJvb3Qgc2VwYXJh
dGVkIGJ5ICcvJyBmb3IgZGVlcGVyIG5lc3RlZCBub2Rlcy4KPiAgCj4gIFRoZSBkZWZhdWx0IGFj
dGlvbiBpcyB0byBwcmludCB0aGUgdmFsdWUgb2YgdGhlIHJlcXVlc3RlZCBmaWVsZCB0byB0aGUg
Y29uc29sZSwKPiAgYnV0IGEgdmFyaWFibGUgbmFtZSBjYW4gYmUgc3BlY2lmaWVkIHdpdGggQG9w
dGlvbnstLXNldH0gdG8gc3RvcmUgdGhlIHZhbHVlCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9s
b2FkZXIvZWZpL2ZkdC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvZmR0LmMKPiBpbmRleCBiNDNm
ZjczMGQuLjczMTlhZjBlOSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9mZHQu
Ywo+ICsrKyBiL2dydWItY29yZS9sb2FkZXIvZWZpL2ZkdC5jCj4gQEAgLTQwLDYgKzQwLDcgQEAg
c3RhdGljIHZvaWQgKmZkdDsKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzaXplb2Yg
KEZEVF9TSVpFX0NFTExTX1NUUklORykpCj4gIAo+ICBzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJf
YXJnX29wdGlvbiBvcHRpb25zX2ZkdGR1bXBbXSA9IHsKPiArICB7Im5vZGUiLAknbicsIDAsIE5f
KCJEZXZpY2UgdHJlZSBub2RlLiIpLCBOXygibm9kZSIpLCBBUkdfVFlQRV9TVFJJTkd9LAo+ICAg
IHsicHJvcCIsCSdwJywgMCwgTl8oIkdldCBwcm9wZXJ0eS4iKSwgTl8oInByb3AiKSwgQVJHX1RZ
UEVfU1RSSU5HfSwKPiAgICB7InNldCIsICAgICAgICdcMCcsIDAsIE5fKCJTdG9yZSB0aGUgdmFs
dWUgaW4gdGhlIGdpdmVuIHZhcmlhYmxlIG5hbWUuIiksCj4gICAgICAgICAgICAgICAgICAgICAg
ICAgICBOXygidmFyaWFibGUiKSwgQVJHX1RZUEVfU1RSSU5HfSwKPiBAQCAtMTg0LDE3ICsxODUs
MzQgQEAgZ3J1Yl9jbWRfZmR0ZHVtcCAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsCj4gIHsK
PiAgICBzdHJ1Y3QgZ3J1Yl9hcmdfbGlzdCAqc3RhdGUgPSBjdHh0LT5zdGF0ZTsKPiAgICBjb25z
dCB1bnNpZ25lZCBjaGFyICp2YWx1ZSA9IE5VTEw7Cj4gLSAgY2hhciAqc3RyOwo+ICsgIGNoYXIg
Km5vZGVfbmFtZSwgKnN0ciwgKnA7Cj4gICAgdm9pZCAqZndfZmR0Owo+ICAgIGdydWJfdWludDMy
X3QgbGVuOwo+ICsgIGludCBub2RlID0gMDsKPiAgCj4gICAgZndfZmR0ID0gZ3J1Yl9lZmlfZ2V0
X2Zpcm13YXJlX2ZkdCAoKTsKPiAgICBpZiAoZndfZmR0ID09IE5VTEwpCj4gLSAgICAgIHJldHVy
biBncnViX2Vycm9yIChHUlVCX0VSUl9JTywKPiAtICAgICAgICAgICAgICAgICAgICAgICAgIE5f
KCJObyBkZXZpY2UgdHJlZSBmb3VuZCIpKTsKPiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVC
X0VSUl9JTywgTl8oIk5vIGRldmljZSB0cmVlIGZvdW5kIikpOwo+ICAKPiAgICBpZiAoc3RhdGVb
MF0uc2V0KQo+IC0gICAgICB2YWx1ZSA9IGdydWJfZmR0X2dldF9wcm9wIChmd19mZHQsIDAsIHN0
YXRlWzBdLmFyZywgJmxlbik7Cj4gKyAgICB7Cj4gKyAgICAgIG5vZGVfbmFtZSA9IHN0YXRlWzBd
LmFyZzsKPiArICAgICAgd2hpbGUgKChwID0gZ3J1Yl9zdHJjaHIgKG5vZGVfbmFtZSwgJy8nKSkg
IT0gTlVMTCkgewo+ICsgICAgICAgICpwID0gJ1wwJzsKPiArCj4gKyAgICAgICAgbm9kZSA9IGdy
dWJfZmR0X2ZpbmRfc3Vibm9kZSAoZndfZmR0LCBub2RlLCBub2RlX25hbWUpOwo+ICsgICAgICAg
IGlmIChub2RlIDwgMSkKPiArICAgICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9J
TywgTl8oImZhaWxlZCB0byBmaW5kIG5vZGUgaW4gZmR0IikpOwo+ICsKPiArICAgICAgICBub2Rl
X25hbWUgPSArK3A7Cj4gKyAgICAgIH0KPiArICAgICAgbm9kZSA9IGdydWJfZmR0X2ZpbmRfc3Vi
bm9kZSAoZndfZmR0LCBub2RlLCBub2RlX25hbWUpOwo+ICsgICAgICBpZiAobm9kZSA8IDEpCj4g
KyAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0lPLCBOXygiZmFpbGVkIHRvIGZp
bmQgbm9kZSBpbiBmZHQiKSk7Cj4gKyAgICB9Cj4gKwo+ICsgIGlmIChzdGF0ZVsxXS5zZXQpCj4g
KyAgICB2YWx1ZSA9IGdydWJfZmR0X2dldF9wcm9wIChmd19mZHQsIG5vZGUsIHN0YXRlWzFdLmFy
ZywgJmxlbik7Cj4gIAo+ICAgIGlmICh2YWx1ZSA9PSBOVUxMKQo+ICAgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwKPiBAQCAtMjA0LDggKzIyMiw4IEBAIGdydWJf
Y21kX2ZkdGR1bXAgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LAo+ICAgIGlmIChzdHIgPT0g
TlVMTCkKPiAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9JTywgTl8oIkZhaWxlZCB0
byBwcmludCBzdHJpbmciKSk7Cj4gIAo+IC0gIGlmIChzdGF0ZVsxXS5zZXQpCj4gLSAgICBncnVi
X2Vudl9zZXQgKHN0YXRlWzFdLmFyZywgc3RyKTsKPiArICBpZiAoc3RhdGVbMl0uc2V0KQo+ICsg
ICAgZ3J1Yl9lbnZfc2V0IChzdGF0ZVsyXS5hcmcsIHN0cik7Cj4gICAgZWxzZQo+ICAgICAgZ3J1
Yl9wcmludGYgKCIlcyIsIHN0cik7Cj4gIAo+IEBAIC0yMjAsNyArMjM4LDcgQEAgR1JVQl9NT0Rf
SU5JVCAoZmR0KQo+ICB7Cj4gICAgY21kX2ZkdGR1bXAgPQo+ICAgICAgZ3J1Yl9yZWdpc3Rlcl9l
eHRjbWQgKCJmZHRkdW1wIiwgZ3J1Yl9jbWRfZmR0ZHVtcCwgMCwKPiAtICAgICAgICAgICAgICAg
ICAgICAgICAgICBOXygiWy1wXSBbLS1zZXQgdmFyaWFibGVdIiksCj4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgTl8oIlstbl0gWy1wXSBbLS1zZXQgdmFyaWFibGVdIiksCj4gICAgICAgICAg
ICAgICAgICAgICAgICAgICAgTl8oIlJldHJpZXZlIGRldmljZSB0cmVlIGluZm9ybWF0aW9uLiIp
LAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgIG9wdGlvbnNfZmR0ZHVtcCk7Cj4gICAgY21k
X2RldmljZXRyZWUgPQo+IC0tIAo+IDIuNDMuMAo+IAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
