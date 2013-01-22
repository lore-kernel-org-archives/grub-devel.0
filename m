Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Txdb5-0005JL-AO
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2013 08:09:03 -0500
Received: from eggs.gnu.org ([208.118.235.92]:57163)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Txdb2-0005Hy-6W
	for grub-devel@gnu.org; Tue, 22 Jan 2013 08:09:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Txdax-0000j0-In
	for grub-devel@gnu.org; Tue, 22 Jan 2013 08:09:00 -0500
Received: from mail-la0-f50.google.com ([209.85.215.50]:58538)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Txdax-0000iu-B5
	for grub-devel@gnu.org; Tue, 22 Jan 2013 08:08:55 -0500
Received: by mail-la0-f50.google.com with SMTP id ec20so3147260lab.23
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 05:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=UnADr0g4it9e20fIoNiNpL2nXZmS6KzG6zuXkSbYpyk=;
	b=sgE3Mb6BB7Ki0/i4TTwAWTJ9YL3Kh/apkA1t8eRNNU4blzGtPTV5WXkCoQozO9rPbH
	KUAtvaaPYRaaWeIuLuOGJeJ+YvU9NyWmzsphdmx+Aw0L/3om991vmx3MVJYibpr8Rqu8
	diX5H3dgLq+4qEk4MAHHTErsJlUbjiPIyPP6ZQf50L8+t/hVFcKg5+q96RrFm3vZypxy
	m0qav9s6r5vXC5+QhwaXzjIFPolWNGPtX9neYFMYkf4LSQOr8xuB0QZGzxCNhjMG19zi
	mWAjoANOz86uVmkkn7EQ/FVUDnEOM6RF4g+9XExQWd/uhrt6u9CgqFBcOzXypTZg6YMx
	NKhA==
X-Received: by 10.152.114.42 with SMTP id jd10mr21199469lab.31.1358860134309; 
	Tue, 22 Jan 2013 05:08:54 -0800 (PST)
Received: from opensuse.site (ppp91-78-198-46.pppoe.mtu-net.ru. [91.78.198.46])
	by mx.google.com with ESMTPS id fh4sm6961714lbb.7.2013.01.22.05.08.52
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Tue, 22 Jan 2013 05:08:53 -0800 (PST)
Date: Tue, 22 Jan 2013 17:08:51 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Command documentation policy
Message-ID: <20130122170851.1bb50f87@opensuse.site>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.10; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.215.50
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
X-List-Received-Date: Tue, 22 Jan 2013 13:09:01 -0000

Quit a number of commands are not documented. Is it intentional
(because they are not considered "user level API")? Should
documentation for them go into grub or grub-dev?

