Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aGmFV-0000em-F3
	for mharc-grub-devel@gnu.org; Wed, 06 Jan 2016 06:27:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46281)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aGmFS-0000dK-BA
	for grub-devel@gnu.org; Wed, 06 Jan 2016 06:27:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aGmFP-0000dm-5g
	for grub-devel@gnu.org; Wed, 06 Jan 2016 06:27:26 -0500
Received: from mail-lf0-x22c.google.com ([2a00:1450:4010:c07::22c]:36221)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aGmFO-0000di-UD
	for grub-devel@gnu.org; Wed, 06 Jan 2016 06:27:23 -0500
Received: by mail-lf0-x22c.google.com with SMTP id z124so306026097lfa.3
	for <grub-devel@gnu.org>; Wed, 06 Jan 2016 03:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-type:content-transfer-encoding;
	bh=jx3VwZrdMcTUHeDZ6sjL/XkKSPR+or37hQlTjXQ3ilE=;
	b=oQfNJj0Jv+qbkDFK5F3bqkWOZ+FPxbi/rzbDfGJskjz3ljddTACLzgGMgJXZpQG0+U
	ZAc3LcLIWlzG5zb4qLeHU87iuJt0xucYPhTQELVXJpzg/NR+ugnh2D1psucxEFUl0Crs
	0jg0eBZrGnurB4Argpwq0vhSCTCzgEpz+JNone0UncpfGPQMu+Onf1EFQUY2LhlTDDtb
	jtVaIdDrEzSk1vUeUBnwbT5w+MwjFQHDZgJRIh2lwrTcJ6DRWLZDH6p/6sXtM5s7XRGd
	0yIg9c0P5La2QBeEBtn0UmaM1xmLzRxYftCENqdyyAc/rSRPka1hlD9CrycvWr70jH6l
	JfeQ==
X-Received: by 10.25.85.20 with SMTP id j20mr27163867lfb.131.1452079642091;
	Wed, 06 Jan 2016 03:27:22 -0800 (PST)
Received: from [192.168.1.41] (ppp91-76-25-247.pppoe.mtu-net.ru.
	[91.76.25.247]) by smtp.gmail.com with ESMTPSA id
	l128sm16892053lfd.10.2016.01.06.03.27.20 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Wed, 06 Jan 2016 03:27:21 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: enable_progress_indicator
Message-ID: <568CFA18.1030109@gmail.com>
Date: Wed, 6 Jan 2016 14:27:20 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.4.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::22c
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
X-List-Received-Date: Wed, 06 Jan 2016 11:27:27 -0000

Do we really need yet another magic variable? Tests already set
"grubshell", and in normal case why would one load progress but then
disable it?

Why progress gets loaded in the first place? Can we somehow omit it?

