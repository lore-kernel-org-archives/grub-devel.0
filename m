Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7A3DC25B48
	for <grub-devel@archiver.kernel.org>; Thu, 26 Oct 2023 16:30:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qw3FZ-0003Bo-EC; Thu, 26 Oct 2023 12:30:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aalbersh@redhat.com>)
 id 1qw2kJ-0000ZP-NG
 for grub-devel@gnu.org; Thu, 26 Oct 2023 11:58:09 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aalbersh@redhat.com>)
 id 1qw2kH-0003MJ-01
 for grub-devel@gnu.org; Thu, 26 Oct 2023 11:58:07 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1698335883;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+XL4rhXj58SANKYhiub1RveWG+TRwGjF/JCMx3IkeAk=;
 b=FyzD3ujsnK23xtYmkXTG0uB0qar3qG2nNsClEZOcrA8hCDFd2wJH5GjZ8l2fun+72fS+gQ
 cwUofiV6oTraPX7U4P2Lhy6JQkvL8OVPQnLae0m2w6wYxg+wFKU0ohL0M+MfWruOi6mB06
 V4gbKI7JVsNXI0MUjG4bWYG14UYZc/k=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-649-j2UTL1lsN0Oj7pEtrIUFPA-1; Thu, 26 Oct 2023 11:56:57 -0400
X-MC-Unique: j2UTL1lsN0Oj7pEtrIUFPA-1
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-9bea60bd1adso239750166b.0
 for <grub-devel@gnu.org>; Thu, 26 Oct 2023 08:56:57 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698335816; x=1698940616;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+XL4rhXj58SANKYhiub1RveWG+TRwGjF/JCMx3IkeAk=;
 b=ryVNn6m7sLSppGq9yVtgplA8ap1RTFE3MUjj2y0qlYkfJ2/2CqFUxWWjTR+qKq+5w4
 biY3+4/QjcXpcdQnhQ9VMpfIUHuhrHYWcllG8AZQx7VvHOzcPLeCK1uGd8236vcW9cxR
 aH0VrCtZxtbdA9FKYWBGa6kn3KLs6t75C3C3lZ51zCj4bt9ZgMHELcwTJZ9Kq9KajEXp
 Uv0vhJcBS24XkpN8G/cAdHeKcg1yNGwfbBEAMBKIPpjSwK0w3g0t8SR6Oe3suIl43YOT
 lDbIr04oRb/4/CPV04AeNAmWLSCM1UxxdR8Jbs7Xb+ERl/PTfqihEgjvZOav5uSRqVfK
 7b7A==
X-Gm-Message-State: AOJu0YzCngHulhxeXHavCZ4Q7xTnAyoOYyrYFKNtr5qUW8BTcm2M9LJK
 VIGk1tjDSwK0ICrfWrgx0Ci0+NyXwDme7BmQpSNAEuEJpyFpUCWVYmt9V1tvUhk5l0Q9T8NjvOg
 JQIGjUP1IgS2qmmGDBG5FJU+5/XbETHQm+swXQYGBuVLLAB6gAp7hyaLi/h5a1L6bggIO7Q==
X-Received: by 2002:a17:906:6a0e:b0:9a5:7dec:fab9 with SMTP id
 qw14-20020a1709066a0e00b009a57decfab9mr3044248ejc.9.1698335816464; 
 Thu, 26 Oct 2023 08:56:56 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHteKKU4EYdAWcc+Nu8NoRMDAgJJ7ovaN2sNykL2Eq8++H0V+TF8eT5HGr1k2ejtZdv89RErA==
X-Received: by 2002:a17:906:6a0e:b0:9a5:7dec:fab9 with SMTP id
 qw14-20020a1709066a0e00b009a57decfab9mr3044224ejc.9.1698335816108; 
 Thu, 26 Oct 2023 08:56:56 -0700 (PDT)
Received: from thinky.redhat.com ([109.183.6.197])
 by smtp.gmail.com with ESMTPSA id
 z89-20020a509e62000000b0053116e45317sm11667603ede.44.2023.10.26.08.56.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Oct 2023 08:56:55 -0700 (PDT)
From: Andrey Albershteyn <aalbersh@redhat.com>
To: grub-devel@gnu.org
Cc: ailiop@suse.com,
	Andrey Albershteyn <aalbersh@redhat.com>
Subject: [PATCH] fs/xfs: add large extent counters incompat feature support
Date: Thu, 26 Oct 2023 17:55:54 +0200
Message-Id: <20231026155552.3907026-1-aalbersh@redhat.com>
X-Mailer: git-send-email 2.40.1
In-Reply-To: <20231026095339.31802-1-ailiop@suse.com>
References: <20231026095339.31802-1-ailiop@suse.com>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=aalbersh@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 26 Oct 2023 12:30:23 -0400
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

aGFoYSB3aGF0IGEgY2hhbmNlIQoKSnVzdCB0b2RheSBJIHdhcyB3b3JraW5nIG9uIHRoZSBzYW1l
IHRoaW5nLCBhbmQgaGF2ZSBhbG1vc3QgaWRlbnRpY2FsIHBhdGNoCndoaWNoIEkgd2FzIGFib3V0
IHRvIHNlbmQgOikKClRoZSBwYXRjaCBsb29rcyBnb29kIHRvIG1lLgpSZXZpZXdlZC1ieTogQW5k
cmV5IEFsYmVyc2h0ZXluIDxhYWxiZXJzaEByZWRoYXQuY29tPgoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
