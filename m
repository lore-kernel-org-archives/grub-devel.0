Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 733C7C27C4F
	for <grub-devel@archiver.kernel.org>; Mon,  1 Jul 2024 02:20:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sO6dl-0004fp-3v; Sun, 30 Jun 2024 22:19:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sO6di-0004fa-3z
 for grub-devel@gnu.org; Sun, 30 Jun 2024 22:19:34 -0400
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1sO6dg-0007Tq-In
 for grub-devel@gnu.org; Sun, 30 Jun 2024 22:19:33 -0400
Received: by mail-lj1-x22e.google.com with SMTP id
 38308e7fff4ca-2ee4ae13aabso25678901fa.2
 for <grub-devel@gnu.org>; Sun, 30 Jun 2024 19:19:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1719800369; x=1720405169; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=Rn+d31nHdoVjoTi3YO67oU4aIunZJccXY+dev0/kLDk=;
 b=Ttf7DazaZEJ1NKrdp1GY6CS4+JgQMO1/8k1MQIlE952Be9a4fQ5KhoS0y3vP5lj4/J
 pr+SJ6US4F1KxCpV++d5pqkOcAOmO1afJlVk8YWuuKpeFV28IGvPc0XN6CBKJoVtT6fE
 R/LnPnjG6eVdiXnq2gkGQGOKxyXJM1NiCaB+fb17KZ4OG41LNtrmJzkxczIuaGnQo2RN
 XaJq8Tlnu2xO8c5d0gQPE/qqZFZYKaeOrgMQZ0JOu9/fVIRpm6mwah37yx+DSz1PfYTw
 ocIePqBn5mCdgJS/0pRDd8xiB5A/aMtIYYlyGL0Qu574L75GSP9l2937sLq/paqm2//r
 KUBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1719800369; x=1720405169;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Rn+d31nHdoVjoTi3YO67oU4aIunZJccXY+dev0/kLDk=;
 b=nPzxDMz475AApIegZ34jAZr44X7ZPTT29UagZg5YhnTlgTycYd5gh+EtTnoW79dCId
 wTS6rrAo77IK8+A63UQsf07157cdH/S80Yz/ltAHhN6RL71i+ZGl9zDj6Bou0507rGF2
 89PFpmZv5QZpODPtXoLdjBi3UtWl9A7X05AxDaVN+l8NV3DAmrAXeUQnIID7usLyUJx/
 +MomauvGvEFN5Y5YvrhUEDFfzgT4DToFPs3bO48BB3jTZkJS8PxPXFNakfSw/tbD7YLP
 dUnlJ3iB4ehfIKjeWqBK0MeUCf1w2BX9h1cphxKrOUOrpKcaU0qrthscPV6dD0+tMSmF
 bsUg==
X-Gm-Message-State: AOJu0YzhLcRc8xyW2tvjWVnpNqzTRMhBDgBi8IvRe9RZVTua8ESNMaxB
 D64vI85BvWOGTJfcmz/4KKtvDBHkq4xP3LDDOUR807mj8RkYN2QrONAwtziPNVdqDkOBvBi9Oti
 Y
X-Google-Smtp-Source: AGHT+IGREIOd1OhRjobLkHVhhoXk2Zl3KghtJWOoxU2xoEPLpzdLz8EwNwD/SsTs/gkBuZ/xLOSjLQ==
X-Received: by 2002:a2e:bc84:0:b0:2ee:5b97:ebcb with SMTP id
 38308e7fff4ca-2ee5e38005fmr34459841fa.22.1719800368707; 
 Sun, 30 Jun 2024 19:19:28 -0700 (PDT)
Received: from GaryLaptop (111-240-152-36.dynamic-ip.hinet.net.
 [111.240.152.36]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-72c6d100ea3sm4236707a12.78.2024.06.30.19.19.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 30 Jun 2024 19:19:28 -0700 (PDT)
Date: Mon, 1 Jul 2024 10:19:22 +0800
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v18 12/25] key_protector: Add key protectors framework
Message-ID: <20240701021922.ti46icpialjfddce@GaryLaptop>
References: <20240628081908.32502-1-glin@suse.com>
 <20240628081908.32502-13-glin@suse.com>
 <CAEaD8JN3AUO9wqNTsOGUnhjkOs-rV7GU+W8vOV3fUb52yLL3WQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JN3AUO9wqNTsOGUnhjkOs-rV7GU+W8vOV3fUb52yLL3WQ@mail.gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22e;
 envelope-from=glin@suse.com; helo=mail-lj1-x22e.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 Daniel Kiper <daniel.kiper@oracle.com>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com,
 jejb@linux.ibm.com, mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKdW4gMjgsIDIwMjQgYXQgMDI6NTQ6NTNQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gPiArICBpZiAocHJvdGVjdG9yID09IE5VTEwgfHwgcHJv
dGVjdG9yLT5uYW1lID09IE5VTEwgfHwgZ3J1Yl9zdHJsZW4gKHByb3RlY3Rvci0+bmFtZSkgPT0g
MCkKPiA+ICsgICAgcmV0dXJuIEdSVUJfRVJSX0JBRF9BUkdVTUVOVDsKPiA+ICsKPiBIZXJlIGFu
ZCBpbiB0aGUgb3RoZXIgcGxhY2VzIHlvdSBtaXNzIGdydWJfZXJyb3IuIE5vdGUgdGhhdCB0aGUK
PiBtZXNzYWdlIGluIHN1Y2ggdGVjaG5pY2FsIGNhc2VzIHNob3VsZCBiZSBsZWZ0IHVudHJhbnNs
YXRlZCAobm8gTl8KPiBtYXJrKS4KPiAKT2suIEknbGwgYWRkIGdydWJfZXJyb3IgdG8gcHJvdmlk
ZSB0aGUgYmV0dGVyIGVycm9yIG1lc3NhZ2VzLgoKPiA+ICsgIGlmIChwcm90ZWN0b3IgPT0gTlVM
TCB8fCBncnViX3N0cmxlbiAocHJvdGVjdG9yKSA9PSAwKQo+IAo+IFJhdGhlciB0aGFuIGNoZWNr
aW5nIHN0cmxlbiBqdXN0IGRvIHByb3RlY3RvclswXSA9PSAnXDAnCgpBaCwgcmlnaHQuIEl0J3Mg
bW9yZSBlZmZpY2llbnQuCgpHYXJ5IExpbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
