Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cbNdI-0002Yf-RT
	for mharc-grub-devel@gnu.org; Wed, 08 Feb 2017 03:29:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48610)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lersek@redhat.com>) id 1cbNdH-0002Xm-1D
	for grub-devel@gnu.org; Wed, 08 Feb 2017 03:29:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lersek@redhat.com>) id 1cbNdD-0001P4-TB
	for grub-devel@gnu.org; Wed, 08 Feb 2017 03:29:43 -0500
Received: from mx1.redhat.com ([209.132.183.28]:41620)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lersek@redhat.com>) id 1cbNdD-0001Ow-Nk
	for grub-devel@gnu.org; Wed, 08 Feb 2017 03:29:39 -0500
Received: from int-mx10.intmail.prod.int.phx2.redhat.com
	(int-mx10.intmail.prod.int.phx2.redhat.com [10.5.11.23])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.redhat.com (Postfix) with ESMTPS id DFBEC3B708
	for <grub-devel@gnu.org>; Wed,  8 Feb 2017 08:29:38 +0000 (UTC)
Received: from lacos-laptop-7.usersys.redhat.com (ovpn-116-31.phx2.redhat.com
	[10.3.116.31])
	by int-mx10.intmail.prod.int.phx2.redhat.com (8.14.4/8.14.4) with ESMTP
	id v188Tb9S020148
	for <grub-devel@gnu.org>; Wed, 8 Feb 2017 03:29:38 -0500
To: grub-devel <grub-devel@gnu.org>
From: Laszlo Ersek <lersek@redhat.com>
Subject: explicit refresh?
Message-ID: <019f0697-f47d-4d7c-70cb-f050c9edf7c4@redhat.com>
Date: Wed, 8 Feb 2017 09:29:36 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.68 on 10.5.11.23
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.5.16
	(mx1.redhat.com [10.5.110.30]);
	Wed, 08 Feb 2017 08:29:39 +0000 (UTC)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.132.183.28
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 08 Feb 2017 08:29:44 -0000

Hi,

this is a dumb question and it's not appropriate for a development
mailing list, but I couldn't find "grub-user" or "grub-users", so I'll
ask here anyway...

My laptop is connected to my workstation via USB-serial (USB for the
laptop, serial for the workstation). Sometimes, by the time the laptop
comes up and starts "screen", for viewing the serial output from the
workstation, the workstation is already displaying the grub menu.
Occasionally in this case, I can't see anything at all, there's no grub
countdown, the cursor up/down keys do nothing (they certainly don't
refresh the screen), but if I blindly press Enter, then the selected
kernel entry is booted okay (and that kernel does produce serial output,
and takes the LUKS password from serial fine as well).

So, Q1: what could cause the loss of serial output from grub when I
connect to it "too late"?

Q2: when that happens, can I press something like C-r to force a full
serial / screen refresh?

I know that USB-serial adaptors are generally wacky, but this is a
Prolific PL2303 adaptor which is (to my knowlede) usually considered
reliable. Plus, my laptop has no physical RS/232 port (shame on you, all
laptop vendors of today!), so this is the best I can do.

Thanks,
Laszlo

