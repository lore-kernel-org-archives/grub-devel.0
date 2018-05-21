Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fKdL7-0003kv-Fm
	for mharc-grub-devel@gnu.org; Mon, 21 May 2018 01:26:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50913)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mrmazda@stanis.net>) id 1fKdL4-0003kn-II
	for grub-devel@gnu.org; Mon, 21 May 2018 01:26:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mrmazda@stanis.net>) id 1fKdL1-0008EP-Ev
	for grub-devel@gnu.org; Mon, 21 May 2018 01:26:30 -0400
Received: from mail-yw0-x231.google.com ([2607:f8b0:4002:c05::231]:42995)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <mrmazda@stanis.net>) id 1fKdL1-0008E7-91
	for grub-devel@gnu.org; Mon, 21 May 2018 01:26:27 -0400
Received: by mail-yw0-x231.google.com with SMTP id q7-v6so4149862ywd.9
	for <grub-devel@gnu.org>; Sun, 20 May 2018 22:26:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stanis-net.20150623.gappssmtp.com; s=20150623;
	h=from:subject:to:message-id:date:user-agent:mime-version
	:content-transfer-encoding;
	bh=+LcMwh1qhms8p82ihzBn2L6s9cmB0J6qd/FZfeNw3nI=;
	b=Y0rtQIPE8VAVlZPzjDKdMIZPuJAULMPBzw5T5NxcMKwf9SAHGkPO7QXhosnfXBUrbR
	zRjvEmMddn0lCx2yJVj7m+0wEi1+T0XN1W0QitXA7hl4GUwtJzXqY+6vRtyogRAkm2jF
	cqVGYkbaygREEMjPTHPgEovIp+BVubrIefYPgFA9lTJh4WUptW1oSDHMQmffA/3HNadt
	C59iGqJ+9JuGDRpK0UCvF+w0pMhBJziRaCP0WZriLsHOMMfc+UKqi/mwRutmLJbE9SkR
	wbZuSINlVGJY31R37e/jqqBAVZL6NWWCUPL5zb4oyhCkVcjbx8an8AUzwtkMxAgQq85U
	Nt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:subject:to:message-id:date:user-agent
	:mime-version:content-transfer-encoding;
	bh=+LcMwh1qhms8p82ihzBn2L6s9cmB0J6qd/FZfeNw3nI=;
	b=UmDYLuseothM5SQaxahjovrIYE3elUTcxNgJpqpNBntfPuzCr9trw+dr5V41V4WbA0
	r1qQgE7h0QBtZf8kpjL8WTYd6hnGcV5KbGMOHuTUiydgweWFuFYrvHv+M+oBjGAB65Xr
	1CTJhvfR8Vu1Ro/vaPuNmN6RKqlTSioKoZFOdY5TBhYhLNsl1BNobFg0h161GPDIc/za
	UdllDwkvaaWDfEVi4p+r6pvJ221fOQG5ZGioA6yRpEde9osAX68TBQ5sP3KbQJQEkKJQ
	S+NTRb5rJMuE1/kGhuSqbfQrnvqDo1sjo1oJL+OR8SDI5PfyeKHCqY6Vwvof8Y1TXrf/
	dh/g==
X-Gm-Message-State: ALKqPwdtHQMP3m8Tr3I1raQcob190U+j78SYqOnU9ggp28uMy4xrHoY/
	NJN5wo4q0iT9Z+IMtvME7nDvgtI5
X-Google-Smtp-Source: AB8JxZoSL3K2hmy+vSku4mI8UR5b3mJTeenDpsxbLHQ5hHacaPIh/A/Pjc98IqnR3U5zuvMk/359XQ==
X-Received: by 2002:a81:5dc1:: with SMTP id
	r184-v6mr9148884ywb.159.1526880386360; 
	Sun, 20 May 2018 22:26:26 -0700 (PDT)
Received: from [192.168.0.11] (user-0c90u52.cable.mindspring.com.
	[24.144.120.162]) by smtp.gmail.com with ESMTPSA id
	185-v6sm2345078ywh.28.2018.05.20.22.26.25 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 20 May 2018 22:26:25 -0700 (PDT)
From: Felix Miata <mrmazda@stanis.net>
Subject: online doc currency?
To: grub-devel@gnu.org
Message-ID: <fb4798cf-aa4d-9538-b84b-da1cf4e76791@stanis.net>
Date: Mon, 21 May 2018 01:26:25 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	SeaMonkey/2.49.3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::231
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
X-List-Received-Date: Mon, 21 May 2018 05:26:31 -0000

https://www.gnu.org/software/grub/manual/grub/html_node/Command_002dline-and-menu-entry-commands.html
shows only a small fraction of what I see at a grub> prompt, where there are 19
items starting with the string "net_" alone. Is there a more up-to-date list
online somewhere else?

The reason I ask, is because at a grub> prompt, only a small fraction of
commands listed by the help command can be seen, starting with net_add_route and
ending with zfskey. Is there a way at a grub> prompt to get at the rest of the
help listing?

