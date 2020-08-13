Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k6Eaw-0007A6-E6
	for mharc-grub-devel@gnu.org; Thu, 13 Aug 2020 10:52:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57578)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jan@nitrokey.com>) id 1k6Eau-00079z-Rv
 for grub-devel@gnu.org; Thu, 13 Aug 2020 10:52:41 -0400
Received: from mailout.dotplex.com ([185.231.124.8]:41425)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jan@nitrokey.com>) id 1k6Eas-0005ab-AE
 for grub-devel@gnu.org; Thu, 13 Aug 2020 10:52:40 -0400
Received: from remote.ip.hidden (remote.ip.hidden [127.0.0.1])
 (Authenticated sender: jan@suhr.org)
 by mailout.dotplex.com (Postfix) with ESMTPA id 960611FD16
 for <grub-devel@gnu.org>; Thu, 13 Aug 2020 16:52:31 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nitrokey.com;
 s=dotplex-mailout-200425; t=1597330351;
 bh=Trb/aITNsMoMQ1Np6rwkhfTtrbcQcmDOfPNEPFH7308=;
 h=From:Subject:To:Date:From;
 b=m5nHm4Niep4l/lvtgS0mnYW0foTwlaOpph+2qAh94IaODu1IFq6uPTVfy5RmyF01T
 GO1H2sKaZNvna3uMAElO/6qTcVBR+JE7lBidcuFpTBu1eX24QsMgymUtfBjcMEbexp
 oXnkR9Z5CwzOY1x82Y6en0vCJRIGnLi6cDrM+24NyPcAWpz5x8pryReFNvNVCFiayi
 id5yw+boNGgt3JxILX9aO/QGcHl2JSpB/THVozhUOQVVn4TTLLaQz0zcBhNtsQY7cK
 5yCcbOK6JT6M6xtbHvv2hpWrA7lTYcv844dJ1U5CeRbsIT3ccgBPEk7PjIJv5aJ3L3
 Go0taDaO8MJhw==
From: Jan Suhr | Nitrokey <jan@nitrokey.com>
Subject: announcing XHCI support (USB 3.0)
Autocrypt: addr=jan@nitrokey.com; prefer-encrypt=mutual; keydata=
 mFIEXU2VahMIKoZIzj0DAQcCAwS+USrAcmO5AyEq+BZr0jBeTFuKGRAGz7tiPzI36AP61265
 FhINOzgEKteLbshI+4da/R+I5lYPucvPU+kAgSJ1tBtKYW4gU3VociA8amFuQG5pdHJva2V5
 LmNvbT6IkAQTEwgAOBYhBC0Yn2YZAZyk5Y+qPLackTgbO4PHBQJdTZVqAhsDBQsJCAcCBhUK
 CQgLAgQWAgMBAh4BAheAAAoJELackTgbO4PH6f8A/jztnokCzl2VoHp+N4VM690es+rQpbNb
 ZFlQIzSN0iuFAQC/a7eFbNIrBD/x1nv3LemRV5uFXdo00SPLn2VBH1InXrhWBF1NlWoSCCqG
 SM49AwEHAgMEP4Xoe6QjRiTxV/+TEuzeajuJVDEIwvzZPxuiypRkyaF9oDOd76cenaiJrmO3
 cwrKhq4K1q+vNP4P071HXomICwMBCAeIeAQYEwgAIBYhBC0Yn2YZAZyk5Y+qPLackTgbO4PH
 BQJdTZVqAhsMAAoJELackTgbO4PHaBsBAI3p+9fzemqREimh2qO7cdEdM2eTMw6RonMOwoBC
 bm9/AP9rqEVBM7pfuPx8rae+JMi6n9SKUhIqUuohRWbkp+Pl0g==
To: grub-devel@gnu.org
Message-ID: <bf600c79-7e57-5a57-4e54-8b37751fb81e@nitrokey.com>
Date: Thu, 13 Aug 2020 16:52:31 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.10.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.231.124.8; envelope-from=jan@nitrokey.com;
 helo=mailout.dotplex.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/13 10:52:32
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 13 Aug 2020 14:52:41 -0000

Hi!
We just published our development of XHCI (USB 3.0) support for GRUB
[1]. It was tested with Supermicro X11SSH-TF. Currently it's a fork of
GRUB and we would like to get it merged into mainline GRUB. Any
interest, feedback?

This fork was developed for us by 9elements. Many thanks to their
skilled developers!

Best regards,
Jan

[1] https://github.com/Nitrokey/grub

