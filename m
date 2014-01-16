Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W3rZv-0000PV-Hz
	for mharc-grub-devel@gnu.org; Thu, 16 Jan 2014 13:22:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44889)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W3rZk-0000NJ-Lv
	for grub-devel@gnu.org; Thu, 16 Jan 2014 13:22:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W3rZc-0006ge-8C
	for grub-devel@gnu.org; Thu, 16 Jan 2014 13:21:56 -0500
Received: from mail-lb0-x22c.google.com ([2a00:1450:4010:c04::22c]:55867)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1W3rZb-0006gW-W5
	for grub-devel@gnu.org; Thu, 16 Jan 2014 13:21:48 -0500
Received: by mail-lb0-f172.google.com with SMTP id c11so2205236lbj.17
	for <grub-devel@gnu.org>; Thu, 16 Jan 2014 10:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=ZM2MYxFF/Iskyr/ZGxsezLJrDOhkHYN7Iu+CW21BA6w=;
	b=bfkqlDwgvBNWrACF5z9ee7qAFy8g0b/RXLq8K+YI1XHqmAKWhUm49Hb3IsjqoHLG8n
	b1PKpoFlk4l00ZhtWo4AbOFDMKcnjyihA5u1q2h12T4zOgQy7yNW+ixKpJ4Awh+JrWSN
	KUdjDpPgrFKl/Xg9D13HuOJOwFRzaALKMkg5ch4SAmDiiYpN0yD4V2u4zGTTd+x0zcef
	vsP5GqzySj8G5kAuKSbbXekeY++uPmqWffCSrNuqJ1JgFtIl2YxqD+SK3GtKaMDfOyZx
	mfqYtvpZCrQrx63p4k9Fe9/aJBi1qbw/6t9xXUm0htZ+uVcZhL5NJGcovgsLln8DKiii
	B0lA==
X-Received: by 10.112.131.103 with SMTP id ol7mr973190lbb.72.1389896506525;
	Thu, 16 Jan 2014 10:21:46 -0800 (PST)
Received: from opensuse.site (ppp91-76-163-241.pppoe.mtu-net.ru.
	[91.76.163.241])
	by mx.google.com with ESMTPSA id n13sm4986527lbl.17.2014.01.16.10.21.45
	for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Thu, 16 Jan 2014 10:21:45 -0800 (PST)
Date: Thu, 16 Jan 2014 22:21:44 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-shell: Pass -no-pad to xorriso when building floppy images
Message-ID: <20140116222144.44f5ff9f@opensuse.site>
In-Reply-To: <20038645735308116880@scdbackup.webframe.org>
References: <280626457381791014728@scdbackup.webframe.org>
	<20038645735308116880@scdbackup.webframe.org>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22c
Cc: scdbackup@gmx.net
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
X-List-Received-Date: Thu, 16 Jan 2014 18:22:05 -0000

В Thu, 16 Jan 2014 17:28:32 +0100
"Thomas Schmitt" <scdbackup@gmx.net> пишет:

> Hi,
> 
> >   xorriso -list_delimiter +xorriso-native+
> 
> It comes to me that it would be easier to document that the
> first "--" brings you out of grub-mkrescue option interpretation
> and that the second "--" brings you into xorriso native command
> mode.

There is no second "--". grub-mkrescue --help tries to say, that
everything after "--" is simply passed on to xorriso. What is
confusing, is "or any of the mkisofs options" in previous sentence
which implies that "--" is not needed.

