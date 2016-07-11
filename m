Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bMTdE-0004MV-Nn
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2016 01:19:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36939)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bMTdC-0004MK-Db
	for grub-devel@gnu.org; Mon, 11 Jul 2016 01:19:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bMTd6-0006YE-EJ
	for grub-devel@gnu.org; Mon, 11 Jul 2016 01:19:45 -0400
Received: from mail-lf0-x232.google.com ([2a00:1450:4010:c07::232]:32997)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bMTd6-0006YA-67
	for grub-devel@gnu.org; Mon, 11 Jul 2016 01:19:40 -0400
Received: by mail-lf0-x232.google.com with SMTP id f6so61847062lfg.0
	for <grub-devel@gnu.org>; Sun, 10 Jul 2016 22:19:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-transfer-encoding;
	bh=0HD+sXudmBu4eTss40OGNLuXtm1SZvBw0TB7bJF4j7c=;
	b=GSUA6sdtMRU4I7h3SkL80SoZsxC3kYbHkNmNYgpH3tUkH0w5DklJh/EPHc09nBSGzZ
	CDD1ePkqlh37OrNKz5KNUbLYjSIOzTLXrwLNDz0XnduX7eYptHhugfhIwanBhC4XlkvT
	Rt4DMKtl/Qe4qlMZ/NfMf3sdyDnA+Wqdbn3yL5yCvtRESq2DKZyEpHv+wk67sQkqRTH8
	PUeF/pj7Ut+IMSlt6KSWfrnuKlkOCkXakU03eBglsSW0XQbBCIgB9kEl9FNt2LG1Djnx
	rmM4Vv8fbt0o7/mxuk2FXxvgPBfHM1Q25LlCQTqyq1j/22rp8fW7v8oPQ4KLqtgwVBL/
	tzpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-transfer-encoding;
	bh=0HD+sXudmBu4eTss40OGNLuXtm1SZvBw0TB7bJF4j7c=;
	b=XPNUJ0oNC74WPlpaPwkRR4+yGL5403zbPGOoPmB0GtUhTn9aZ36SfsGUtmPeXLmB+I
	ZL1k6mzZp+mOr93OF+EqhkqxqUpXCQJbVoQntqS+RgXHaktsaFNuA+T5i1obz+Or2J4C
	wv2EnZBGNMJ+xldN2smh6H5f/fyA4Almm8amq22wdyFWktRl17peCXsEFRFQzT9AYgfj
	lN7CDBhXltea7cIDXrW3Kh5m3isVR+KnzsfnVNk8JjWUyJOh+Il3xbI8OUtjxu0tBC7H
	PPByy0g+uyzk4W94ig4yfsNwJDqVme6oUJnERqRgCHG3sdYIAQ2BYNUKS57P1i4TV+37
	sfYA==
X-Gm-Message-State: ALyK8tKdj8wGtlsDdjN0J0AJOD0sHo2SBLbhDXjNb1fLXL2WE29vdEY2rvh/DHcu8cGu3A==
X-Received: by 10.25.32.85 with SMTP id g82mr5648658lfg.184.1468214375500;
	Sun, 10 Jul 2016 22:19:35 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231]) by smtp.gmail.com with ESMTPSA id
	u14sm1971338lja.11.2016.07.10.22.19.34 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 10 Jul 2016 22:19:34 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: ext4 inline data branch updated
Message-ID: <57832C65.9090709@gmail.com>
Date: Mon, 11 Jul 2016 08:19:33 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.8.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::232
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 Jul 2016 05:19:47 -0000

As of 1.43 e2fsprogs officially support setting of inline_data feature
(kernel support was present for a long time). I updated
http://git.savannah.gnu.org/cgit/grub.git?h=andrey%2Fext4_inline_data
branch with current master. ext4 tests passed as well as several ad hoc
manual tests with small files. Please give it a try.

inline_data is not yet default, so I would like to give it more testing
(especially on more exotic platforms) and target for post 2.02.

