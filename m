Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AD74AE7B5E0
	for <grub-devel@archiver.kernel.org>; Wed,  4 Oct 2023 09:31:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnyDy-0005tN-LR; Wed, 04 Oct 2023 05:31:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qnyDo-0005kf-I2
 for grub-devel@gnu.org; Wed, 04 Oct 2023 05:31:12 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qnyDj-0002uM-M5
 for grub-devel@gnu.org; Wed, 04 Oct 2023 05:31:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1696411865;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type;
 bh=Sh+eXYV2K6o5EaoP2vG67N1PYyBxZHam5YI4V+50x58=;
 b=a0PmjKxRs+pv/LVbe2wMVta2Da6rYDAAp4JEknrXhGSuiXPLWZIlHnknqzO7QXfL2knQDa
 i7aJnESMUXWqavAwuWxSuG4GVQ4LxZvZoJjEVZg9WlLb3915GvTEmUry7dEyYuBkzbBHfX
 Yml9ObmcF1LLKMa5PgXjV51FUDLfuhA=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-154-_LuiVFEKNhCYNKkwDJ9wtg-1; Wed, 04 Oct 2023 05:31:04 -0400
X-MC-Unique: _LuiVFEKNhCYNKkwDJ9wtg-1
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-5041a72d2edso1813466e87.1
 for <grub-devel@gnu.org>; Wed, 04 Oct 2023 02:31:03 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696411862; x=1697016662;
 h=to:subject:message-id:date:user-agent:from:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Sh+eXYV2K6o5EaoP2vG67N1PYyBxZHam5YI4V+50x58=;
 b=YCwvyY7HDmB7ZZnwO54WDUevJkgGMpyQQVVE8jqloTzK2Z9L65oBbW/vUVcf/hVWdk
 klCM+NTSBIwCCWrIBqseq3ZH9grTR31ptJf5ITL0ye2KhX3lsGu1n1ElVHrCZFhRQsGe
 ra8yhSNBdLmlTO0/iZdC9Q9tJJCtmb0lTopNQ6zthApmMO0CMJN7PVfcVJXSx1dRqrC2
 NnT0Kj/eVtko6vuRZsHbRS8/GRTt7hEjYXib8ZsyAY6BtBVLx4LUPjaLe5mqMoH1XoFG
 ZNiSQxj+0fjTJQf1cZMc9Y/UOX1vALEr6dWhlPg80uvhMlbqaIBPoFxVXDCRvm2rQw63
 +Mdg==
X-Gm-Message-State: AOJu0YwIWT5kYYLXG61rv2yE+nKq1Oz0uiTZW2N30b80zDp98wPDyiYI
 pBwFnakFSLtqERcBMAm2aivqJt3iEv1js7lEVCek3DJo1J28130CudEQzG+MUn8b0k4ERpwFv9t
 5ptJLwqSe2koPRWJfxlN+qJ4j/uKiEGCaTaE=
X-Received: by 2002:ac2:4da7:0:b0:505:7113:1d0f with SMTP id
 h7-20020ac24da7000000b0050571131d0fmr1243909lfe.13.1696411862337; 
 Wed, 04 Oct 2023 02:31:02 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGUBc5H3VEdcZy8bJayNweACfzsl82EN0/6KKykQjPrijNMjrAlZExN+0S1ykJpsP/MkrJ6SvAr0SwpAkKLM40=
X-Received: by 2002:ac2:4da7:0:b0:505:7113:1d0f with SMTP id
 h7-20020ac24da7000000b0050571131d0fmr1243902lfe.13.1696411862004; Wed, 04 Oct
 2023 02:31:02 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 4 Oct 2023 02:31:01 -0700
MIME-Version: 1.0
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Wed, 4 Oct 2023 02:31:01 -0700
Message-ID: <CA+bRGFqEZ8hJzH58Yw4vSgmq+8kGXSpa3DF3nm1U6ow+sr3jQw@mail.gmail.com>
Subject: Module dependencies
To: grub-devel@gnu.org
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SGksCgpJcyB0aGVyZSBhIHdheSB0byBzcGVjaWZ5IGRlcGVuZGVuY2llcyBmb3IgYSBtb2R1bGU/
IEFzIGluIGEgbGlzdCBvZgpvdGhlciBtb2R1bGVzIHRoYXQgbmVlZCB0byBiZSBsb2FkZWQgYmVm
b3JlPwoKSSBmb3VuZCBhIG1hY3JvIG5hbWVkIEdSVUJfTU9EX0RFUCBpbiBkaC5oLCBidXQgd2hl
biBJIHVzZSBpdCBpbiB0aGUKbW9kdWxlJ3MgLmMgZmlsZSBJIGdldCBlcnJvcnMgYWJvdXQgYSBt
aXNzaW5nIC5tb2RkZXBzIHNlY3Rpb24uIEl0IGFsc28KZG9lcyBub3Qgc2VlbSB0byBiZSBpbiB1
c2UgYW55d2hlcmUuCgpIb3cgYXJlIGRlcGVuZGVuY2llcyBoYW5kbGVkPyBJIGxvb2tlZCBhdCBt
b2RkZXAubHN0IGFuZCBpdCBkb2VzIG5vdApzaG93IGFueXRoaW5nIGxpc3RlZCBmb3IgdGhlIG1v
ZHVsZSBJIGFtIHdvcmtpbmcgb24sIHdoaWxlIG90aGVyIG1vZHVsZXMKaGF2ZSBhIGxpc3Qgb2Yg
ZGVwZW5kZW5jaWVzLiBXaGF0IGFtIEkgbWlzc2luZyBoZXJlPwoKVGhhbmtzIGEgbG90LAoKIE9s
aXZlcgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
