Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlD7h-0002Vt-1z
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 02:31:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52722)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlD7Y-0002Vj-Ph
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:31:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlD7R-0007xi-2q
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:31:44 -0500
Received: from mail-qe0-x232.google.com ([2607:f8b0:400d:c02::232]:38952)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VlD7Q-0007xd-US
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:31:37 -0500
Received: by mail-qe0-f50.google.com with SMTP id 1so3118645qec.23
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 23:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to:cc
	:content-type; bh=yEb/EGXdlYcS2ZQzktGZRQlfcU2iBgbXzm8feGtyGQY=;
	b=I5qygy38d6TdETWfd2Ht+uwaACkETw4h4sg1v96BfvMg02NDoRoWuQzzUg1SWnknGp
	0Do8XLsYh1uOFIxbURo/DgqDO9pkRpXPQ5wgYjGUydJt5W7cZ5dx4ET3zG7Rev4o14tv
	D2589Fo486bwdRhBZ8jdk5NPb4hGIuk7YTUws=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:cc:content-type;
	bh=yEb/EGXdlYcS2ZQzktGZRQlfcU2iBgbXzm8feGtyGQY=;
	b=Kftf5yMYPsMxShp6B2MX1oTVNWHMz8QCTylYIcSquP1ENSf2vmeEiCyaQZ0iUZed2X
	rD9EomC3Zw+bOHcFIpIMs/10BRm+wNdJQmmL6a8qiIuRDYQ6rBA19VnvQa5+80hzzaJh
	Fd6cxyZYh12Q60KZMoWOoMC3K/oS2pw8kLv/vObgq820i6jX7MwDOjmO9//sqjFz7OAv
	j2JeZctaW0HldoU63hOCqKaYvcyT5L5mLUO+FjiCJLvy0HJslVxN+VBLAbhx06unbxSP
	2c+j/UYVuu6ECRE6t1mfMaRrWuW+M/raJZ+MSvzFLwlFpe6O1XRuzCMn5oxUeh1kA79H
	zSUw==
X-Gm-Message-State: ALoCoQlObUJdxp3PZhIiOwBGPD7zXo9QYCP/qvXwBSMaceM4VigwcYX0c/B/kPL46RZ9HHqjVNKI
MIME-Version: 1.0
X-Received: by 10.224.5.202 with SMTP id 10mr53274650qaw.8.1385451096472; Mon,
	25 Nov 2013 23:31:36 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Mon, 25 Nov 2013 23:31:36 -0800 (PST)
X-Originating-IP: [83.66.220.80]
Date: Tue, 26 Nov 2013 09:31:36 +0200
X-Google-Sender-Auth: V281InDzPwZLZeklvmsOxodfEwo
Message-ID: <CAPSTskvuyWrT0q0mqmMYsJVDn8NOi+M7g0mxJG+3HBMH1EQAnA@mail.gmail.com>
Subject: Re: [PATCH v2] Explicitly check for linking format to use for
	efiemu64 module
From: Beeblebrox <zaphod@berentweb.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::232
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 26 Nov 2013 07:31:51 -0000

> Did earlier versions grub.texi compiled?
Yes, earlier versions of grub.texi did compile.

> Setup build tree outside of git checkout and just copy
> grub.texi over; it is self contained.
It's OK, I don't need it really. Unless you need me to test and get
back to you with results.

