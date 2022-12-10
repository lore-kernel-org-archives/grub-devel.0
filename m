Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p3rfb-0000tg-JD
	for mharc-grub-devel@gnu.org; Fri, 09 Dec 2022 23:41:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <programmer11180@programist.ru>)
 id 1p3rfZ-0000tP-Ax
 for grub-devel@gnu.org; Fri, 09 Dec 2022 23:41:01 -0500
Received: from forward106j.mail.yandex.net ([5.45.198.249])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <programmer11180@programist.ru>)
 id 1p3rfX-0000il-7a
 for grub-devel@gnu.org; Fri, 09 Dec 2022 23:41:01 -0500
Received: from sas1-bf48a613a597.qloud-c.yandex.net
 (sas1-bf48a613a597.qloud-c.yandex.net
 [IPv6:2a02:6b8:c14:3327:0:640:bf48:a613])
 by forward106j.mail.yandex.net (Yandex) with ESMTP id BA5F66BD6E90;
 Sat, 10 Dec 2022 07:40:49 +0300 (MSK)
Received: from mail.yandex.ru (mail.yandex.ru [46.0.176.49])
 by sas1-bf48a613a597.qloud-c.yandex.net (mxback/Yandex) with HTTP id
 TeSmnq0XE8c1-tmUq20Bn; Sat, 10 Dec 2022 07:40:49 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=programist.ru; s=mail;
 t=1670647249; bh=BlIZrkDAFa4+z2PFsOw2jA6S3isgw7obWG0IxnCjYUI=;
 h=Message-Id:Date:Subject:To:From:Cc;
 b=CIq5vAHkAbCF2TYGVai45wuYfVMdIZrPyw4/9BvV4GFSJ7cgqjA6dDx8Df/RZgSqj
 v0CC1upXhcbwdusCOfC8/Xa3NSu0C3O24Xl4MmdB4t5/vXoFpk6nCnxOypUh+NcHgf
 zUZvlbxrxzsNac0Yl/g9mTgishkN1dJ+tlLvcupk=
Authentication-Results: sas1-bf48a613a597.qloud-c.yandex.net;
 dkim=pass header.i=@programist.ru
Received: by 75kgpxz2ulrlc6px.sas.yp-c.yandex.net with HTTP;
 Sat, 10 Dec 2022 07:40:47 +0300
From: =?utf-8?B?0L/RgNC+0LPRgNCw0LzQvNC40YHRgiDQvdC10LrRgtC+?=
 <programmer11180@programist.ru>
To: dja@axtens.net
Cc: steve@einval.com, grub-devel@gnu.org, 1021846@bugs.debian.org,
 programmer11180@programist.ru, sudhakar@linux.ibm.com, list@eworm.de,
 rharwood@redhat.com
Subject: [programmer11180@programist.ru: Bug#1021846: grub-install is broken
 since 2.06-3: error: unknown filesystem]
MIME-Version: 1.0
X-Mailer: Yamail [ http://yandex.ru ] 5.0
Date: Sat, 10 Dec 2022 07:40:47 +0300
Message-Id: <134361670647247@75kgpxz2ulrlc6px.sas.yp-c.yandex.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset=utf-8
Received-SPF: pass client-ip=5.45.198.249;
 envelope-from=programmer11180@programist.ru; helo=forward106j.mail.yandex.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 10 Dec 2022 04:41:02 -0000

Hello. Sorry for long wait.

>программист некто: could you please try these changes and report back?

I tried the first patch with grub 2.06-7. Result: grub-install works without error.

