Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A985CC83030
	for <grub-devel@archiver.kernel.org>; Thu,  3 Jul 2025 06:10:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uXD8q-0003I6-0s; Thu, 03 Jul 2025 02:09:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uXD8p-0003Hx-2R
 for grub-devel@gnu.org; Thu, 03 Jul 2025 02:09:51 -0400
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uXD8m-0006bh-Cd
 for grub-devel@gnu.org; Thu, 03 Jul 2025 02:09:50 -0400
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4531e146a24so44673695e9.0
 for <grub-devel@gnu.org>; Wed, 02 Jul 2025 23:09:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1751522984; x=1752127784; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=ADRTaxXoJb1spu7jgqoBqmmNZg9MC9O8hMVNTV4zais=;
 b=cfjDo97eE9gXgIX7hhUDYOzc6sAlIIBfMjvaETB3w65CHtIqOlyN1JSQ2AGiuoGMB1
 i47bn0INuimdl2JqRK4iARrLD8fS8jiX749zIWNZ7P10lxbiiy9nofjn1f03z6b7k+gv
 m2DnCLn1EfeBCokxgjLUEJkjyQOppJLEQMd0J2Bh4NDvMjs/DJikUESRfwLB1Iks6Rse
 IRGP9JKsx5DumuyKWbNhpKqvU7SzOF1uYF6cEzYh/duBKBbGWtRmNKcjQDxm6hV4LGv0
 O6+UlpTYEsq/sDMB8cW5X+t2HG5L8vWtzcVdON+J2cxskbyflr+r5ieuFS15sg1TDF97
 X5Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751522984; x=1752127784;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ADRTaxXoJb1spu7jgqoBqmmNZg9MC9O8hMVNTV4zais=;
 b=EcGHUQpUMlT/1uVG5NA3sgmjCNnzBaC3CVTEbbLCOatFLkKSvLFkR42UKP0kS8MNxo
 GOf3V9UrhbhL2HMnrIy1ty60GS/7Bov0TlRj7jevep7phfajFzYyZCONwBrE48MDN3BV
 xcIr0i5GrwGTnuP7GpEaeFRJF9Y2PFIkP2QqTEpXR8CuEJ76LWddFXIuFEAprn57i9YZ
 RBS+SrjBf49ZjqXqicaXvrYip8hPulBixFbOaYnd1JwwGZRAnofO5cPnZgm40CTBJQme
 3tZR2BSXuN8xJ/69E4XvhxQ6fye18EU9Se8QsYf0IM9cVw2EM1d3YhRg4jA6jfyH8Ar2
 r+fA==
X-Gm-Message-State: AOJu0YzcIWGdb9aGsTxIOGtQ4UEzvZk4GNgiuLojR2MKg/SgUj5QKjdk
 RfdDLMgM5o93ke0+oyGswX1iJXc0CERlyCmrlRfGpn5XcgHQLO7tTw2SgiGUOeqgNzKObE/qQAO
 G6nnP
X-Gm-Gg: ASbGncv/pDPJSCV/DS56Fh+rPm/aod/x5hn+iy96DCOP5A7WAHaBIY1Lgf6Jqp6I1JF
 nbxUuw4shE2k0J7UOs5wQgwx+14vaU6JeBKQwr+E+bCrcjq6bCYg1t604A67qnwfuAyihOMGb/u
 l/fq04ceQk2mSxsj/ok0fqQ6Ldz7VvbE3t8PAOeIjiNYIm3GXibrgviN1HwHQSx+ckmJL/fS4PQ
 Y/ddCaS60Z5puCuQmFoITqOoUJ+Jli2wHSIB3UjYk5X+NFIV61LjtXqO1wveldoXhROLgwN7mo9
 OBxtwQ5T6+W7bVbyLnKiD24vm08m4GX0u1xyDYGYJm+YHu/48u+v3IRhSQHomEiP/zIEoxcwbRZ
 zljfMFRUkekJgA+3WIeJpotRFgco=
X-Google-Smtp-Source: AGHT+IH0NjkkHSj9T6APPWpVRVfubsNypDIzlnU/9b/Vu3SxbdzPys5SGaMdd/Vj00lFSk/gZ8JQUA==
X-Received: by 2002:a5d:5c12:0:b0:3a5:52cc:346e with SMTP id
 ffacd0b85a97d-3b1fd74c02cmr4067824f8f.6.1751522984509; 
 Wed, 02 Jul 2025 23:09:44 -0700 (PDT)
Received: from localhost (111-240-130-205.dynamic-ip.hinet.net.
 [111.240.130.205]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-74af56d49aesm16521991b3a.139.2025.07.02.23.09.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Jul 2025 23:09:43 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] dl: fix grub_dl_is_persistent() for EMU
Date: Thu,  3 Jul 2025 14:09:41 +0800
Message-ID: <20250703060941.14883-1-glin@suse.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=glin@suse.com; helo=mail-wm1-x335.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Daniel Axtens <dja@axtens.net>, Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiBhdHRlbXB0aW5nIHRvIGJ1aWxkIGdydWItZW11LCB0aGUgY29tcGlsYXRpb24gZmFpbGVk
IHdpdGggdGhlCmZvbGxvd2luZyBlcnJvciBtZXNzYWdlOgoKaW5jbHVkZS9ncnViL2RsLmg6IElu
IGZ1bmN0aW9uIOKAmGdydWJfZGxfaXNfcGVyc2lzdGVudOKAmToKaW5jbHVkZS9ncnViL2RsLmg6
MjYyOjE6IGVycm9yOiBubyByZXR1cm4gc3RhdGVtZW50IGluIGZ1bmN0aW9uIHJldHVybmluZyBu
b24tdm9pZCBbLVdlcnJvcj1yZXR1cm4tdHlwZV0KClRvIGF2b2lkIHRoZSBlcm9yciwgbWFrZSB0
aGUgZnVuY3Rpb24gYWx3YXlzIHJldHVybiAwLgoKRml4ZXM6IGJhOGVhZGRlNmJlMSAoZGw6IFBy
b3ZpZGUgYSBmYWtlIGdydWJfZGxfc2V0X3BlcnNpc3RlbnQoKSBhbmQgZ3J1Yl9kbF9pc19wZXJz
aXN0ZW50KCkgZm9yIHRoZSBlbXUgdGFyZ2V0KQoKU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGds
aW5Ac3VzZS5jb20+CkNjOiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4KQ2M6IFN1ZGhh
a2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KLS0tCiBpbmNsdWRlL2dydWIv
ZGwuaCB8IDEgKwogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspCgpkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9ncnViL2RsLmggYi9pbmNsdWRlL2dydWIvZGwuaAppbmRleCBiODEzNWM4ZjMuLjUz
YmY5YWJkYiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2RsLmgKKysrIGIvaW5jbHVkZS9ncnVi
L2RsLmgKQEAgLTI1OSw2ICsyNTksNyBAQCBncnViX2RsX3NldF9wZXJzaXN0ZW50IChncnViX2Rs
X3QgbW9kIF9fYXR0cmlidXRlX18oKHVudXNlZCkpKQogc3RhdGljIGlubGluZSBpbnQKIGdydWJf
ZGxfaXNfcGVyc2lzdGVudCAoZ3J1Yl9kbF90IG1vZCBfX2F0dHJpYnV0ZV9fKCh1bnVzZWQpKSkK
IHsKKyAgcmV0dXJuIDA7CiB9CiAjZWxzZQogc3RhdGljIGlubGluZSB2b2lkCi0tIAoyLjQzLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
