Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ulrvi-0004xu-Mn
	for mharc-grub-devel@gnu.org; Sun, 09 Jun 2013 22:33:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45215)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ulrvb-0004x3-QP
	for grub-devel@gnu.org; Sun, 09 Jun 2013 22:33:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UlrvZ-0000gy-HI
	for grub-devel@gnu.org; Sun, 09 Jun 2013 22:33:51 -0400
Received: from mail-lb0-f173.google.com ([209.85.217.173]:62461)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UlrvZ-0000gk-4S
	for grub-devel@gnu.org; Sun, 09 Jun 2013 22:33:49 -0400
Received: by mail-lb0-f173.google.com with SMTP id v1so988214lbd.18
	for <grub-devel@gnu.org>; Sun, 09 Jun 2013 19:33:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	bh=jKCnfRyP3NxGnqMTmEyrMHCqiBydPkZt6Q/gYKzvRjc=;
	b=UNN6tuvJ4nYSgjoLzGdki1xprb/JIi/xFj7w44j5ltI3Gwm3Vu4OAykYkBBdS9cfS+
	tZWISqMdysWlMHMrYvM0SMFMsDMXk3htz/x9+aOssJJBYzn5MXJ6MlHIQtXk03xf6Lur
	gT5dDQmV2b0cOxSEzvGO4NllbV4IcluEjVJFkA4BwPlI4GYINTuzYD1xyghQyTsYt7hn
	7JZRe3U0ZZHvJdXz3ZnX5/lOaa548IJbbppV/4esXZKvunDpPtWP9jiR8kJUWS0Hv9RK
	zFrwJdSQSD3R2X/CupQlRIs6b4JhfYgf4o2QUbTsZJKFb2gl5ay29z3K+faBVhe0ckrC
	ioWA==
X-Received: by 10.112.167.228 with SMTP id zr4mr5524244lbb.96.1370831627533;
	Sun, 09 Jun 2013 19:33:47 -0700 (PDT)
Received: from opensuse.site (ppp79-139-160-84.pppoe.spdop.ru. [79.139.160.84])
	by mx.google.com with ESMTPSA id f9sm4827341lbf.4.2013.06.09.19.33.46
	for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sun, 09 Jun 2013 19:33:47 -0700 (PDT)
Date: Mon, 10 Jun 2013 06:33:46 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: selected item highlight styled box
Message-ID: <20130610063346.78cf6d2c@opensuse.site>
In-Reply-To: <CADqfLFpN0upVjHr2zHevOi_+AJTVriTChwho1uZOk=qepRVPow@mail.gmail.com>
References: <CADqfLFpN0upVjHr2zHevOi_+AJTVriTChwho1uZOk=qepRVPow@mail.gmail.com>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.173
Cc: pskirann@gmail.com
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
X-List-Received-Date: Mon, 10 Jun 2013 02:33:56 -0000

В Sun, 9 Jun 2013 13:50:21 +0530
kiran ps <pskirann@gmail.com> пишет:

> what is dimension of selected item highlight styled box when it is appears
> in boot menu

You may find it useful:
http://wiki.rosalab.ru/en/index.php/Grub2_theme_/_designer%27s_guide 

