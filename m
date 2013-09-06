Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VI5w5-0000M0-3i
	for mharc-grub-devel@gnu.org; Fri, 06 Sep 2013 19:59:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54683)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VI5w2-0000Ld-Gw
	for grub-devel@gnu.org; Fri, 06 Sep 2013 19:59:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VI5w1-0002gN-Pj
	for grub-devel@gnu.org; Fri, 06 Sep 2013 19:59:30 -0400
Received: from mail-vb0-x24a.google.com ([2607:f8b0:400c:c02::24a]:33339)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VI5w1-0002gF-KR
	for grub-devel@gnu.org; Fri, 06 Sep 2013 19:59:29 -0400
Received: by mail-vb0-f74.google.com with SMTP id w16so454391vbf.3
	for <grub-devel@gnu.org>; Fri, 06 Sep 2013 16:59:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=from:to:cc:subject:date:message-id;
	bh=dwwHd/ge2Tc4JvhnCS9NMNlcsU+OOtjDJnmdQi5vc+I=;
	b=AgokH5TJbojxWtqomEgMjLvVVTlgd5t+vXdjoNAFJW5wq57lnYbhlb83zlzNLLX0Uv
	ZvNuCHGcXJHGLORg9MSn/PLG7605ch6pJCnkSVI+RoQvG4t+/4vBLXhp6BT43PKKde5Y
	AnFykWPG+JMG1G3lNqy4IxKUpwH4xWJjdKfHMbjt09AKXBnjgKBJ5Fk3H3H0vN63NQ4u
	SH4TB8k7jcLejSBNO1bniQ/c9naGfUAtMy7LMQi+T6WpuVkZNXmSCztIEbXFTQkNCe/U
	0EKAhpziCcNINP01YsQ46l/6dxfFtwlnlcMM+IzE7HitbcEEG9vHG2cJJTkE52Mrai7L
	+0IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=dwwHd/ge2Tc4JvhnCS9NMNlcsU+OOtjDJnmdQi5vc+I=;
	b=UOrkbZZAB7WbJ2g3+Fcn18b+ToTaJ34YsY0qVKDKRANnyx5y1FfCCymg9TRPqB1IUb
	hTSEQICB55l5sSo0MDR+P3lcqmwPf9c8Rh87YKFqzHzrgFwlJazjSi8xysfDTHfxSXax
	+E4F4s11h1kvIqp/B9SwB9acryOmzSRGPbBLTairml5JRuYY0Wit7dTDFChaiJMGMUIk
	svlDfVMIgrPDJVr6YxNRoJqSZy5Nbp7idNLEtMYPHFVwKOtU06fBFynlHPASzJvZo0Ic
	V0wnpHVhWf0a9fZK4+F59UHYlSqED52jsIAt23OmmhsnjLbXdU6SbS+ZnSJcObsMkyPM
	uSvA==
X-Gm-Message-State: ALoCoQkOXxdYVcxV5wYWIpooZnzdP8rEq3+WcwAk0+GSvBYMyk/iedpjgMNJpFy2y8190jH3fz+yqVabMk6WzxkecUJ/98WEWR3CrToOnEbb/eXjuF6uKpjKOUmfEoRjkD7TndTNI11gPPGA+ecpVMh4YkdYZIO7UrhAagdwSK64B6H58YdDDqFhgQpAiQ7mR98B0jn3bAnl2w9Sh6Wpa65T6Zff6fBT0ekNcwuQjyHj/AQ4i3s8dqI=
X-Received: by 10.236.209.103 with SMTP id r67mr1790215yho.35.1378511968404;
	Fri, 06 Sep 2013 16:59:28 -0700 (PDT)
Received: from corp2gmr1-1.hot.corp.google.com
	(corp2gmr1-1.hot.corp.google.com [172.24.189.92])
	by gmr-mx.google.com with ESMTPS id g50si19962yhd.0.1969.12.31.16.00.00
	(version=TLSv1.1 cipher=AES128-SHA bits=128/128);
	Fri, 06 Sep 2013 16:59:28 -0700 (PDT)
Received: from yinz.mtv.corp.google.com (yinz.mtv.corp.google.com
	[172.17.81.122])
	by corp2gmr1-1.hot.corp.google.com (Postfix) with ESMTP id 3AE8531C254; 
	Fri,  6 Sep 2013 16:59:28 -0700 (PDT)
Received: by yinz.mtv.corp.google.com (Postfix, from userid 184367)
	id D5FEDC0763; Fri,  6 Sep 2013 16:59:27 -0700 (PDT)
From: Jon McCune <jonmccune@google.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 0/3] Add whitelisting support for load_env
Date: Fri,  6 Sep 2013 16:59:15 -0700
Message-Id: <1378511958-19974-1-git-send-email-jonmccune@google.com>
X-Mailer: git-send-email 1.8.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::24a
Cc: Jon McCune <jonmccune@google.com>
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
X-List-Received-Date: Fri, 06 Sep 2013 23:59:31 -0000

This is an iteration of the code that was discussed in the v2 patch.
I have not yet updated the documentation to match these changes, since
I would prefer to conclude discussion of the suitability of these
changes first.

Jon McCune (3):
  style: indent --no-tabs --gnu-style grub-core/commands/loadenv.c
  load_env support for whitelisting which variables are read
  Add (multiple) -k, --pubkey=FILE support to grub-install command

 grub-core/commands/loadenv.c | 140 +++++++++++++++++++++++++++++--------------
 util/grub-install.in         |  19 ++++--
 util/grub-install_header     |   6 ++
 3 files changed, 115 insertions(+), 50 deletions(-)

-- 
1.8.4


