Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fXUrz-0002qS-GJ
	for mharc-grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40055)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fXUrw-0002nK-RX
	for grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fXUru-00009Z-9A
	for grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:36 -0400
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:33468)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fXUru-00008v-2Q
	for grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:34 -0400
Received: by mail-wm0-x244.google.com with SMTP id z6-v6so13066244wma.0
	for <grub-devel@gnu.org>; Mon, 25 Jun 2018 10:01:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id;
	bh=fpLi/86O3XEP0Dk3cplLUn8XBp25mlxbauxIwHELcnk=;
	b=MDzUNCz8C1HzFF7+V+OO6JtmnYYq0iLd9Kswnii2HWTlm3674c8Azg/LrBMcLUq7MP
	FcNuEGQTodlvhhVQ9763MKbcirau83A3uZBg2gpJGZQde13RPugu2JpDC9h2+QGlH5P6
	wFvJa47Z9XTU1NNWsHpwzSiru3ENv86CJX4xg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=fpLi/86O3XEP0Dk3cplLUn8XBp25mlxbauxIwHELcnk=;
	b=eaWmyPq72EESwGehvDa4szKcaVkr2pmqaqGy9tTdwIPy0F8k9WZb3Vix1RNQWqYW1G
	I0GJr+kWX7K5SgH6pNivWvkynOw4LX36E4HP1DcnyC4mjJ8tDMKNKB1+qjf1Wnyjk4mY
	jukMQp4zSWJUa43IJCKeI0YWu5ZWABiRnODQw8Ag/ybrMDc8G+L1g2zSb4brjVSWxC1I
	vCjwVI4b8sCB8TUQdwHqG9iGMljNmEJHToir5X9BQ3tSJsx4K1ntNU8pZSnS1HfN7BfF
	bJ57/WRH6/o4sWYkjcrAdJhwYHHyumDVsPzhCm4MykCadf6ST80RmS1opBFpou6s9Xhq
	LZ7A==
X-Gm-Message-State: APt69E3JSwPgxgnHcPeeeqxQLg4HIZsr+noAQcxIyBPbchRvGiaVl7GX
	o0ADTsu1yRG9xAkEtF3R4RSqit5moaU=
X-Google-Smtp-Source: ADUXVKIs7Wm7qMS1xg4cHoXcfKFznIHr46TQUBFIKnlpp2LHaXecqikk2yYlE6ZHDhYtlE6eDErO7g==
X-Received: by 2002:a1c:8893:: with SMTP id
	k141-v6mr1625034wmd.133.1529946091686; 
	Mon, 25 Jun 2018 10:01:31 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	m58-v6sm23881459wrf.61.2018.06.25.10.01.30
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 25 Jun 2018 10:01:30 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 0/2] use arm*/linux.h for file command
Date: Mon, 25 Jun 2018 18:01:27 +0100
Message-Id: <20180625170129.23106-1-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::244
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
X-List-Received-Date: Mon, 25 Jun 2018 17:01:37 -0000

We now have pretty, architecture-safe, structs and macros for
kernel image headers and magic values. Use this to get rid of
some hardcoding in the "file" command.

Leif Lindholm (2):
  commands/file: use definitions from arm/linux.h
  commands/file: use definitions from arm64/linux.h

 grub-core/commands/file.c | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

-- 
2.11.0


