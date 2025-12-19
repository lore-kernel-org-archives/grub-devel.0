Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5EB20D78784
	for <grub-devel@archiver.kernel.org>; Fri, 19 Dec 2025 14:26:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWbQX-0006Kr-Ct; Fri, 19 Dec 2025 09:25:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbQ2-0006Cd-5t
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:27 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbPz-00032m-8F
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:20 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-47796a837c7so13722145e9.0
 for <grub-devel@gnu.org>; Fri, 19 Dec 2025 06:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1766154315; x=1766759115; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2rb211wxdmJueuASu2qgqHB8mL8z8ujsWTZKjKTaEb8=;
 b=a4IQr02RKbVW88DjFV6/DOPYjNhTKNJB3P5RUj5l/fVqhCj2Uwc3/cdS4aNFJUdCph
 MfgmHUiTsWDKy6D+S6pYwwqs3t4J0pkOeGWktOsJbWypH6Tvhn5cgiF60G4QDqQhMHZk
 n4r2t0WowqJ43xVurxl9iXXkaJtqEQOT6hLdI5bFrS/ADrPelbeQd/eX+vjY849am8aK
 vCGZ9CVsyhX5E8Ez/1WjPoMLk/rV91O5SYue3uWW53CP91fqoa+qqrFLAn15DcaF03tb
 9YWlwh6UaYIptgQj4DAMgElDIfr+6H3hn7Uj3oz1lFPBufATG+sdCkzQuAHcPsVat9gM
 upMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1766154315; x=1766759115;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=2rb211wxdmJueuASu2qgqHB8mL8z8ujsWTZKjKTaEb8=;
 b=PnCZ4/gTC3GaCnp6vWeOy7eexFyDDIRDovIpB7D/fvtndMRLMP/Fhr99cgbIn/yiHd
 2NTZGrKJxCYoQw6TTz7PPici7qr6rXspOSh8IR8mfM3yiWXiYZmPHmVqeRVPXFwcsWfl
 MD2PxsUgRbD65SRHXvoh08Ec0D8pzFV2zUQ24AqSHTu89bG3wbEQVCSjSg1c1EDCYQCn
 Asa4kkvM1lVdS4qKZp2QxisoIbsBLzqAImzGy+q+YS+TkGJD/CY4vtv5C68Y1KI0/Anz
 yWudtxrsrp0xk6FbFL0QtvRzKi4Wsaa756yus4r9JDOoKPzi0Gorh6HLGkW/zRNvhTBR
 giQQ==
X-Gm-Message-State: AOJu0YywNoIKV10t9DtzAdaTW/VPo1OTxLPN/DuKRzs28LwXu+VWdBst
 hYMThCa9fQ4jnfFdlT8GKt1HM+SXxtwrGt6kpYcF31SnWRYFTAre06fXl6bFjg1suWLGgaIHWyM
 utmn5
X-Gm-Gg: AY/fxX4RJyT4a5fXrrBIZFFcjh2QQKFKC1hAwcdfBDNy3kcGgNvhlHC5NNH1S/wzo96
 8Zm/T57Gkm+yX/LQNa3+Ck7xDOjlJsAg2O5j1/NBq3hBUMbSREzHI8ldeWJcjApXKEDWg1hE/2a
 cX2fDIGMFGLrKNhdEraLk1/SquHxHtuMSeGSfChHThOrdcGd2sk49xaEG1L7Q8nb2tJueb7a+zY
 M/MijLaDqSJQwUfWHXSBn9rO1W35EhU5nWi8lDV6hGj6jscKgGwEyopGr190b2P8NM9RP/7Vql0
 SxMs7kN/2IPlnA6lVghNzSomcGO5JLwzWM5LSxEzkbMEFViJpodV6saxPJoa4cgznBZpwx97nbX
 Wimf7yN72L9oQiOgYSNLW5xm7c2rIdV41EHIotlUt+Fs1kmsYzAAqMFQI4OgXny2VgBfuJ2k9H2
 RZcpYm4PI3tYnPUvZItn75y6cQCIBjSg==
X-Google-Smtp-Source: AGHT+IFDWfuy50bo125hVsfi6HLyFWvtfPVDCuZwl4PBB89NGBaB8Tfb06G9u3hGVXzbEZd4p9gdAw==
X-Received: by 2002:a05:600c:8287:b0:479:3a89:121e with SMTP id
 5b1f17b1804b1-47d1959d0cfmr24430685e9.37.1766154314817; 
 Fri, 19 Dec 2025 06:25:14 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-47be279c637sm93071735e9.11.2025.12.19.06.25.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Dec 2025 06:25:14 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v3 1/5] blsuki: fix typo in entry parameter description
Date: Fri, 19 Dec 2025 16:24:59 +0200
Message-ID: <20251219142503.417995-2-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251219142503.417995-1-radoslav.kolev@suse.com>
References: <20251219142503.417995-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x331.google.com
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, alec.r.brown@oracle.com,
 pjones@redhat.com, 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com,
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com,
 dkiper@net-space.pl
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Y2hhbmdlICJzcGVjaWZpY1VLSUkgZW50cmllcyIgdG8gInNwZWNpZmljIFVLSSBlbnRyaWVzIgoK
U2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgot
LS0KIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCBhMTY5ZTNm
NTkuLjNlNGZhMGJiMyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtODgsNyArODgsNyBAQCBzdGF0aWMg
Y29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiB1a2lfb3B0W10gPQogICAgIHsiZW5hYmxlLWZh
bGxiYWNrIiwgJ2YnLCAwLCAiRmFsbGJhY2sgdG8gdGhlIGRlZmF1bHQgQkxTIHBhdGggaWYgLS1w
YXRoIGZhaWxzIHRvIGZpbmQgVUtJIGVudHJpZXMuIiwgMCwgQVJHX1RZUEVfTk9ORX0sCiAgICAg
eyJzaG93LWRlZmF1bHQiLCAnZCcsIDAsIE5fKCJBbGxvdyB0aGUgZGVmYXVsdCBVS0kgZW50cnkg
dG8gYmUgYWRkZWQgdG8gdGhlIEdSVUIgbWVudS4iKSwgMCwgQVJHX1RZUEVfTk9ORX0sCiAgICAg
eyJzaG93LW5vbi1kZWZhdWx0IiwgJ24nLCAwLCBOXygiQWxsb3cgdGhlIG5vbi1kZWZhdWx0IFVL
SSBlbnRyaWVzIHRvIGJlIGFkZGVkIHRvIHRoZSBHUlVCIG1lbnUuIiksIDAsIEFSR19UWVBFX05P
TkV9LAotICAgIHsiZW50cnkiLCAnZScsIDAsIE5fKCJBbGxvdyBzcGVjaWZpY1VLSUkgZW50cmll
cyB0byBiZSBhZGRlZCB0byB0aGUgR1JVQiBtZW51LiIpLCBOXygiRklMRSIpLCBBUkdfVFlQRV9G
SUxFfSwKKyAgICB7ImVudHJ5IiwgJ2UnLCAwLCBOXygiQWxsb3cgc3BlY2lmaWMgVUtJIGVudHJp
ZXMgdG8gYmUgYWRkZWQgdG8gdGhlIEdSVUIgbWVudS4iKSwgTl8oIkZJTEUiKSwgQVJHX1RZUEVf
RklMRX0sCiAgICAgezAsIDAsIDAsIDAsIDAsIDB9CiAgIH07CiAjZW5kaWYKLS0gCjIuNTEuMQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
