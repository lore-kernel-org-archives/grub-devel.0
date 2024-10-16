Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3C128D1AD56
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 13:19:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t13vY-0007ZB-K4; Wed, 16 Oct 2024 09:19:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1t13vX-0007Z2-Ds
 for grub-devel@gnu.org; Wed, 16 Oct 2024 09:18:59 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1t13vV-0002Cc-OD
 for grub-devel@gnu.org; Wed, 16 Oct 2024 09:18:59 -0400
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com
 [209.85.160.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 9027B3F5B5
 for <grub-devel@gnu.org>; Wed, 16 Oct 2024 13:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1729084734;
 bh=ipVMVuY9K6OdDVONFFKdG3q+Rg56O5WQg5qmTq17Sqs=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=BU1WEBSCqYwS1yuUI16Ixbe0C2Defq0k5C3d91SQXeFRCQTBVRn8xh6sF3evGhBfu
 /xIPwQQohE6P6VUV5fdbORu9c6jnMpGgbbzPohd4HVe8UrzhtLYfLz5gSbpP+BPE5b
 KnA4gTQHJeL4X0HFFUKjrupjuRTzWyy7vwlcP/kywy6ltTs1y8yNE5qdJNH1zoh+Jg
 UBsGfmVTnZHMWfxXhgFeOIouV0e3oqy7swoUOEMX1IDDa9bAOvjiP1ymebYrp8X5ZN
 F/9/Kz+nQq8xZKgcRNUInqNHEakpkottD6FUNc7WoQT+3zrCtNzsM1zlKiQYr893yH
 58z4/aZtgKD+g==
Received: by mail-oa1-f71.google.com with SMTP id
 586e51a60fabf-286f532c9d5so6696187fac.2
 for <grub-devel@gnu.org>; Wed, 16 Oct 2024 06:18:54 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729084733; x=1729689533;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ipVMVuY9K6OdDVONFFKdG3q+Rg56O5WQg5qmTq17Sqs=;
 b=gun8NQFpCEfScMCnlmhhpEy1A4RN6/w958EJbGwvzWL68qS5mx8Yo2CNdaOhUjhQcU
 JFO5jMDXd1N/K7ngMR6iRO5HLnOkeQ8mL2QjEONa6m7SYkpBzIiQxsMWLNX3GOaEHUkU
 WPn0jC0sv+hrNyBuF/usvoa6eNp9LJI/p7I3Mlfn69U60pbZ26HVc+K9TZAy2z3yJhsY
 KGH5rul6xCW1orYssvKbJ7ZEzJvgCNZ8pTTiz7DFIetdAtpxCAaWuJYehAkrEmVU9rjX
 8C8gwogKMt+9TXiLbDwo+gtQU7U002eFiHWV+u0dsbNRMVMDOoAqpvs7Qe+O2XcE4OAw
 y11Q==
X-Gm-Message-State: AOJu0YwXrgSIHcJcCcXb1/PrpWf6Dtnxfd52dLZi2PX6sU96+CX303FY
 +EJEikSf1iFdX/maX8PSVr/aRziU9ekGqrlggJsK61qD8EBkKyAr3wejIcb0OkadaeRpOicIZ8S
 ckrPknYbZ16OP/CsUJ8FcIlGIWbOhEhecezfM7oGcx3/yq4yETbV98voaPROh0qqYTLXVBmN5Qh
 4uQbQEC2tu8SW4iTZYBHmKVbJYDeMS2n3sLf5AlEQ=
X-Received: by 2002:a05:6871:294:b0:278:1d21:2b34 with SMTP id
 586e51a60fabf-28887391444mr10026299fac.27.1729084733469; 
 Wed, 16 Oct 2024 06:18:53 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFoayLTH4eNXpLSbhXd/csF3is4n9vRpnqPu55phqOUiLFxfBQ66CV8Gj/aI6eKV76UporWtECeSjyPtNOPN+w=
X-Received: by 2002:a05:6871:294:b0:278:1d21:2b34 with SMTP id
 586e51a60fabf-28887391444mr10026280fac.27.1729084733149; Wed, 16 Oct 2024
 06:18:53 -0700 (PDT)
MIME-Version: 1.0
References: <294f651987887311ce4632ab3a5ec43cb00aaf74.camel@kernel.crashing.org>
In-Reply-To: <294f651987887311ce4632ab3a5ec43cb00aaf74.camel@kernel.crashing.org>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Wed, 16 Oct 2024 14:18:42 +0100
Message-ID: <CAAfJHtp0HecQpkkYf62ZJCT92nWEg7VqN5f_ZopsuW59xk4-XA@mail.gmail.com>
Subject: Re: [PATCH] acpi: Fix out of bounds access in
 grub_acpi_xsdt_find_table()
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: grub-devel@gnu.org, Adam Williamson <awilliam@redhat.com>, 
 Daniel Kiper <dkiper@net-space.pl>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.038,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

V2UgaGF2ZSByZXZlcnRlZCB0aGUgU1BDUiB0YWJsZSBwYXRjaGVzIGluIERlYmlhbiBkdWUgdG8g
Y3Jhc2hlcywgSQpndWVzcyB0aGlzIG1pZ2h0IGhhdmUgYmVlbiB0aGUgcmVhc29uLgoKT24gV2Vk
LCBPY3QgMTYsIDIwMjQgYXQgNjoyMOKAr0FNIEJlbmphbWluIEhlcnJlbnNjaG1pZHQKPGJlbmhA
a2VybmVsLmNyYXNoaW5nLm9yZz4gd3JvdGU6Cj4KPiBUaGUgY2FsY3VsYXRpb24gb2YgdGhlIHNp
emUgb2YgdGhlIHRhYmxlIHdhcyBpbmNvcnJlY3QgKGNvcHkvcGFzdGEgZnJvbQo+IGdydWJfYWNw
aV9yc2R0X2ZpbmRfdGFibGUoKSBJIGFzc3VtZS4uLikuIFRoZSBlbnRyaWVzIGFyZSA2NC1iaXQg
bG9uZy4KPgo+IFRoaXMgY2F1c2VzIHVzIHRvIGFjY2VzcyBiZXlvbmQgdGhlIGVuZCBvZiB0aGUg
dGFibGUgd2hpY2ggaXMgY2F1c2luZwo+IGNyYXNoZXMgZHVyaW5nIGJvb3Qgb24gc29tZSBzeXN0
ZW1zLiBUeXBpY2FsbHkgdGhpcyBpcyBjYXVzaW5nIGEgY3Jhc2gKPiBvbiBWTVdhcmUgd2hlbiB1
c2luZyBVRUZJIGFuZCBlbmFibGluZyBzZXJpYWwgYXV0b2RldGVjdGlvbiwgYXMKPgo+IGdydWJf
YWNwaV9maW5kX3RhYmxlIChHUlVCX0FDUElfU1BDUl9TSUdOQVRVUkUpOwo+Cj4gV2lsbCBnb2Vz
IHBhc3QgdGhlIGVuZCBvZiB0aGUgdGFibGUgKHRoZSBTUENSIHRhYmxlIGRvZXNuJ3QgZXhpdHMp
Cj4KPiBTaWduZWQtb2ZmLWJ5OiBCZW5qYW1pbiBIZXJyZW5zY2htaWR0IDxiZW5oQGtlcm5lbC5j
cmFzaGluZy5vcmc+Cj4gLS0tCj4gIGdydWItY29yZS9rZXJuL2FjcGkuYyB8IDIgKy0KPiAgMSBm
aWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2tlcm4vYWNwaS5jIGIvZ3J1Yi1jb3JlL2tlcm4vYWNwaS5jCj4gaW5kZXgg
NDhkZWQ0ZTJlLi44ZmYwODM1ZDUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vYWNwaS5j
Cj4gKysrIGIvZ3J1Yi1jb3JlL2tlcm4vYWNwaS5jCj4gQEAgLTc1LDcgKzc1LDcgQEAgZ3J1Yl9h
Y3BpX3hzZHRfZmluZF90YWJsZSAoc3RydWN0Cj4gZ3J1Yl9hY3BpX3RhYmxlX2hlYWRlciAqeHNk
dCwgY29uc3QgY2hhciAqc2lnKQo+ICAgICAgcmV0dXJuIDA7Cj4KPiAgICBwdHIgPSAoZ3J1Yl91
bmFsaWduZWRfdWludDY0X3QgKikgKHhzZHQgKyAxKTsKPiAtICBzID0gKHhzZHQtPmxlbmd0aCAt
IHNpemVvZiAoKnhzZHQpKSAvIHNpemVvZiAoZ3J1Yl91aW50MzJfdCk7Cj4gKyAgcyA9ICh4c2R0
LT5sZW5ndGggLSBzaXplb2YgKCp4c2R0KSkgLyBzaXplb2YgKGdydWJfdWludDY0X3QpOwo+ICAg
IGZvciAoOyBzOyBzLS0sIHB0cisrKQo+ICAgICAgewo+ICAgICAgICBzdHJ1Y3QgZ3J1Yl9hY3Bp
X3RhYmxlX2hlYWRlciAqdGJsOwo+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
