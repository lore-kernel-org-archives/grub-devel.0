Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5E1E5C54E67
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 18:42:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rlCVD-00033P-Oc; Fri, 15 Mar 2024 14:41:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlCVC-00033B-LK
 for grub-devel@gnu.org; Fri, 15 Mar 2024 14:41:58 -0400
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlCVB-0002DI-8P
 for grub-devel@gnu.org; Fri, 15 Mar 2024 14:41:58 -0400
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-2d109e82bd0so28787471fa.3
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 11:41:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710528114; x=1711132914; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=EjzLC5gFgpKtJM+qCVTw8DnVErtXTARMZ7zha8y7RNY=;
 b=F84db2H8nQoQyDCE2D8kKkjuff/Cp0CwxCaDIl702a70GcvF+FZbxvoeU8SsPVYQZS
 cgk0AWAm0XEelbhP9yDCcYFmZIu0T0YShcL8ZyYmvhu9JADNcEr/rw+cIVv+bjVVzAai
 WX1eWNpiGwHesmDLX+KDt+Q/ni0ifXo8aodZy+zfON0TDTkhLwIgZILiE0RF0ea4INAo
 f/s1o/Nw/IXlyAgauWl3/PkMqVEKoCp1u5rRWpuR0qx99dBHAqdUdU6ENVyOfOYeKGNU
 JUzLLiffprMplt8Mp2GwdwGcp+YaS/6d+scHLqNftx8DH60vYI3qg38Hcg4sFEwd/n26
 x/nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710528114; x=1711132914;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=EjzLC5gFgpKtJM+qCVTw8DnVErtXTARMZ7zha8y7RNY=;
 b=JCjMwsh+37atjvLn+5ycIMIMk24yNUjOCCvdnF1LJB6ZQs6xZNHNW94DxJnTPebXsm
 uLV7FBT07jZ2QA+vcW+ubVoTOCZXfmqrXGdmOCVkfvkMyxdlynOoKTi/1oI6Bix5bgKW
 uMxq7DPxHARHZtdY5Jb/NXW/qfbpm5oWCEO794QW6vIrq3ExSgJfy3dwOMAT1V0HhCre
 Tfqte7kT3JS45Jl4GgaHbuKmE7OeC3qiolFrJy+1uMa1O6gK9rirwYu/qKHOKyl6Ry+g
 Z6pB05pKcUJ/PieZ2bquIA3gC3l9a4oQDjnEwSxPMij+SULHU14m8Dd38pjIFUMGP6zw
 k4LQ==
X-Gm-Message-State: AOJu0YyOF+g9mRaCHrYCFskob6B7V6JZMUj2p2j7z9OabSzL9jcb3sYA
 7ptf/i4GmA+abFH4l3FMc0222CpHZzrc3Yw20k0G2d1AxhAQTLSEg7hdkbIrys65gOsYngM2miE
 mdbdRsJHTW/TqxEmKSWJjFx2iiS5oXrZrqSZp2Q==
X-Google-Smtp-Source: AGHT+IH91k7LG9BoPv4l+tcwx/uMIqPp+SAdkSrgf7WHgupHgsNe+YUqnAbsMipakjkzUpCJB9MIKIFCa8nqA0tMNB0=
X-Received: by 2002:a05:651c:2109:b0:2d4:8aa4:e1d4 with SMTP id
 a9-20020a05651c210900b002d48aa4e1d4mr2240345ljq.50.1710528113489; Fri, 15 Mar
 2024 11:41:53 -0700 (PDT)
MIME-Version: 1.0
References: <20230508135840.47765-1-avnish@linux.vnet.ibm.com>
 <20230508135840.47765-3-avnish@linux.vnet.ibm.com>
In-Reply-To: <20230508135840.47765-3-avnish@linux.vnet.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Mar 2024 21:41:41 +0300
Message-ID: <CAEaD8JPpBCi6-3LGFwniQOhqB-SvdmcCw2SEM2BUBoe8fJ8tmg@mail.gmail.com>
Subject: Re: [PATCH 2/6] ieee1275/powerpc: enables device mapper discovery
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: meghanaprakash@in.ibm.com, brking@linux.vnet.ibm.com, 
 mchauras@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com, rharwood@redhat.com, 
 mlewando@redhat.com, Diego Domingos <diegodo@br.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::232;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x232.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXkgOCwgMjAyMyBhdCA1OjAx4oCvUE0gQXZuaXNoIENob3VoYW4gPGF2bmlzaEBs
aW51eC52bmV0LmlibS5jb20+IHdyb3RlOgo+Cj4gRnJvbTogRGllZ28gRG9taW5nb3MgPGRpZWdv
ZG9AYnIuaWJtLmNvbT4KPgo+IFRoaXMgcGF0Y2ggZW5hYmxlcyB0aGUgZGV2aWNlIG1hcHBlciBk
aXNjb3Zlcnkgb24gb2ZwYXRoLmMuIEN1cnJlbnRseSwKPiB3aGVuIHdlIGFyZSBkZWFsaW5nIHdp
dGggYSBkZXZpY2UgbGlrZSAvZGV2L2RtLSogdGhlIG9mcGF0aCByZXR1cm5zIG51bGwKPiBzaW5j
ZSB0aGVyZSBpcyBubyBmdW5jdGlvbiBpbXBsZW1lbnRlZCB0byBoYW5kbGUgdGhpcyBjYXNlLgpX
aHkgaXMgdGhpcyByZXN1bHQgaW5jb3JyZWN0PyBEb2VzIHlvdXIgT0ZXIGhhbmRsZSBkZXZpY2Ut
bWFwcGVyPyBJZgppdCBkb2Vzbid0IHRoZW4gdGhlIGFuc3dlciB0byAid2hhdCBpcyB0aGUgT0ZX
IHBhdGggb2YgZG0tKj8iIGlzCiJub25lIiBhbmQgbnVsbCBpcyB0aGUgY29ycmVjdCByZXR1cm4K
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
