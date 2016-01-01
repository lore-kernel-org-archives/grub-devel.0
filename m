Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aEueP-0001cR-3W
	for mharc-grub-devel@gnu.org; Fri, 01 Jan 2016 03:01:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49491)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aEueN-0001cI-53
	for grub-devel@gnu.org; Fri, 01 Jan 2016 03:01:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aEueJ-0006OF-4k
	for grub-devel@gnu.org; Fri, 01 Jan 2016 03:01:27 -0500
Received: from mail-lb0-x234.google.com ([2a00:1450:4010:c04::234]:35589)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aEueI-0006No-TH
	for grub-devel@gnu.org; Fri, 01 Jan 2016 03:01:23 -0500
Received: by mail-lb0-x234.google.com with SMTP id bc4so133361449lbc.2
	for <grub-devel@gnu.org>; Fri, 01 Jan 2016 00:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-type:content-transfer-encoding;
	bh=pnVRKx/UJfRi46X8eH37A+jm366Ar3LyJd5o1YPndY8=;
	b=RQbZT7u8BtpaC9iB4WBFFlkjO8wXbVOiX24q1H84eIBy7X/+baiNllpZo5LIB0iTpq
	SH5PgLWIZNNLgstZu6Y3sEP5M5w5564GBHJRD6CUO5W9MoQKWKNkxbpiekdCEG7cPCXh
	umsjUziqHAWgq1q2iLhURcNYvdg57bOVBBL/55Glq3xG5jwyBrplXRq+XOp0c7D8iiwE
	REG+SLwuxWgmebeRpvx+37ZJSwzAZKhKCzP2pYcPh4npzwsGtyGs2jE8qHGKJNf2Llpa
	qmAXrihBF46aQUW/lwK4Xv7+HYhmc6rRXvnKCwubJsKXvWeQHXphkAIt3aZ5HlFsTx9o
	gKLQ==
X-Received: by 10.112.157.69 with SMTP id wk5mr26305348lbb.74.1451635281586;
	Fri, 01 Jan 2016 00:01:21 -0800 (PST)
Received: from [192.168.1.41] (ppp91-76-25-247.pppoe.mtu-net.ru.
	[91.76.25.247]) by smtp.gmail.com with ESMTPSA id
	j204sm12911251lfd.16.2016.01.01.00.01.20 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 01 Jan 2016 00:01:20 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: util/bin2h.c?
Message-ID: <5686324F.9060502@gmail.com>
Date: Fri, 1 Jan 2016 11:01:19 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.4.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::234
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
X-List-Received-Date: Fri, 01 Jan 2016 08:01:27 -0000

Do still need it? It is not used since 2 years.

