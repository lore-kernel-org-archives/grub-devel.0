Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 45CBFC25B7C
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 17:58:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAZAw-0005gf-Ht; Fri, 24 May 2024 13:57:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAZAv-0005gQ-Ho
 for grub-devel@gnu.org; Fri, 24 May 2024 13:57:53 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sAZAu-00080e-1J
 for grub-devel@gnu.org; Fri, 24 May 2024 13:57:53 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2e95a60454fso10886021fa.1
 for <grub-devel@gnu.org>; Fri, 24 May 2024 10:57:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716573470; x=1717178270; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=/Z+5yzodrlYeHARyXWTm/B4S90eiNhB6cBwnuX68gsI=;
 b=NoGEItjX31scj8/X6J5McbX2tuMOLXOuO25qGsR1luKJPJbakgpBV8pPgBQEM4eoEi
 EnIX8nmHZ+gaYKg5XnrDgdb9T/Smete5kKPtApI6fbQapcDYdGAnzkUkOeelPB0YnGtk
 U6/Nh0P0rXHqxzotW7naruegrt0c/Zw2TinOdi/6t34qh+A8l3CJ1aZMYqgse7ZLeaBs
 RRDvpGfMxqc4ZUo3O914bMemLnMv0mJ3be4wzxn9KKH6nzw46MA3ocIL+dz5Z0//o/XY
 82oljgEgc/AsTQsy5ZB83p4cs0iwck84qGuccRb8lq++l/lf0swEGo3rFwlswpseO8IM
 THjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716573470; x=1717178270;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=/Z+5yzodrlYeHARyXWTm/B4S90eiNhB6cBwnuX68gsI=;
 b=ZayCck1oBfNVYkH1O5M2n9qjWHG1E/sJ++RsUnub6BRbTlRMvtQpbOFcbF9RFG9ouV
 P+IhqoJ/57OMwPX884eQs8yIxGjrvslTk0DdY4NnGiAyL+39IjWjcbcW2QURloVDA+QV
 jBoP+zjfK33OjsAEbrcWUQd1vWMjjH1rFBCcfAyuJpWjzB9r7nq9kveVOZ0WU4pKoP39
 IGuTA6dblFabq70sAWUI6K6tNnQU9tWNqH6kIvS7H/H1QK6CNRo05zOgIq84hLlhBGWZ
 t3fOwoUkcQOetBYHQCmsVVWvztAW7ivdZlMQPQFsXlXKk7mU6F58sAUHTsPkvhG9oWBW
 KtXQ==
X-Gm-Message-State: AOJu0Yxb7TCPOiaS8N6nTAoc8G5h3gx9CWbGwFPhf2O/Ac2wrZLFzQ7P
 N3U96ZVDLaQ5m5Fiet3RysqbqWPqbzwDHQbXT6NRPFaj0HwPExcPKSNLSmwXJNN1VgHXgi7zyP9
 zNKRizlvayB8ygmkhBWdPoD6ykiig/Oc61kDV1g==
X-Google-Smtp-Source: AGHT+IEVbGOIpn3DZeHBP52cUz/W+eX7BqzfaY/HAHlM1e31P/DaazyXos7apQtCJBy18fv6xKvFpzkj+V1wvoEcTmk=
X-Received: by 2002:a2e:8250:0:b0:2e6:f710:6061 with SMTP id
 38308e7fff4ca-2e95b0c237dmr19000861fa.17.1716573469617; Fri, 24 May 2024
 10:57:49 -0700 (PDT)
MIME-Version: 1.0
References: <20240524110402.203880-1-mate.kukri@canonical.com>
 <20240524110402.203880-6-mate.kukri@canonical.com>
In-Reply-To: <20240524110402.203880-6-mate.kukri@canonical.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 24 May 2024 20:57:37 +0300
Message-ID: <CAEaD8JPgiQ4BBvgdhtxoBRJ364W0vxowH4WM9J8gF4Kx2rr7yg@mail.gmail.com>
Subject: Re: [PATCH 05/15] modules: load module sections at page-aligned
 addresses
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hhdCBoYXBwZW5zIHdoZW4gMiBzZWN0aW9ucyB3aXRoIHRoZSBzYW1lIE5YIGFuZCBXUiBhdHRy
aWJ1dGVzIGZvbGxvdwplYWNoIG90aGVyPyBEbyB3ZSBuZWVkIHRvIHNwbGl0IHRoZW0gcGVyIHBh
Z2U/IEhvdyBvZnRlbiBkbyB3ZQpuZWVkbGVzc2x5IHNwbGl0IGluIHRoZSBjdXJyZW50IGNvZGVi
YXNlPwoKPiB0byBkdW1wIGludG8gdGhlIEVMRiBzZWN0aW9uIGhlYWRlciwgd2hpY2ggaXMgb2Z0
ZW4gcHJldHR5IHVzZWxlc3MuCgpJIHRoaW5rIHRoaXMgaXMgbm90ICB0cnVlLiBJdCdzIG5vdCB1
c2VsZXNzLCBqdXN0IGRvZXNuJ3QgdGFrZSB0aGUgTlgKcmVxdWlyZW1lbnQgaW50byBhY2NvdW50
LiBJIHRoaW5rIGl0IHdvdWxkIGJlIGEgYmV0dGVyIGZvcm11bGF0aW9uCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
