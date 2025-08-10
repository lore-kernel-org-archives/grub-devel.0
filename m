Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D9406C87FCF
	for <grub-devel@archiver.kernel.org>; Sun, 10 Aug 2025 16:56:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ul9Kl-0002aS-Oo; Sun, 10 Aug 2025 12:55:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxluoxiii@gmail.com>)
 id 1ul98x-0005lP-4X
 for grub-devel@gnu.org; Sun, 10 Aug 2025 12:43:35 -0400
Received: from mail-io1-xd2b.google.com ([2607:f8b0:4864:20::d2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <maxluoxiii@gmail.com>)
 id 1ul98t-00057u-2D
 for grub-devel@gnu.org; Sun, 10 Aug 2025 12:43:33 -0400
Received: by mail-io1-xd2b.google.com with SMTP id
 ca18e2360f4ac-883e23706c7so279955939f.3
 for <grub-devel@gnu.org>; Sun, 10 Aug 2025 09:43:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1754844208; x=1755449008; darn=gnu.org;
 h=content-transfer-encoding:subject:from:to:content-language
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to;
 bh=gJLbHfjzmYb+bROMzF6WscBD6RmL83DypnI3JjR2QqI=;
 b=BJzrVaDSBob/be6p1hOV2R75nIECxSmPir1d6Z9yarSc+OsThr03WqAJCN76yTATCp
 pZVWI+NcbdsgbNyZcVRVVy4TRfwnwJUy09l4WDsrgmJMz/FYt5lijCRQjsx2gwt2ii/s
 eU0faLjfh1O4fIaed3ogis/2vDlsbvab0fLqQzIPk45LZrQKxza4zhaRrrO3jlb6vnAp
 skKCbdK64NhAc1TVb9ruZHm7pkIpk0YZyKN5Vtz91Iqq/GRh3AIj3b5uKF1mlb1RyT71
 A8UOXry15LSDnKNEOpOJqzoVZZbOhSfFzlEnOqhlQL95LkQ23+MgJDZffdU6aOapd8EG
 wqsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754844208; x=1755449008;
 h=content-transfer-encoding:subject:from:to:content-language
 :user-agent:mime-version:date:message-id:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=gJLbHfjzmYb+bROMzF6WscBD6RmL83DypnI3JjR2QqI=;
 b=DZYGaSglNbwMQdB5ugPbAk2zDx0n+oQ/l0THcL3j8qKd7oAnKoypg5I7xTRtZML3lo
 RFyP/oVBdWLnWTt8oQe8I+5LY/PgbGr2zwC6t5dr7G9LQ8pfTqkeD6B/9Xe+E/nkZXcx
 695cDeG2VbwZq6rFJLbzUtepeHTwgvhiBjmzVOz9mzNJ3+iuK9GWXllr9IRt2gC+iB2j
 zuXRDO43fjqEHqlrhhAltDMvSi149vY0HZfbtddocEGJ7xRuPVEh/moFcyUjYaHanLlh
 fpLLFB8RkLeG4hwDvbp2fJSE8UXAR2MIqkwKJQwBR7j/1lOI0I+H5xO+q0IhD0E3jZSX
 KzTQ==
X-Gm-Message-State: AOJu0Yz+sxeF3+7dBlDMiEw2fSv/CReL2v0OzJUMUFKwtx319rywqUYm
 u+qSS49+2HoFAHPCovuROInkQSQeLSxT1lmS8KruN4uu/X9tusf2L8pW7hwSRw==
X-Gm-Gg: ASbGncsJflPjmqw7f4nL8YKxDmehJofE2fysTobCmZM8oHrreaqCB2TgE4PWiPl21Cp
 Je7pxeThrO5LMtP2GueBjOy61OtltDWodt32r4Ulpo6cZenlASKvgcm1gF9Z4deMS9DANpxZkQg
 wXYW4tDxOoBQTpdRstOkZb2w+JciOHUUmIa1nTGNmIwO3zwKz5KGOn7Fmw2Q6wU/0bEq6IUZLcw
 wOqnuKKvR4Lj+XzgVApp9woLJrZB0riT8sImNG9bSlVjWNu9W8xIb7DDuoVM5RVD9nWTR1unb9j
 UUvT8Yl5/1FTSPwblk2PFheFa2GMSgR6vydXfG8lzzurpIEQzRfimnAiXoBJ1ClaVIckt8FkDJF
 KRG9RXzwae7KDe99Cq00apdvIoPOX8Kw3GW9Dkj90
X-Google-Smtp-Source: AGHT+IGa+RbFq2Aev8fe6/OjzcIaVRq/sjrJ+R5IHwWWbE2DYBLKJVnccn2mNPLVZVyBjqkvODyXcQ==
X-Received: by 2002:a05:6e02:16cb:b0:3e5:482b:4e70 with SMTP id
 e9e14a558f8ab-3e5482b50ebmr41169285ab.17.1754844207890; 
 Sun, 10 Aug 2025 09:43:27 -0700 (PDT)
Received: from [192.168.0.19] ([71.37.219.176])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3e533cc1ebcsm28809135ab.31.2025.08.10.09.43.26
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 10 Aug 2025 09:43:26 -0700 (PDT)
Message-ID: <8262fae5-ddc6-42e1-801f-a52effce2b9b@gmail.com>
Date: Sun, 10 Aug 2025 11:43:27 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: grub-devel@gnu.org
From: Maxiwell Luo <maxluoxiii@gmail.com>
Subject: Question about NVMe support
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2b;
 envelope-from=maxluoxiii@gmail.com; helo=mail-io1-xd2b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 10 Aug 2025 12:55:45 -0400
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGVsbG8sCgpJIHNhdyB0aGF0IHRoZXJlIHdhcyBhIHBhdGNoIHN1Ym1pdHRlZCBieSBWbGFkaW1p
ciBvbiAyMDI0LTA1LTE2IAooaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnVi
LWRldmVsLzIwMjQtMDUvbXNnMDAxMjUuaHRtbCkgdG8gCmFkZCBzdXBwb3J0IGZvciBOVk1lIGlu
IEdSVUIsIGFuZCBJJ20gY3VyaW91cyBhYm91dCB0aGUgc3RhdHVzIG9uIHRoaXMgCmZlYXR1cmUu
IElzIHRoZXJlIGFueXRoaW5nIEkgY291bGQgZG8gdG8gaGVscCBtb3ZlIHRoaXMgZm9yd2FyZD8K
CkFwb2xvZ2llcyBpZiB0aGlzIGlzbid0IHRoZSByaWdodCBwbGFjZSB0byBhc2s7IEknbSBub3Qg
ZmFtaWxpYXIgd2l0aCAKdGhlIHVzZSBvZiBtYWlsaW5nIGxpc3RzLgoKQmVzdCwKCk1heGl3ZWxs
IEx1bwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
