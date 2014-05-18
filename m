Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wm0zq-0005lI-CN
	for mharc-grub-devel@gnu.org; Sun, 18 May 2014 09:19:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58365)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1Wm0zh-0005kX-NY
	for grub-devel@gnu.org; Sun, 18 May 2014 09:19:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1Wm0zW-0000as-Bp
	for grub-devel@gnu.org; Sun, 18 May 2014 09:19:13 -0400
Received: from mail-oa0-f47.google.com ([209.85.219.47]:46111)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1Wm0zW-0000ac-8E
	for grub-devel@gnu.org; Sun, 18 May 2014 09:19:02 -0400
Received: by mail-oa0-f47.google.com with SMTP id i7so5012057oag.20
	for <grub-devel@gnu.org>; Sun, 18 May 2014 06:19:00 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-transfer-encoding;
	bh=LVFwljjT55ASxjwtxeR66c1+76n7k/nEl9apxvnpSzs=;
	b=LzSyJNlhVfXguiLXaJj8I3Cx3sGULTQjnel/AseB9i74gkk/oLxncrcvCzBDWVjdp+
	eBY/EzEZGyrtiyUAadGbUPAVeaYOu1a9t8VQIGDgwAoeShwD5DL0rN0sJbLhmfbPOWbd
	eMrKYHHR1bZhLXI/7KuH/jASoz8qennZNVdroIrClAhr2Uz312wUmm6JJLWARSB8NeBU
	Mn9urjKA77cOC/bwr4DuknWxrt7ksaAgW5IviwUC8v2+fkRm12dbCzbYUFZS860Mv+DJ
	4e+lbESidnsx03RtGFcOvnVGiTn89Y791K2Yz3+rbxLj0b8C5+Dxmoz7dIy8CPJKH8pt
	gAkA==
X-Gm-Message-State: ALoCoQkAyGXOQDttH3Fn/YSPll9f+k3Yk3qKzXVkUvFVrEKzm6K6brj5H8Fh+U1J7N2rusS7Myf6
X-Received: by 10.182.120.5 with SMTP id ky5mr29010011obb.11.1400419140504;
	Sun, 18 May 2014 06:19:00 -0700 (PDT)
Received: from crass-Ideapad-Z570 (cpe-70-117-77-21.austin.res.rr.com.
	[70.117.77.21]) by mx.google.com with ESMTPSA id
	wy4sm26232441obc.21.2014.05.18.06.18.59 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Sun, 18 May 2014 06:19:00 -0700 (PDT)
Date: Sun, 18 May 2014 08:18:56 -0500
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Improper handling of --disk-module argument in grub-install
Message-ID: <20140518081856.412611ed@crass-Ideapad-Z570>
X-Mailer: Claws Mail 3.9.3 (GTK+ 2.24.20; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.219.47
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
X-List-Received-Date: Sun, 18 May 2014 13:19:21 -0000

Currently when using --disk-module=xxx, grub-install will fail with a
message about disk-module not being a valid option.

To fix this, OPTION_MODULE should be removed from the option enum and
the remaining references to OPTION_MODULE (only one) should be renamed
to OPTION_DISK_MODULE.

Glenn

