Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1abBLW-0003bz-Hr
	for mharc-grub-devel@gnu.org; Wed, 02 Mar 2016 13:18:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55404)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1abBLT-0003XU-Fv
	for grub-devel@gnu.org; Wed, 02 Mar 2016 13:18:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1abBLQ-0007Pz-8v
	for grub-devel@gnu.org; Wed, 02 Mar 2016 13:17:59 -0500
Received: from mail-lf0-x231.google.com ([2a00:1450:4010:c07::231]:33858)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1abBLQ-0007Pj-12
	for grub-devel@gnu.org; Wed, 02 Mar 2016 13:17:56 -0500
Received: by mail-lf0-x231.google.com with SMTP id l13so28585549lfb.1
	for <grub-devel@gnu.org>; Wed, 02 Mar 2016 10:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-transfer-encoding;
	bh=X0ygSDIygEKtxyR6nn13TPutfHRRrzYKdZ6hVojbSOI=;
	b=h4aCWciiX6fzecf9rwVMLHtRc2Uw6amWGm7RXka/MAUg6+WbhIoLLxgnO8Ptu5PjXd
	QcLKjmTnmrDhuETL6wMOhmDHBLQ5193UyF0Gz9YhAXDx1OJnEUH1XFvvphAdyW049IiT
	N/dMTTaaysUn/IZ5S9IttnfT4OyFxU371vSfuic6tQ7bn2GxXok0jvPti3pD9jgn7vb+
	wRY+qbjGNWEbDcrg6xX+tofmJF5c0nD7oRc0lpTQ2adlPcJnQu608sw8GhIXzdwaYEEH
	yOJn9BwnkbIW6u/g4sWVAwwYlqqVlbGZrJ2RpSIGmsa3TP9q8mNDjWlpRynNRAMSAg3P
	0U6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-transfer-encoding;
	bh=X0ygSDIygEKtxyR6nn13TPutfHRRrzYKdZ6hVojbSOI=;
	b=IcHm9xchtunk7jlukIDCPLNqhyYno3Ta1hyp+sXX5xr+V1ui4cYDAMK3GvgFkVLiJd
	eJ5nnJaQY55lLrCQIb9jGHmohzevAsxrnyAZn7OW8EulSMHNrqaYNp/TkKPsiwN4yI5f
	ziJhLW7jDSBQS599JvFvHRHlyQH2SK02MxhoR0IgPNQmVEQnl5R/BXx9e5dZlHhGiDAl
	ysg2OjzqscBIuZKxH6jiuxNVbLgneMYN2kt6a3msnmQVGcuDGYTLvOUdV6z8VtEbwvjB
	ToS4qeWIPqPkGPONywAZYIzmmrrbRe3FzeY6d8dXYoe+2DkvnZKg0tt8n3Bw1hDB3arF
	D1Kw==
X-Gm-Message-State: AD7BkJIjkAdYhgGrSlkfljANj48OfC5ISEfHsXnqDnxCLSOtUHGFRZYVfNgPC/fihG/bfQ==
X-Received: by 10.25.213.134 with SMTP id m128mr10780270lfg.87.1456942674910; 
	Wed, 02 Mar 2016 10:17:54 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id s5sm5662523lbr.12.2016.03.02.10.17.53
	for <grub-devel@gnu.org> (version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 02 Mar 2016 10:17:53 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: Load arm-efi from within U-Boot
Message-ID: <56D72E50.8050408@gmail.com>
Date: Wed, 2 Mar 2016 21:17:52 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Mar 2016 18:18:00 -0000

Interesting idea. It seems to be actually used by openSUSE ARM maintainers.

http://comments.gmane.org/gmane.comp.boot-loaders.u-boot/253414


