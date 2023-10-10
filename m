Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CD1CBCD8CAE
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 18:21:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqHMJ-0004EX-BY; Tue, 10 Oct 2023 14:21:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qqHMH-0004C7-5r
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:21:29 -0400
Received: from mail-ua1-x92f.google.com ([2607:f8b0:4864:20::92f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qqHMF-0000cE-4T
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:21:28 -0400
Received: by mail-ua1-x92f.google.com with SMTP id
 a1e0cc1a2514c-7b102a6565eso2031417241.0
 for <grub-devel@gnu.org>; Tue, 10 Oct 2023 11:21:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1696962085;
 x=1697566885; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=a3Hp1GSLr8I0ydX+wBIC4wdfQsDvtyX7O1oWqLFD9Io=;
 b=L22Aw6D46sviaJUdJxxELR2ipsI7xkpTx2iCumbd3ZycpCNUX67krlLUHTxOqRrpN/
 P7X43exsnvghta0Owz4P+wujQSEtkxFpMSA5NiP0pu224qUZQ6c0QctcLf5NXw42993F
 xK+RuL9CVICaBUIcuhuzm9uN/bgbRZmZGwV2it+Qg/yNiT8eT9ffti0t5S9XPilFhDHB
 8LPzFiYVpcBB8+LpbbdVT05vLRpmJ3RqT68oqq+fcc3giaDeINBBzqXRsY6phqjLp+6S
 jirMIul6A25aqwimdx9HI+vLudL71p0qOPwOf/rks5BfLQlHLyA/k3XTHB4V37ptnw/D
 AX2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696962085; x=1697566885;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=a3Hp1GSLr8I0ydX+wBIC4wdfQsDvtyX7O1oWqLFD9Io=;
 b=xOgti+epn4rC9SezqtuaKQNhi64MgHKeH4HGGjdgOgXjRjxlg6Y/jUWliplpiDAx4X
 b3leTO/YiKYGDoAF8+HFSGsMQprzHAxDWE8KX0ZTztGqlYqGQRU1FHmXQhT0N13jSvb/
 LSpqrRpEoEyOou6pr54xnERhztzEUY/Bb61/Apb/4uTfqCkuWBGVQ6i6y43jPREVphUx
 8DHrsk2QId0AEkjP0ky5KGw60DVYpqyXZhxJCBgeGynt7oebCrFN4+jegD0P08M/2XUc
 MAiX8M8GaBy0n+PvxezUI5/QH2ke7KsgsRHaOvQdrPIuaYtMtiZqlQ1ICIs/fUdyg4Qj
 u9HA==
X-Gm-Message-State: AOJu0YxeLcP+R2TYI3A3+kd6PUM9SVhz7Oyfo44gi/+HesIhMj7hg2Ft
 UgDBCeP+eI1gJocL/5H9J4DQUcHwmp+HjIISSjA=
X-Google-Smtp-Source: AGHT+IF1HP6K5JipriwvWNUThoG6Vfn7+0TXP9KrQodb8PhSYpU2UAQuOm2rkjdouPEjbbdyDBkhFw==
X-Received: by 2002:a67:ebd3:0:b0:452:86db:8b22 with SMTP id
 y19-20020a67ebd3000000b0045286db8b22mr17474320vso.10.1696962085597; 
 Tue, 10 Oct 2023 11:21:25 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 df42-20020a056102442a00b004546c2bfd2bsm887518vsb.13.2023.10.10.11.21.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Oct 2023 11:21:25 -0700 (PDT)
Date: Tue, 10 Oct 2023 13:21:18 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 10/13] configure: Add *BSD font paths
Message-ID: <20231010132118.51e8aa1f@crass-HP-ZBook-15-G2>
In-Reply-To: <CAEaD8JPptthcK=hFnE3HZ7V6t6Em2KhNyPEK5hOs24n8dsiJiw@mail.gmail.com>
References: <CAEaD8JPptthcK=hFnE3HZ7V6t6Em2KhNyPEK5hOs24n8dsiJiw@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::92f;
 envelope-from=development@efficientek.com; helo=mail-ua1-x92f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gU3VuLCA4IE9jdCAyMDIzIDE2OjAyOjAyICswMjAwCiJWbGFkaW1pciAncGhjb2RlcicgU2Vy
YmluZW5rbyIgPHBoY29kZXJAZ21haWwuY29tPiB3cm90ZToKCj4gCgpUaGlzIGlzIHJlbWluZHMg
bWUgb2YgYWxsIHRoZSBvdGhlciBwYXRjaGVzIGFkZGluZyBzdXBwb3J0IGZvciB2YXJpb3VzCmlu
c3RhbGwgcGF0aHMgbm90IGN1cnJlbnRseSBpbmNsdWRlZC5bMV1bMl1bM10KClsxXQpodHRwczov
L2xvcmUua2VybmVsLm9yZy9ncnViLWRldmVsLzIwMjExMjA2MjIyNTQyLjIwMDY4LTEtcmhhcndv
b2RAcmVkaGF0LmNvbS8KWzJdIApodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRldmVsLzIw
MjAwNTI3MjAzNDM0Ljg3MTk5LTEtZmFiaWFuQGdyZWZmcmF0aC5jb20vClszXQpodHRwczovL2xv
cmUua2VybmVsLm9yZy9ncnViLWRldmVsL0NBRXZVYTdrYTRkcGZMN0FMVmY4d1MzPWN6WisxeSsz
SFVTY241S29MWGlZRld1amhSUUBtYWlsLmdtYWlsLmNvbS8KClRoZXNlIG1pZ2h0IGJlIHdvcnRo
IGFkZGluZyBpbnRvIHRoZSByZWxlYXNlLgoKR2xlbm4KCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
