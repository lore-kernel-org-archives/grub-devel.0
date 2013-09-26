Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VPG3t-0001zB-8v
	for mharc-grub-devel@gnu.org; Thu, 26 Sep 2013 14:13:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46791)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VPG3l-0001yr-S8
	for grub-devel@gnu.org; Thu, 26 Sep 2013 14:13:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VPG3f-00076f-Na
	for grub-devel@gnu.org; Thu, 26 Sep 2013 14:13:05 -0400
Received: from mail-qc0-x22c.google.com ([2607:f8b0:400d:c01::22c]:33232)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VPG3f-00076R-IH
	for grub-devel@gnu.org; Thu, 26 Sep 2013 14:12:59 -0400
Received: by mail-qc0-f172.google.com with SMTP id l13so1027506qcy.3
	for <grub-devel@gnu.org>; Thu, 26 Sep 2013 11:12:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type; bh=DqZOBrSpHlVqgeB4VcAZV2xchWBkU+H/bbEt516/J9w=;
	b=BKI3/UdXEjxGlGvve7CHVsTmsTA08XBHMgbv3uL8s+TM1W8f08YGEQHVogkUP6hWD2
	IGSh/wRcMEVnpSzy1XWlGPIvIzDOkpXrbPZh4SJkKUT7ClEnV+t1uS3QMLfKprV6ywOo
	UsE+ppyaNcy/0zYoKA+4f4kny/agPbEOSIU60=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type;
	bh=DqZOBrSpHlVqgeB4VcAZV2xchWBkU+H/bbEt516/J9w=;
	b=kmvWI8C5DsNIKUrjUf/M2WusjNUw9PUcZ0s0THuhcSngcY5Au1JzElf1rEUrO8+kDN
	0SLrBk5yqDnGp5Xqmw1LpEq8/s+ppA8xm4qJSXe92U6xm3Ivrk/JiVJts0qHK/fMcENP
	9QdhkjjLLh4eJlL/rRBdcwc7Qv/5Jquxxq178JY/wzOKTXUmwVS37hHeJa8sWaOBHqca
	ygqzjGrnGzINJZbIq20KsPub4SqoY+RNrnsIY0xbNypuN/rVwVjgR/rtsKhQCoBADDE7
	mhtp8Db2w4NE7xsRofnKHx8e7K9NUZ7Vwsa/+35LE1WbpUg7QKtTYVquXE03gzdTysAr
	Ja7Q==
X-Gm-Message-State: ALoCoQkTZ7HNAGgrNCQQbAL0OQJ5hkN8sBMMzvoFDswu+lqh49WLT27Zp043d8oKHtZFD6Hjaz9i
MIME-Version: 1.0
X-Received: by 10.49.75.103 with SMTP id b7mr3288926qew.85.1380219178120; Thu,
	26 Sep 2013 11:12:58 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.224.40.198 with HTTP; Thu, 26 Sep 2013 11:12:58 -0700 (PDT)
X-Originating-IP: [94.123.125.53]
Date: Thu, 26 Sep 2013 21:12:58 +0300
X-Google-Sender-Auth: dI8hwEhGikU2Nr8IbnX32PtYuSw
Message-ID: <CAPSTsks13z4HTQ5yH8M+39H-qWc4UrZA+Uc7WJn4R3dF4p4Whw@mail.gmail.com>
Subject: trunk download choices
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22c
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
X-List-Received-Date: Thu, 26 Sep 2013 18:13:12 -0000

How can I checkout/download grub trunk?
Is bzr the only option (http://bzr.savannah.gnu.org/r/grub/trunk/grub/)?
Or is there any other alternative including svn, git, tarball?

An alternative, even if not the latest version of what is in trunk,
would be acceptable.

