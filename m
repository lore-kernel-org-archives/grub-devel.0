Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8DC9CCD183
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 07:20:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6kwc-00087a-Jz; Thu, 09 Oct 2025 03:20:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kwR-00081a-ID
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:20:03 -0400
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kwJ-0000PH-IM
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:57 -0400
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-b4c89df6145so82639866b.3
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 00:19:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759994388; x=1760599188; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0Fm3ypmOo82wpkpcV8tpowoGDB3y1tEOeZuPa3fKEXU=;
 b=TRCHa3zQbZhUar+6FduM4WIs1mvw93cmQTKgIqAQcXq0FYfd8mseFpOnSCND97k4XH
 ekzB55ETtn0JirZKhcr+EeEB1YLJ8tosvXCoESTQf4ga6UOBLQ2ceyVXM8ZgLOadcytL
 0u8qzywmXeNITrN5qvEfm7+DgIVFrrbZ0fC8CrMWwOgQ2/E8Qn0RLtj0kUDwMwAr5zNh
 zGoXodU+B3wyQImawnkylmZG3Oe8xki2ZWoa4+2kjRYHOTtz4lDir6uHPbMl2hD7auaQ
 CB7uVFOrrqFDkMsM0C+HwNglmfF9vLBrl9kSMjXf7hxRqAzHihQ+DaKXKJq63TIjQsoK
 DOeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759994388; x=1760599188;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0Fm3ypmOo82wpkpcV8tpowoGDB3y1tEOeZuPa3fKEXU=;
 b=PLWaCjo3nnegHkU3F6gaVUJQ734DckaKYx76dY1WWJSjexTNneOz7bC0D+INfkYuVa
 OWJClgAoJcNedc11FwR2T0rE2WoOpAVH+PDMzxBUb9j1/AT83ZI/6UFmonxVTF6gErLA
 2x5ZSh03XiMiaonC9Pfi9ei9rSiws6hvYRpVbJGpnZYS9CTyxa4bIROdgGdLA6o7Iibc
 y8jGR9z+nkoyVUtywsEOIubh6m8TCUnpj0Um199WtNvLYVIpI4SyXtKmQNPJDL1eKEP/
 wgPqI18duqKLaVKgfH5HGN170XmBlIyIktlC9q8o+lj1LzHY6ecr9KHGL9Z5ddWrKgHF
 4BWw==
X-Gm-Message-State: AOJu0YwhoBt4z6rxIQ34zFICMjA162i23N4bw8hmCdeC7qTJe0PMsbag
 65BX7cfZrICXlDyMqPL1Of5faj5uRVs7TXRaY+zaDZrKeVnSkmRnoOCburgCyiYsf9Wil33XofU
 qhAGG
X-Gm-Gg: ASbGncv+Xjyq3WZqQxhsL7/2xsGh7/sTVgQQnOsanBwI2e741tdVwCSQFRSZfBRrpQB
 AERNfybFMMt5MXlEoROa8E2yZJ/86q4I+oBPuyi+XgPwtXUkkpuGG6J74USSacJc/N8hVdaYi2n
 65mWDyOHLjpFrMnaINrzcA2F5unvnEBp9yovj4l5asqJ3vEz8ZXqFxQHuGCYd6CRIviBc1uFtYZ
 JGqU86Xs7mHGpf2AYu1YgB1hRs7kWxm+FN/Vf1gJb21ee98fLEBRjHa/5k/Fiyx5oymOCFKJdx3
 VBloblh3Em+E+OhPfWtpwvn/McuaaSqR3WWou63vKfSMAYsIc4DVgbw0iLBDxzjxwzgBPi8+AP0
 9CyOj6kFpi4DLUT8khzYfzPLeMQNoGCIXY4hHLBu0RP0cCgxANj/e9DndZiGRhiKKhfnda8khBK
 SDl5Sqj9Bf8SEgLxOZ7+Ylo3zUF20K/TRzQAhlrO0=
X-Google-Smtp-Source: AGHT+IFhSTOSpTU782tPO/ytimda8PhzHMB6tOwZb6d6MtaCSVztlwr6lZr6jZuTLZCQfhW/SVhETw==
X-Received: by 2002:a17:906:ef04:b0:b44:cfe1:ac93 with SMTP id
 a640c23a62f3a-b50aaa9c403mr676584166b.26.1759994387837; 
 Thu, 09 Oct 2025 00:19:47 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b341-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b341:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b48652a9ebbsm1839182166b.7.2025.10.09.00.19.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Oct 2025 00:19:47 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 12/12] btrfs: update doc link for bootloader support
Date: Thu,  9 Oct 2025 15:18:45 +0800
Message-ID: <20251009071845.318828-13-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251009071845.318828-1-mchang@suse.com>
References: <20251009071845.318828-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=mchang@suse.com; helo=mail-ej1-x635.google.com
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
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIG9sZCB3aWtpIGxpbmsgaXMgb2Jzb2xldGUgYW5kIG5vIGxvbmdlciB1cGRhdGVkLCBjaGFu
Z2UgaXQgdG8gdGhlCmN1cnJlbnQgZG9jdW1lbnRhdGlvbi4KClNpZ25lZC1vZmYtYnk6IE1pY2hh
ZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvYnRyZnMuYyB8IDIg
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9mcy9idHJmcy5jIGIvZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMKaW5kZXgg
ZmE1ZDg2MGViLi4xZmY5Yjk5MWEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9idHJmcy5jCisr
KyBiL2dydWItY29yZS9mcy9idHJmcy5jCkBAIC0yMzM0LDcgKzIzMzQsNyBAQCBzdHJ1Y3QgZW1i
ZWRfcmVnaW9uIHsKIH07CiAKIC8qCi0gKiBodHRwczovL2J0cmZzLndpa2kua2VybmVsLm9yZy9p
bmRleC5waHAvTWFucGFnZS9idHJmcyg1KSNCT09UTE9BREVSX1NVUFBPUlQKKyAqIGh0dHBzOi8v
YnRyZnMucmVhZHRoZWRvY3MuaW8vZW4vbGF0ZXN0L2J0cmZzLW1hbjUuaHRtbCNtYW4tYnRyZnM1
LWJvb3Rsb2FkZXItc3VwcG9ydAogICogVGhlIGZpcnN0IDEgTWlCIG9uIGVhY2ggZGV2aWNlIGlz
IHVudXNlZCB3aXRoIHRoZSBleGNlcHRpb24gb2YgcHJpbWFyeQogICogc3VwZXJibG9jayB0aGF0
IGlzIG9uIHRoZSBvZmZzZXQgNjQgS2lCIGFuZCBzcGFucyA0IEtpQi4KICAqCi0tIAoyLjUxLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
