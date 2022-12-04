Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p1wAf-0000pv-QC
	for mharc-grub-devel@gnu.org; Sun, 04 Dec 2022 16:05:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <programmer11180@programist.ru>)
 id 1p1uwT-0004UK-Fo
 for grub-devel@gnu.org; Sun, 04 Dec 2022 14:46:26 -0500
Received: from forward502o.mail.yandex.net ([37.140.190.204])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <programmer11180@programist.ru>)
 id 1p1uwQ-0003b1-Kc
 for grub-devel@gnu.org; Sun, 04 Dec 2022 14:46:24 -0500
Received: from myt5-01a47c4e0799.qloud-c.yandex.net
 (myt5-01a47c4e0799.qloud-c.yandex.net
 [IPv6:2a02:6b8:c12:3a16:0:640:1a4:7c4e])
 by forward502o.mail.yandex.net (Yandex) with ESMTP id D6DE925D3FA0;
 Sun,  4 Dec 2022 22:46:08 +0300 (MSK)
Received: from mail.yandex.ru (mail.yandex.ru [46.0.152.20])
 by myt5-01a47c4e0799.qloud-c.yandex.net (mxback/Yandex) with HTTP id
 vjbccV1Y3W21-W5PQcu5v; Sun, 04 Dec 2022 22:46:08 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=programist.ru; s=mail;
 t=1670183168; bh=jtvQWISdJp06JMLJZXj1+em8Ca4wyq977v/h8hj97hY=;
 h=Message-Id:References:Date:Cc:Subject:In-Reply-To:To:From;
 b=Xs4a99q6OVF+AynlEiJwAcHUoMchLIQbqs/fN/W9fwGtcN0Ny7p/ValH2BKJPmQoM
 bK5g1j6cnh594TS/CeSoDy2cFjwqsrUujDpd9XBfYsQmg3oVVQdKcamTV06aQT6KCg
 RV8lLsIHHboJL4KDQYDH/sEyxBwTa+a0G3jD41rw=
Authentication-Results: myt5-01a47c4e0799.qloud-c.yandex.net;
 dkim=pass header.i=@programist.ru
Received: by 2wwrmu3dwalq25ja.myt.yp-c.yandex.net with HTTP;
 Sun, 04 Dec 2022 22:46:07 +0300
From: =?utf-8?B?0L/RgNC+0LPRgNCw0LzQvNC40YHRgiDQvdC10LrRgtC+?=
 <programmer11180@programist.ru>
To: Steve McIntyre <steve@einval.com>,
	Daniel Axtens <dja@axtens.net>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "1021846@bugs.debian.org" <1021846@bugs.debian.org>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20221203174312.GA3245702@tack.einval.com>
References: <20221115183132.GJ3245702@tack.einval.com>
 <87wn79eukw.fsf@dja-thinkpad.axtens.net>
 <20221203174312.GA3245702@tack.einval.com>
Subject: Re: [programmer11180@programist.ru: Bug#1021846: grub-install is
 broken since 2.06-3: error: unknown filesystem]
MIME-Version: 1.0
X-Mailer: Yamail [ http://yandex.ru ] 5.0
Date: Sun, 04 Dec 2022 22:46:07 +0300
Message-Id: <1856311670182415@mail.yandex.ru>
Content-Transfer-Encoding: 8bit
Content-Type: text/html; charset=utf-8
Received-SPF: pass client-ip=37.140.190.204;
 envelope-from=programmer11180@programist.ru; helo=forward502o.mail.yandex.net
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 HTML_MIME_NO_HTML_TAG=0.377, MIME_HTML_ONLY=0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 04 Dec 2022 16:05:08 -0500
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
X-List-Received-Date: Sun, 04 Dec 2022 19:46:27 -0000

<div><div>Certainly, I will try these changes.</div></div><div> </div><div>03.12.2022, 20:44, "Steve McIntyre" &lt;steve@einval.com&gt;:</div><blockquote><p> </p><p>программист некто: could you please try these changes and report back?<br /> </p>--<br />Steve McIntyre, Cambridge, UK. <a href="mailto:steve@einval.com" rel="noopener noreferrer">steve@einval.com</a><br />  Armed with "Valor": "Centurion" represents quality of Discipline,<br />  Honor, Integrity and Loyalty. Now you don't have to be a Caesar to<br />  concord the digital world while feeling safe and proud.<br /> </blockquote>

