Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mJdiE-0000cn-NB
	for mharc-grub-devel@gnu.org; Fri, 27 Aug 2021 11:24:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59316)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mJdiD-0000bj-3G
 for grub-devel@gnu.org; Fri, 27 Aug 2021 11:24:09 -0400
Received: from mail-vs1-xe2f.google.com ([2607:f8b0:4864:20::e2f]:44026)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <erwanaliasr1@gmail.com>)
 id 1mJdiB-0006s4-F2
 for grub-devel@gnu.org; Fri, 27 Aug 2021 11:24:08 -0400
Received: by mail-vs1-xe2f.google.com with SMTP id m19so4829955vsj.10
 for <grub-devel@gnu.org>; Fri, 27 Aug 2021 08:24:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=y4Yh2OOOYaxj4IEJiIFVsSFWayhn1z3L6eim2LdAvqE=;
 b=aAa8z3TVzBBcWs/eoV5aRpcYOVaKpKvwQSS99NNTXniX35s8nLSxK/5kKF0ytnURXP
 jXxUyvZ30uoZin8LrJV8072gqtvlg0aalsPzfwUbAxCDU6vCheejAauX2qi0MzQyLrvF
 6U8xO5yciAs4y+tcYOZvTl2HpbWSb9pqdyVh1HctPh7CneRcflxf2IzcHIZJ2doZkZ1T
 jyRxyl2nD5ddGi13W3rh6Ludl+Zx0UJdLrY7U0mcTITqKMbiuQvBSfgDta/lEfmNYoud
 05wPLZuYXu6xtXrp4PJPNol5PP6LF2hPQpZKKn+RdWq4YUyLw4U3dWW9cEx2HmwPK3ZK
 5Y0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=y4Yh2OOOYaxj4IEJiIFVsSFWayhn1z3L6eim2LdAvqE=;
 b=qR5QxAO/u74xNv8AC4+u7VZzXkb5yOkEMXc/xXaq5V+enCBlLeFYaz1UqzRhlUPZzp
 h62TmY9UwJwIOmH6JUFryUwJytnLjJ05uRZw6jscK1NvEHdlMS59hj5+bT1Kfk9FPae5
 n6AMmI7pjPthhlBufOfLJRgBfXaU3WhU/W+CZYbQ93bhYP7Nl39fh7bCOJ635B6eJjJe
 mwKaKNjmoJ7J5Me+ryJsUOrhYxYnVwJ1PaoSpprhWOZmng+/cXq/JJ0RISwOqBbsYZ9o
 A/wEsIqPCQVZyCZ6bgg/v34HLhthXVlLm0mEOjjbo31sPceUENqxlPXHKd9uBN3udiHm
 YBwg==
X-Gm-Message-State: AOAM533ZT7yMzS655BXZ+K/kSkpOZzxMGf1PWr/C/eQ+/3/F5Ya05y7a
 anW6qWV+oafiIQILGPLN1y9cY1Q0xBaRCih7P6H16BaKCUc=
X-Google-Smtp-Source: ABdhPJzP5eOzYhty+0qVgU4JEI+xCe0fPwD9z2lSYYQ0kbA5RYpTeDXnqK9hfteRgiY/SYsNfRRiXWx2LlcmlTwp6eY=
X-Received: by 2002:a05:6102:5f4:: with SMTP id
 w20mr7447293vsf.34.1630077845304; 
 Fri, 27 Aug 2021 08:24:05 -0700 (PDT)
MIME-Version: 1.0
From: Erwan Velu <erwanaliasr1@gmail.com>
Date: Fri, 27 Aug 2021 17:23:54 +0200
Message-ID: <CAL2Jzuz5UBn5CN3F+wBQ6p1LnooY_VUYC-xgULe+4KkNpmt12w@mail.gmail.com>
Subject: Resurrecting the UEFI Watchdog
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000ecf92405ca8c1266"
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2f;
 envelope-from=erwanaliasr1@gmail.com; helo=mail-vs1-xe2f.google.com
X-Spam_score_int: 1
X-Spam_score: 0.1
X-Spam_bar: /
X-Spam_report: (0.1 / 5.0 requ) BAYES_40=-0.001, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Aug 2021 15:24:09 -0000

--000000000000ecf92405ca8c1266
Content-Type: text/plain; charset="UTF-8"

Hey list,

I'd like to share again a patch that got posted a long while ago here and
never seen to get attention on it:
https://lists.gnu.org/archive/html/grub-devel/2015-09/msg00065.html

I found this patch useful as it allows my servers to reboot automatically
if grub is unable to boots within a defined time. Yes, some of my servers
don't have the hardware bios watchdog.

I can share here the patch is working fine on the infra I'm working on,
using it for 8 months in production. 50K servers are using it with success.

I get the patch downstream but think it would have its place upstream too.

If anyone wants to get a look at it, I'd be happy to help.

Erwan,

--000000000000ecf92405ca8c1266
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hey list,</div><div><br></div><div>I&#39;d like to sh=
are again a patch that got posted a long while ago here and never seen to g=
et attention on it: <a href=3D"https://lists.gnu.org/archive/html/grub-deve=
l/2015-09/msg00065.html">https://lists.gnu.org/archive/html/grub-devel/2015=
-09/msg00065.html</a></div><div><br></div><div>I found this patch useful as=
 it allows my servers to reboot automatically if grub is unable to boots wi=
thin a defined time. Yes, some of my servers don&#39;t have the hardware bi=
os watchdog.<br></div><div><br></div><div>I can share here the patch is wor=
king fine on the infra I&#39;m working on, using it for 8 months in product=
ion. 50K servers are using it with success.</div><div><br></div><div>I get =
the patch downstream but think it would have its place upstream too.</div><=
div><br></div><div>If anyone wants to get a look at it, I&#39;d be happy to=
 help.</div><div><br></div><div>Erwan,<br></div></div>

--000000000000ecf92405ca8c1266--

