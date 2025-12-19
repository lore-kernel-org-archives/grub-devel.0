Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E5360D78785
	for <grub-devel@archiver.kernel.org>; Fri, 19 Dec 2025 14:26:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWbQU-0006Iy-R8; Fri, 19 Dec 2025 09:25:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbQ3-0006Co-DC
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:28 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbQ1-00034p-ST
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:23 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-47796a837c7so13722885e9.0
 for <grub-devel@gnu.org>; Fri, 19 Dec 2025 06:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1766154319; x=1766759119; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dmLxrQYSknkbllzje0N+nsz1zGjyMko3QySJ9ecks3o=;
 b=AjlcxfKFeLmPB64Qjq7HxqO7MGKNlDxw3lNGxgb2a4Syw77+AMq0i8SHHLiMY/Q4t4
 SjgEzZQOUTqSimNuyvVfOVpjAzEE8qv+mEuATuA0Du1X0EpEkjgk5B3Qc9a5mQXjTcZQ
 ABM+0KoHK7YaRnWfbnduCmfC42TxJRSZzokir3JSupjus+Fsbgo7pe5qiaZXuy2/sARr
 5WjlykGHkkRV9BlXDmDYSmKDFcAyQh9YW5ejczxN4ns5Q6+RrxTYFU2uUSYJ/rdcudSL
 qIXIiQQUgVbcz/S4luSGshoHBU8YYje3WZQFxZRHDvBrF74mdG33JInIqmyl3qTIuT/B
 Qa0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1766154319; x=1766759119;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=dmLxrQYSknkbllzje0N+nsz1zGjyMko3QySJ9ecks3o=;
 b=NxmUU25sity36S/7MJIgUk4TKRX2BrngcCzXNmSmGBNRq0/a2tVSd+NRCNU+s1qOwf
 Drnc2q2+hlP87VVPwRjj5nROvw0UnyTmZIkiRkiiJveMlbcMlc/bFp7wA9tlrH2bGcAG
 naiprY3vjBE7+2qE568IOE5DPjPQ7nTbN/fbI8hGzh3IXD8c4xvVcYib/yAc4uz3FLp/
 Za6Fq2/rV3uAaaXB7vOuf4JEgU4PFsBO/SGqAOccR+uFEf5DHXLjTaJxvcwzJ6ahp/FD
 wyXjZCwKrR8jcYmpC/rFnP3BWE231v3CMmVlw1MeAupsPWnbVQJjBs6TmXY2E9gAZ5vG
 WMOw==
X-Gm-Message-State: AOJu0YxWOxwGbfa+sgbvP7majfQxYxrsgafYS1EFj2/r5dBvdZBlcOH4
 M2SKX6DcmgpncjqUp2K7k52gov4VNUbl1ET/SjS2RlgsN0XWQGzhGI5jHKfYRqfjh+nQ2P+8OyO
 atYny
X-Gm-Gg: AY/fxX6co0zGxY/GIF67bB4Q0F9RWgd/Wyi+ifBUXPVKARhcrHTNGRuW0fXCdZSWOez
 c1grMv2m5yruhxGnCqIr9MwtRvX9cx2JBXGIcQzmJtH+XZnCUuB9XuF2eJJYRh4I85mnz7rHvjZ
 ujhEPkllARYHXXl+Gm6pR+J5JBW8lDdElZ9UdDFCHhd35dE+W7RWDXyoDMeRRevvnTasylQdnOX
 ZCspSAE7mCV9sg7I2BjAFxSIDfs7pILSU4p9SHEb3rAvJyyLSVJEs4V0DPBW5ZB5/mI05DTkagl
 L5V3+b57gW4ZORCbGApAQJIJ3toX2ghwaEKKQSxIuoACZUPtUUcyzjKmRdGRRTypgxKNbuO4EJG
 qCnODjiMUUzDRrmiGfHEnBl0STP5GrS2uxLD8QnFT5UBvkZ2WdPAE2JpYNDCOdOBpswaOs8jkaQ
 /c28cDQVKS4QgqBSXmlYcHyiEY25zYXg==
X-Google-Smtp-Source: AGHT+IH59YiEacvoSakPMPjOK6yo2Zy0UHzDBz1U9RCKXD6WWZZq1F6RmX5i+5cf/7j8yLPLfLfAoA==
X-Received: by 2002:a05:600c:3508:b0:477:1bb6:17de with SMTP id
 5b1f17b1804b1-47d19590bbemr27227645e9.30.1766154319309; 
 Fri, 19 Dec 2025 06:25:19 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-47be279c637sm93071735e9.11.2025.12.19.06.25.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Dec 2025 06:25:19 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v3 5/5] blsuki: error out if unexpected arguments are supplied
Date: Fri, 19 Dec 2025 16:25:03 +0200
Message-ID: <20251219142503.417995-6-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251219142503.417995-1-radoslav.kolev@suse.com>
References: <20251219142503.417995-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x332.google.com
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

VGhpcyBjYW4gYmUgZXNwZWNpYWxseSBoZWxwZnVsLCBhcyB0aGUgRmVkb3JhIHZlcnNpb24gb2Yg
dGhlIGJsc2NmZwphY3R1YWxseSBtYWRlIHVzZSBvZiBwb3NpdGlvbmFsIGFyZ3VtZW50cywgYnV0
IGN1cnJlbnQgaW1wbGVtZW50YXRpb24Kc3dpdGNoZWQgdG8gcGFyYW1ldGVycy4gRm9yIGV4YW1w
bGUgd2hhdCB1c2VkIHRvIGJlICJibHNjZmcgKGhkMCxncHQyKS8uLi4iCm5vdyBzaG91bGQgYmUg
ImJsc2NmZyAtLXBhdGggKGhkMCxncHQyKS8uLi4pIi4gSW4gY2FzZSBvZiBvbGQgY29uZmlncy9z
Y3JpcHRzCnN0aWxsIHN1cHBseWluZyBwb3NpdGlvbmFsIGFyZ3VtZW50cyB3ZSB3aWxsIG5vdyBl
cnJvciBvdXQgaW5zdGVhZCBvZiBqdXN0Cmlnbm9yaW5nIHRoZW0gYW5kIGZhbGxpbmcgYmFjayB0
byBkZWZhdWx0cyBzaWxlbnRseS4KClNpZ25lZC1vZmYtYnk6IFJhZG9zbGF2IEtvbGV2IDxyYWRv
c2xhdi5rb2xldkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgfCA4
ICsrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9j
b21tYW5kcy9ibHN1a2kuYwppbmRleCBiZmM0ZWY2ZDguLjQxMzNkMzExMSAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1
a2kuYwpAQCAtMTQ1OCw5ICsxNDU4LDExIEBAIGJsc3VraV9jbWQgKGdydWJfZXh0Y21kX2NvbnRl
eHRfdCBjdHh0LCBlbnVtIGJsc3VraV9jbWRfdHlwZSBjbWRfdHlwZSkKIH0KIAogc3RhdGljIGdy
dWJfZXJyX3QKLWdydWJfY21kX2Jsc2NmZyAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGlu
dCBhcmdjIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKK2dydWJfY21kX2Jsc2NmZyAoZ3J1Yl9l
eHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLAogCQkgY2hhciAqKmFyZ3MgX19hdHRyaWJ1
dGVfXyAoKHVudXNlZCkpKQogeworICBpZiAoYXJnYyAhPSAwKQorICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJ1bmV4cGVjdGVkIGFyZ3VtZW50KHMpIGZv
dW5kLCBzZWUgLS1oZWxwIikpOwogICByZXR1cm4gYmxzdWtpX2NtZCAoY3R4dCwgQkxTVUtJX0JM
U19DTUQpOwogfQogCkBAIC0xNDY4LDkgKzE0NzAsMTEgQEAgc3RhdGljIGdydWJfZXh0Y21kX3Qg
YmxzX2NtZDsKIAogI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKIHN0YXRpYyBncnViX2Vycl90Ci1n
cnViX2NtZF91a2kgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYyBfX2F0dHJp
YnV0ZV9fICgodW51c2VkKSksCitncnViX2NtZF91a2kgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBj
dHh0LCBpbnQgYXJnYywKIAkJIGNoYXIgKiphcmdzIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSkK
IHsKKyAgaWYgKGFyZ2MgIT0gMCkKKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFE
X0FSR1VNRU5ULCBOXygidW5leHBlY3RlZCBhcmd1bWVudChzKSBmb3VuZCwgc2VlIC0taGVscCIp
KTsKICAgcmV0dXJuIGJsc3VraV9jbWQgKGN0eHQsIEJMU1VLSV9VS0lfQ01EKTsKIH0KIAotLSAK
Mi41MS4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
