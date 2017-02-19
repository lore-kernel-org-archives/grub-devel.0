Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cfLBO-0003Nv-KG
	for mharc-grub-devel@gnu.org; Sun, 19 Feb 2017 01:41:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39634)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cfLBM-0003Nn-6w
	for grub-devel@gnu.org; Sun, 19 Feb 2017 01:41:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cfLBJ-0007iW-4J
	for grub-devel@gnu.org; Sun, 19 Feb 2017 01:41:16 -0500
Received: from mail-lf0-x233.google.com ([2a00:1450:4010:c07::233]:34948)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cfLBI-0007iI-TR
	for grub-devel@gnu.org; Sun, 19 Feb 2017 01:41:13 -0500
Received: by mail-lf0-x233.google.com with SMTP id z127so37225980lfa.2
	for <grub-devel@gnu.org>; Sat, 18 Feb 2017 22:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-transfer-encoding;
	bh=5lSGz1xs4kcgSWhWVuLUHN4drmnhQrkAja5xM1CcvCo=;
	b=buOHJXZv3k8lV7nLqmW1+WRlFEAM0EyYdK+fjACIrBc/w4iKNfn4bhFNr/aMqmHlMY
	MqacWc4HGXFY+kuUZx4mkGYhP9P4Q5jHTsHGmCCkeLv9WTXzkNfAvdaI1kXq7RNYQXVs
	OHVRdOoW5J4PrESidRAZwNcRHx54EgxCzaqKlpnEazCj2VeP8DG9LSEZMnRdkY15FlZA
	10tVsMhRbApyCCGTCuyrzCpqCHS3HysqMYrNcL5zNTmMVvXSn1LWHh8TP+58pqMciK3H
	lR74kH5wcWidB+3OwXQkQ40JNjBgmMJyJIupseXQm9ugKNER7QF7CHXtvNmxid+KLgpF
	eayA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-transfer-encoding;
	bh=5lSGz1xs4kcgSWhWVuLUHN4drmnhQrkAja5xM1CcvCo=;
	b=cxpTcL/VdKFKDSu/Avip3TQIa8n5rI+5vrLZZnj0q6bAet7j0eOsa39oGBoYNwT4fP
	+B/g3irOeKxXX8Xamq/324XB3Si23rMjoyq3YQkWblfqjIMTz4L+sC9LY7tD9G0cscsw
	q7xL2J/V5UsA+Jk3pnx3FBxJYiuwRGeTZ4Ih4CGEn+SWkMtepaQUKnjK6iI0b7GvWm4U
	wKq2V079s6YWFb7vBQP01igsmoCLGyN10zEt2lNbtHp/5RShuYuiBI/a8miu13aHxY1r
	OtVWTU7AiEsmlhhhPsaIxU9NqfWd2JwoUMNHa4kahiCP2ukqpfRpDXt1AL5sUzVih83J
	CZxg==
X-Gm-Message-State: AMke39l+Pz84ZKuJL4o34f+qCjEUWr0OsoJiXCKUroifXntUAqsXpbt4RAZwVW3v9/kDQw==
X-Received: by 10.25.216.3 with SMTP id p3mr4202461lfg.16.1487486471391;
	Sat, 18 Feb 2017 22:41:11 -0800 (PST)
Received: from [192.168.1.6] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129])
	by smtp.gmail.com with ESMTPSA id v2sm4084214ljb.22.2017.02.18.22.41.10
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 18 Feb 2017 22:41:10 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: kernel build still pulls in host includes even with -nostdinc
Message-ID: <ddaf2e0c-e8ba-fe59-4774-38426bcee865@gmail.com>
Date: Sun, 19 Feb 2017 09:41:10 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::233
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
X-List-Received-Date: Sun, 19 Feb 2017 06:41:17 -0000

Could someone comment on this?

gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W  -DGRUB_MACHINE_PCBIOS=1
-DGRUB_MACHINE=I386_PC -m32 -nostdinc -isystem
/usr/lib/gcc/x86_64-linux-gnu/5/include

So we do have definitions from /usr/lib/gcc/x86_64-linux-gnu/5/include used.

How harmless/harmful is it?

