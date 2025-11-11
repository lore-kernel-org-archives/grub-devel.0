Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 023C4CCFA18
	for <grub-devel@archiver.kernel.org>; Tue, 11 Nov 2025 04:37:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIg8A-00072J-D4; Mon, 10 Nov 2025 23:37:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIg88-0006xh-DD
 for grub-devel@gnu.org; Mon, 10 Nov 2025 23:37:20 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIg86-00055E-Qp
 for grub-devel@gnu.org; Mon, 10 Nov 2025 23:37:20 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-471191ac79dso39025345e9.3
 for <grub-devel@gnu.org>; Mon, 10 Nov 2025 20:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1762835837; x=1763440637; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=BEwlZtNld+7mTPEkN3lffVW2vVFk/2QeeFGoEJNm5C4=;
 b=auVsr1TYqV58SWPveGcN9wITOH5fUCipa8cOq2DW6kAPiOur1q5URBfzsINTBF3u4N
 nFn0zjbcGkSYjJNVs73BHw71ffVzrVYGSakRhfMxIsqeNtsosUX8lyYDp8SMJKMvREYq
 BetvV0xvtX29+HUF6sbwt4RpYPiQALqkrB+J+ags1AGMonRL5WEiqDo/BtSuS+7A9yQP
 8sdY9jXgx39v16J0kJZKIxTbDWwyakKsDHEaBKQsNHXf+lfcL6xRp0XUoTrqMM9t505O
 UBSrD/AHbUyzp6eqwdrpPMahJxTJ/aT6+MKRC7s6znGIf6IrMClTYbuvj7gFhWxbJPBK
 2t1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762835837; x=1763440637;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:mail-followup-to:message-id:subject:cc:to
 :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BEwlZtNld+7mTPEkN3lffVW2vVFk/2QeeFGoEJNm5C4=;
 b=axfEGurG5LhK2VI6RJ8ltGAqGqC716KA1UlWfx8Yd3BY26o0VDJlG3zwV7PJhUD8RS
 PMY/2PeG0DYc0b160ezVNVkR2mImDpJv138COpFaj9I0fZPZWfRm6S1f4J9ozaSUIx7I
 M5OEbtKWrENVHzppBnIP+12EdcQz5Q/cUV7C6zWwBvzbyMmeHXZFdXwbZUSc6k8KTdrc
 wOcZ0zkmxVVCCX1LtgTQWcVR1hgeW3szubeXRh0RV8bKQ1GLSfsGczvvrwDoMt/sN3WL
 wq8QaffEttxtGjVUvv5R8hCz3/UQI1Oixzs40KznRfFo3LyCOs7VNed+qnljQm6nthFe
 DTDA==
X-Gm-Message-State: AOJu0YwwMF61kwuSOsr9W/4/9V2OzDIvX9aMrAomD25eRfEwKIlCXDmb
 hDD6EOfVOe+rRt5POLOcF8et8aAvDD4EgeNf8hp9m61TvQ24SSm67xUmYXlkfEuomyM=
X-Gm-Gg: ASbGncv8Sc35uZv7KvkVzkz5CR68BA2VG/EnI0TXclppzFKSEt/kxPTqXMWUx0DXWq4
 Dou3s0ppFyfSSeBvhbtWg8LCW4sPVvAT0fsqYfnljXuxA6Pojr0d17KTMmXizLyj9kQ3GTO7/Ce
 /FpPGF9m2d6XgC1LsRfOqB3W3brZ1n9GdSj8EecoO5JyWew1RHUOtBCd4Nhe/J5syTyHDFadkIg
 cEI+myQ9nl573VM66tYCrBc19h4ooc392lAVRUbGWLj232C/Rut+xExNZ7Tewpx64TcVcGxkmBI
 kzuFTZFWyQ678Z8k3OAgsUD0JZbuZ5Lm9yb5SZvP/HvMslQ9btrapHC4pvmtS4L2zsJEQ004U1/
 daIyq+ULBHc3TFdKXyE7JaGY4iP6gWOZeEeqdHq+Ex4TkY6u0vIAi6sA+qwiFDT+CMLye6e6vV1
 KDLNM70v0AfNIBlhi4PapE8/GCmYV9x732KQaDW/yH9kWxZrB4MqvwuhxtOHrsUwWTfNjt
X-Google-Smtp-Source: AGHT+IHclT4AjbRvwae3CJdd3Ns1jgS934WXU4OoueJq1VM2L5b12hUM1CVPfEJpCp8tL6k96vRRfA==
X-Received: by 2002:a05:600c:1e86:b0:477:7bca:8b2b with SMTP id
 5b1f17b1804b1-4777bca8d4fmr52343855e9.15.1762835836770; 
 Mon, 10 Nov 2025 20:37:16 -0800 (PST)
Received: from localhost
 (2001-b011-300c-f29d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f29d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-29651ccca64sm163290005ad.105.2025.11.10.20.37.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 10 Nov 2025 20:37:16 -0800 (PST)
Date: Tue, 11 Nov 2025 12:37:14 +0800
To: Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH] blsuki: Fix grub_errno leakage in
 blsuki_is_default_entry()
Message-ID: <n5xb3b3ezh7eq5obogyf7tlwi35ixvuaonfidomxyvrhhp2qm5@p5cm2fjrhrur>
Mail-Followup-To: Avnish Chouhan <avnish@linux.ibm.com>, 
 grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
References: <mailman.2112.1762781770.1058.grub-devel@gnu.org>
 <ba42bd40669ec8fb0d0708aa406fb023@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ba42bd40669ec8fb0d0708aa406fb023@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=mchang@suse.com; helo=mail-wm1-x329.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBOb3YgMTAsIDIwMjUgYXQgMDg6MzQ6MThQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gT24gMjAyNS0xMS0xMCAxOTowNiwgZ3J1Yi1kZXZlbC1yZXF1ZXN0QGdudS5vcmcg
d3JvdGU6Cj4gPiBNZXNzYWdlOiAzCj4gPiBEYXRlOiBNb24sIDEwIE5vdiAyMDI1IDE1OjM4OjEz
ICswODAwCj4gPiBGcm9tOiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Cj4gPiBUbzog
VGhlIGRldmVsb3BtZW50IG9mIEdOVSBHUlVCIDxncnViLWRldmVsQGdudS5vcmc+Cj4gPiBTdWJq
ZWN0OiBbUEFUQ0hdIGJsc3VraTogRml4IGdydWJfZXJybm8gbGVha2FnZSBpbgo+ID4gCWJsc3Vr
aV9pc19kZWZhdWx0X2VudHJ5KCkKPiA+IE1lc3NhZ2UtSUQ6IDwyMDI1MTExMDA3MzgxMy4yMDE0
Ni0xLW1jaGFuZ0BzdXNlLmNvbT4KPiA+IAo+ID4gVGhlIGdydWJfc3RydG9sKCkgY2FsbCBpbiBi
bHN1a2lfaXNfZGVmYXVsdF9lbnRyeSgpIGNhbiBzZXQgZ3J1Yl9lcnJubwo+ID4gdG8gR1JVQl9F
UlJfQkFEX05VTUJFUiBpZiB0aGUgaW5wdXQgc3RyaW5nIGNhbm5vdCBiZSBjb252ZXJ0ZWQgaW50
byBhbnkKPiA+IHZhbGlkIGRpZ2l0cy4KPiA+IAo+ID4gVGhpcyBlcnJubyB2YWx1ZSBpcyBjdXJy
ZW50bHkgbGVmdCB1bmNsZWFyZWQsIHdoaWNoIGNhbiBsZWFkIHRvCj4gPiB1bmV4cGVjdGVkIGJl
aGF2aW9yIGluIHN1YnNlcXVlbnQgbG9naWMgdGhhdCB0ZXN0cyB0aGUgcmVzdWx0IG9mIGEKPiA+
IGZ1bmN0aW9uIGJ5IGNoZWNraW5nIGdydWJfZXJybm8uCj4gPiAKPiA+IENsZWFyIGdydWJfZXJy
bm8gYW5kIHJldHVybiBmYWxzZSB3aGVuIEdSVUJfRVJSX0JBRF9OVU1CRVIgaXMgc2V0LCBhcwo+
ID4gdGhpcyBzcGVjaWZpYyBlcnJvciBzaG91bGQgYmUgaWdub3JlZCBpbiB0aGlzIGNvbnRleHQu
Cj4gPiAKPiA+IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4K
PiAKPiBSZXZpZXdlZC1ieTrCoEF2bmlzaMKgQ2hvdWhhbsKgPGF2bmlzaEBsaW51eC5pYm0uY29t
PgoKVGhhbmtzIGEgbG90IGZvciB0aGUgcmV2aWV3LiBJJ2xsIGFkZCB5b3VyIFJldmlld2VkLWJ5
IHRhZyBpbiBuZXh0CnZlcnNpb24uCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gUmVnYXJkcywKPiBB
dm5pc2ggQ2hvdWhhbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
