Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 93FE3C10DC1
	for <grub-devel@archiver.kernel.org>; Fri,  8 Dec 2023 17:31:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rBegK-0004oL-3f; Fri, 08 Dec 2023 12:30:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1rBeg1-0004iy-Ht
 for grub-devel@gnu.org; Fri, 08 Dec 2023 12:30:13 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1rBeft-00033y-NF
 for grub-devel@gnu.org; Fri, 08 Dec 2023 12:30:12 -0500
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id B48BA3F62F
 for <grub-devel@gnu.org>; Fri,  8 Dec 2023 17:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1702056597;
 bh=/2oPXvYKr+TYa5svFvKJrsm+/ozDG/M8X1I5cMxoDzE=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=cX8ree9FOwxvHLhtVBL1qZLSl7s6Ju4CVaUBr1rdfFWtd/hsFPsv2KkU2ccW02llS
 JtY8kzs1DQjKTb95oFogkGGsnEj+WMjdZAoBSKRU1qGp1VSWs5rAgDX+s7aNePCHcl
 apTPCoFsuUTs2zTcKvvrNFaBH9RkeC9qaoG+CA1bcZMN7EBszmE1ELrXgw150YlGkO
 f6KECpAfIBAkgj+XcnkJ8rjw0kiGe3GX++kctwIGjOMHRci9RIMDaWyPEmyehjhIcY
 9ChTzhGGc0g25SNnlFoeYUYn269LJjjrYCnDiSPu7ky9m/jqpMVzEoA9z6e1j7TohF
 Q0AKW0/8pwtrw==
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-2ca26684e51so18595161fa.3
 for <grub-devel@gnu.org>; Fri, 08 Dec 2023 09:29:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702056595; x=1702661395;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=/2oPXvYKr+TYa5svFvKJrsm+/ozDG/M8X1I5cMxoDzE=;
 b=iMAdhwnAvW0eMjJLp6KBs/wyg7VyOigwGDNEWSeSzjOdut2q1aIEGKZqCcSVAlRyMa
 tsuL1JInKbbtIo8WZirndtv6uI66H4AybBfBeJ18+jAHohZTVYFQ78ynHWJS0Ow6/tpN
 yqXnOQ0oUgzzAICE33NVVlzZRuhMeTezOZoRxi1fj4KotvhW/39PoABgrDBhjVZ6zZbe
 9s8WyLv7n5U9WOpDKoKYOT7OZ2P4dPdhcqa+K13T49H6TH5og2SKGQSngfZCgvbmIiOs
 mFlZZsgsFqZ2V3rVDSf9hONma/TVtDjnj37E0c06BBMZF/i6BhlUz9Krczip4YyFuLJM
 52Hw==
X-Gm-Message-State: AOJu0YxGLIWCGsgvSoW17tVkfYq18rFL5IT7/KO0M2R6vOo1bP8kIvjR
 zohV50p2Pg/1U41Pp0dQRpkSEOHuPv1saBIhMAbsAxFzArhZnwX4q0zbrkdQ3CAZb8z1Hr/Abkg
 237jFSlRDHAgquAmQ3+ATW8N/gRgrm7ULI0DdHUw=
X-Received: by 2002:a2e:9c83:0:b0:2ca:24cf:5b2d with SMTP id
 x3-20020a2e9c83000000b002ca24cf5b2dmr154254lji.14.1702056595270; 
 Fri, 08 Dec 2023 09:29:55 -0800 (PST)
X-Google-Smtp-Source: AGHT+IGF3uLwrDl6p3qIaYerFeExDaI8Nqq6Zlgjxl6S3uZfr0LRrX1qg+YRII0zxjc3ZPmmy2hdqA==
X-Received: by 2002:a2e:9c83:0:b0:2ca:24cf:5b2d with SMTP id
 x3-20020a2e9c83000000b002ca24cf5b2dmr154251lji.14.1702056594940; 
 Fri, 08 Dec 2023 09:29:54 -0800 (PST)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::ca91])
 by smtp.gmail.com with ESMTPSA id
 ld4-20020a1709079c0400b00a1df88cc7c0sm1219288ejc.182.2023.12.08.09.29.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 08 Dec 2023 09:29:54 -0800 (PST)
Date: Fri, 8 Dec 2023 18:29:52 +0100
From: Julian Andres Klode <julian.klode@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Oliver Steffen <osteffen@redhat.com>, Olaf Hering <olaf@aepfle.de>,
 Daniel Axtens <dja@axtens.net>, Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>
Subject: Re: [PATCH v3 1/3] Allow explicit module dependencies
Message-ID: <20231208172952.d6e34mhgg6ijoklu@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20231116153740.23512-1-osteffen@redhat.com>
 <20231116153740.23512-2-osteffen@redhat.com>
 <20231206091906.3da4f6b5.olaf@aepfle.de>
 <20231206152453.ybgu63aituntxmyb@tomti.i.net-space.pl>
 <20231206163929.64c90fca.olaf@aepfle.de>
 <20231206163953.4et3yfdcn5nclngc@tomti.i.net-space.pl>
 <20231208122037.cdmdbxctlswxvtsn@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231208122037.cdmdbxctlswxvtsn@tomti.i.net-space.pl>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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

T24gRnJpLCBEZWMgMDgsIDIwMjMgYXQgMDE6MjA6MzdQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFdlZCwgRGVjIDA2LCAyMDIzIGF0IDA1OjM5OjUzUE0gKzAxMDAsIERhbmllbCBL
aXBlciB3cm90ZToKPiA+IE9uIFdlZCwgRGVjIDA2LCAyMDIzIGF0IDA0OjM5OjI5UE0gKzAxMDAs
IE9sYWYgSGVyaW5nIHdyb3RlOgo+ID4gPiBXZWQsIDYgRGVjIDIwMjMgMTY6MjQ6NTMgKzAxMDAg
RGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPjoKPiA+ID4KPiA+ID4gPiBDb3VsZCB5
b3UgcHJvdmlkZSB1cyBleGFjdCBzdGVwcyB0byByZXByb2R1Y2UgdGhlIHByb2JsZW0/Cj4gPiA+
Cj4gPiA+IFNvbWV0aGluZyBsaWtlIHRoaXM/Cj4gPiA+Cj4gPiA+IG1rZGlyIC5iCj4gPiA+IGNk
ICRfCj4gPiA+IC4uL2dydWItc3JjLWRpci9jb25maWd1cmUgW29wdGlvbnNdCj4gPgo+ID4gVWdo
LCB5ZWFoLCB0aGUgZmlsZSBpcyBtaXNzaW5nIGluIHRoaXMgY2FzZS4gT2xpdmVyLCBjb3VsZCB5
b3UgZml4IHRoYXQ/Cj4gPgo+ID4gPiBBIGJyaWVmIGxvb2sgYXQgdGhlIHNvdXJjZXMgaW5kaWNh
dGVzIHRoZSBuZXcgZmlsZSBjb3VsZCBiZSBnZW5lcmF0ZWQgZHVyaW5nIGJ1aWxkLCB3aXRoICJl
Y2hvIGNvbnRlbnQgPiAkQCIuCj4gPgo+ID4gT3IgY29weSBvcmlnaW5hbCBmaWxlLi4uIEJ1dCBn
ZW5lcmF0aW9uIGNhbiBiZSBhIGJpdCBtb3JlIHVuaXZlcnNhbC4uLgo+IAo+IE9saXZlciwgcGlu
Zz8KPiAKPiBJIHJlYWxseSB3YW50IHRvIGN1dCByZWxlYXNlIG5leHQgd2VlayBhbmQgdGhpcyBp
cyBhIGJsb2NrZXIuLi4KCk1hdGUganVzdCBwb3N0ZWQKCltQQVRDSF0gZ3J1Yi1jb3JlL01ha2Vm
aWxlLmFtOiBNYWtlIHBhdGggdG8gZXh0cmFfZGVwcy5sc3QgcmVsYXRpdmUgdG8KJCh0b3Bfc3Jj
ZGlyKS9ncnViLWNvcmUKCndoaWNoIHNob3VsZCByZXNvbHZlIHRoaXMgaXNzdWUuCgotLSAKZGVi
aWFuIGRldmVsb3BlciAtIGRlYi5saS9qYWsgfCBqYWstbGludXgub3JnIC0gZnJlZSBzb2Z0d2Fy
ZSBkZXYKdWJ1bnR1IGNvcmUgZGV2ZWxvcGVyICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
aSBzcGVhayBkZSwgZW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
