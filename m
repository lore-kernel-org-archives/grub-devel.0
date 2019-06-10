Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1haHIP-0002gD-OQ
	for mharc-grub-devel@gnu.org; Mon, 10 Jun 2019 06:12:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54672)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <sslayer@gmx.de>) id 1haHIN-0002g1-Ge
 for grub-devel@gnu.org; Mon, 10 Jun 2019 06:12:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <sslayer@gmx.de>) id 1haHIL-0006e8-Dn
 for grub-devel@gnu.org; Mon, 10 Jun 2019 06:12:55 -0400
Received: from mout.gmx.net ([212.227.17.21]:38451)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <sslayer@gmx.de>) id 1haHIF-0006X0-Ka
 for grub-devel@gnu.org; Mon, 10 Jun 2019 06:12:49 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1560161561;
 bh=paqB2YQL1RId3TI6EAs2wEUp1QQD9RHALUiJU14YCLU=;
 h=X-UI-Sender-Class:From:To:Subject:Date;
 b=TBFWEwv2wT95H38GMZuyM4Mb+dhlefRkU9j75eGructZoPc1aLaW3+Axb8kFM7o6o
 lGc5ikSPDCr/nt7z7NlQLcwymDNdHOpxwiPJ3K287RGirQV6PxjcjHKK9Y4dxLTDMY
 gUH0lBC4fR7hj168ssMKzF8i45vc/ViqeALT6T/k=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [185.53.157.182] ([185.53.157.182]) by web-mail.gmx.net
 (3c-app-gmx-bs78.server.lan [172.19.170.226]) (via HTTP); Mon, 10 Jun 2019
 12:12:41 +0200
MIME-Version: 1.0
Message-ID: <trinity-aecb0855-409c-49d1-88b6-e385a7165fa2-1560161561623@3c-app-gmx-bs78>
From: "Steffen Sobiech" <sslayer@gmx.de>
To: grub-devel@gnu.org
Subject: APFS support
Content-Type: text/html; charset=UTF-8
Date: Mon, 10 Jun 2019 12:12:41 +0200
Importance: normal
Sensitivity: Normal
X-Priority: 3
X-Provags-ID: V03:K1:fi7cidyuTLRDuSZI7O7YcQZFp/u/O1uaGpA2nhevFDkepJpxU24BTVS7QrObF8ZLJ58RT
 OROXfoX3rMa4tvJctuLvgCbCxYMZ81DKBzb2JAAeCdZTMJgg3OKhbTJm0ohOVi3X/Cfu7k0SN/Jg
 BMSmC1G+E1uYwT9+D1SiA6AugKQw3YpcXDc/AiVT9oLDVm+LRjbbdsSlsrQMC2lYY3HOguyhboTK
 eUlCugoQNokd7LgDetL+3ZYebLTYh6p6l7CUJY4AfCeP5K11ilxwyX0Hu5dCE3GElYB+gW88h6dm
 IM=
X-UI-Out-Filterresults: notjunk:1;V03:K0:SB6msE47C1k=:0YjcXepmkwLgzLCpsF6lZ9
 X+Aufntq0Bb4vrBN6qV6xtS9x0oh/stH0oTNcSDpbYVoG7posC2BfGMLbyZM2eElySSHilEm5
 6abp5pyb8uCFk6kL1qpMwzXZVHhpduOyLjvTrfnqyXMf2ihypMGQj0RsKOviMLOUQpG9NOL3I
 4WORQcvYLYMqbNMpZ4zAQqcv6mhUjKi3nEOwtrXgfqyLP8jkXIF2BHXpCVDa11tElLQc/fLlL
 9KByDNGLSwG8LEIfUF6+7nd/nu0ZUf/m8QWxqKqdiSjsqkFo1K6Ox5GU9Z7Jg/YTb8VB7vrl2
 vYySLMHlTtD3yK+t4ZLmEzh/dzBa4jMC+U8LEE4ez0m3XGY0lRsWkpYrq4d9V3HnybhAotgtW
 ccZgADW39ePmvZh2A5tgdcU9y34qwKNQNc5zqxDlFATSBHmg2eulsOWCNceAYU52zCDP9jL20
 7/RFg+1tFzCzrLfJ5RJTWUwCC1XfU0cNESVFNFIF5WhoGny0F/Hw70ikBmMYq7/9Eb+ciiUA7
 wYG1FH90qb+CLmbbGujgmHD0s8C7VAtBYwSWmZEqFTiV2sduj2YE5QEvltGgTj5KvNDnMMV03
 +ghW/yo9WeI3Ll8ZAlj4raq4A6iymTKeqTSFR9fiyvk2wxStDY3qoqhA==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.21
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
X-List-Received-Date: Mon, 10 Jun 2019 10:12:56 -0000

<html><head></head><body><div style="font-family: Verdana;font-size: 12.0px;"><div>Hi all,</div>

<div>&nbsp;</div>

<div>is there anything planned to add support for Apple&#39;s APFS file system to grub2?</div>

<div>&nbsp;</div>

<div>Best Regards</div>

<div>Steffen</div>

<div>&nbsp;</div></div></body></html>

