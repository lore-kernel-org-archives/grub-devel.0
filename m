Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BDEECC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 19:24:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxuLD-0006g0-9B; Tue, 31 Oct 2023 15:23:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuLA-0006dd-QJ
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:23:53 -0400
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxuL9-00028o-77
 for grub-devel@gnu.org; Tue, 31 Oct 2023 15:23:52 -0400
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-692c02adeefso5342340b3a.3
 for <grub-devel@gnu.org>; Tue, 31 Oct 2023 12:23:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1698780229; x=1699385029; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=SEa0ScuGTvbIwsh2wHGfl7J9je3h5BSCcWmq/a8zLgI=;
 b=bpbb7rkjQg0leLkuUzttr46sUFSl1oD8u5uWuQKRUgi3gIQeQ4WeYIEmvG4tCkDvAW
 JRh7qU/FwXnurzOxmw4rARtaOvzQR4wyvWkXvLHXHq7qpilhRnii6MjyEJXUSkeDr9N8
 OvdSo0424hCgjTJYhWCprgYzlLwh1C0aFMi0iy/sQeemn5Vj0REQ6qMxLxBfnoSieJEa
 kaFOJouxlBCG4vPUlKsS9CRQDytiMNMW1E8f7En4fxhW1URX+4Q6QXLwpahztuv9hGiI
 M0YKvVVu/xg2GXpt/GIZuKblHxwLrxIZHQ6dxnqPYrKyavI0zs3FwisKbEiImM8H+4TR
 6Oyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698780229; x=1699385029;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=SEa0ScuGTvbIwsh2wHGfl7J9je3h5BSCcWmq/a8zLgI=;
 b=pOVUEjpUU+R62ZccP5aW8mGZ1AFDY/d2aJSMrgDVhtKxsnX70JTFSsPTGdASv7n4d2
 vsKirpLEiwYAAJpNH2JZcE2Mi899w+QeywKOUBnIyt40LotkX+bcR1GJcJoiHuTZz2MR
 bGrQa86Nx3zB6vfNZQwRwRy3WPge/O/6zAsSy5IqhZE5hbqFPw5uUtI15MGqByWAmcOE
 xBonHORwAoYnIsNu+4FtL/5nTFMn1T0MCe2NEjiMLDb2dLARGAE6gsf0tIY3oh3fKFuv
 NS7FvkxvV9I08xl8/hk79pxQuN5QgYu0hzfmd0DXYhuIc6gXsAeMI90bR0SpF14OU/D3
 aD7w==
X-Gm-Message-State: AOJu0YyLTQzMhF4xayBOwV7+zjoJOe9NDBNeBLXPAvl/9UJWegBTJ3j3
 rNOTZ1Ph6L7B07WNyHrb7JkjqtaTNNwLQ1rbtHVPKoOUyf9EU6qy
X-Google-Smtp-Source: AGHT+IFwEE1uqDkHEtHwIPS618FTaxHJ0toahb0KGwtodFYfYcWhIma54cnXkT7HE4yGQtJFdqnXxi7YhD8VA1Da/Cs=
X-Received: by 2002:a05:6a20:4421:b0:15b:2125:890f with SMTP id
 ce33-20020a056a20442100b0015b2125890fmr14527325pzb.37.1698780229445; Tue, 31
 Oct 2023 12:23:49 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 31 Oct 2023 20:23:37 +0100
Message-ID: <CAEaD8JPWiJOanUDsdrtyo44KYJPjbb-509ag221fhgxvQj19Qw@mail.gmail.com>
Subject: [PATCH 2/4] gpt_partition: Mark grub_gpt_partentry as having natural
 alignment
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000002132e60609081804"
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=phcoder@gmail.com; helo=mail-pf1-x42e.google.com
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000002132e60609081804
Content-Type: text/plain; charset="UTF-8"

gpt_partition contains grub_guid. We need to decide whether the whole
structure is unaligned and then we need to use packed_guid. But we never
have unaligned part entries as we read them in an aligned buffer from disk.
Hence just make it all aligned.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000002132e60609081804
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0002-gpt_partition-Mark-grub_gpt_partentry-as-having-natu.patch"
Content-Disposition: attachment; 
	filename="0002-gpt_partition-Mark-grub_gpt_partentry-as-having-natu.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_loepvmq00>
X-Attachment-Id: f_loepvmq00

RnJvbSAxYzgwNGY1N2ZlMjVmMWZiZWE3YTkzM2VlYzk5ZmUxZTIwYTIzMDY1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVHVlLCAzMSBPY3QgMjAyMyAxODoyNDowOSArMDEwMApTdWJqZWN0OiBbUEFUQ0gg
Mi80XSBncHRfcGFydGl0aW9uOiBNYXJrIGdydWJfZ3B0X3BhcnRlbnRyeSBhcyBoYXZpbmcgbmF0
dXJhbAogYWxpZ25tZW50CgpncHRfcGFydGl0aW9uIGNvbnRhaW5zIGdydWJfZ3VpZC4gV2UgbmVl
ZCB0byBkZWNpZGUgd2hldGhlciB0aGUgd2hvbGUKc3RydWN0dXJlIGlzIHVuYWxpZ25lZCBhbmQg
dGhlbiB3ZSBuZWVkIHRvIHVzZSBwYWNrZWRfZ3VpZC4gQnV0IHdlIG5ldmVyCmhhdmUgdW5hbGln
bmVkIHBhcnQgZW50cmllcyBhcyB3ZSByZWFkIHRoZW0gaW4gYW4gYWxpZ25lZCBidWZmZXIgZnJv
bSBkaXNrLgpIZW5jZSBqdXN0IG1ha2UgaXQgYWxsIGFsaWduZWQuCgpTaWduZWQtb2ZmLWJ5OiBW
bGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KLS0tCiBpbmNsdWRlL2dydWIv
Z3B0X3BhcnRpdGlvbi5oIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaCBi
L2luY2x1ZGUvZ3J1Yi9ncHRfcGFydGl0aW9uLmgKaW5kZXggMDIwZTcxOTIwLi4yOTJlYTAzZjEg
MTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9ncHRfcGFydGl0aW9uLmgKKysrIGIvaW5jbHVkZS9n
cnViL2dwdF9wYXJ0aXRpb24uaApAQCAtNjcsNyArNjcsNyBAQCBzdHJ1Y3QgZ3J1Yl9ncHRfcGFy
dGVudHJ5CiAgIGdydWJfdWludDY0X3QgZW5kOwogICBncnViX3VpbnQ2NF90IGF0dHJpYjsKICAg
Y2hhciBuYW1lWzcyXTsKLX0gR1JVQl9QQUNLRUQ7Cit9OwogCiBncnViX2Vycl90CiBncnViX2dw
dF9wYXJ0aXRpb25fbWFwX2l0ZXJhdGUgKGdydWJfZGlza190IGRpc2ssCi0tIAoyLjM5LjIKCg==
--0000000000002132e60609081804
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000002132e60609081804--

