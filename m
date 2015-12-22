Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aBT8x-0002sT-Kf
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2015 15:02:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50112)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBT8v-0002pB-F0
	for grub-devel@gnu.org; Tue, 22 Dec 2015 15:02:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aBT8u-0003xz-H2
	for grub-devel@gnu.org; Tue, 22 Dec 2015 15:02:45 -0500
Received: from mail-lb0-x236.google.com ([2a00:1450:4010:c04::236]:33346)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>)
	id 1aBT8r-0003xE-Ao; Tue, 22 Dec 2015 15:02:41 -0500
Received: by mail-lb0-x236.google.com with SMTP id sv6so29877344lbb.0;
	Tue, 22 Dec 2015 12:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-type:content-transfer-encoding;
	bh=JQgZ5pWmmcNvLDKVGUWuFGW/HNswuzOsLaVyfptfG68=;
	b=UMZfMxNjBxW/UCKt7DVdBQnKHYVeJws08lx+R96ibf02uM4nr8xIw1Jjz+sy9dqj+t
	eEviGKgz67B1W4hBzB3NY+iINFUSNDzHOHTJJ3/n5gBXbTdcuX+hbh09QQ4fcli6VFsR
	4pmto6MwVp0enJ139XmGzBg8kMJa+k6jFJYoBWWPUDZhKjoU7Ea5TPa+QJjcDFSwFvyL
	ekL5iIPhnQ0axjwX/IoM7VPMq63+vU4j+cK861fCe74hOSuErpJ4nlL4Pi4/wZeFcYZd
	7asas9Ec/jP50XVVQUB76zdxWvNYbYk4iHNxahIdTbipiAeyIddhSKzx3k3JvbkFl2Ze
	MhVA==
X-Received: by 10.112.126.234 with SMTP id nb10mr7395234lbb.144.1450814560486; 
	Tue, 22 Dec 2015 12:02:40 -0800 (PST)
Received: from [192.168.1.41] (ppp91-76-25-247.pppoe.mtu-net.ru.
	[91.76.25.247]) by smtp.gmail.com with ESMTPSA id
	nq2sm5996588lbb.33.2015.12.22.12.02.39
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 22 Dec 2015 12:02:39 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>, bug-xorriso@gnu.org
From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: grub-mkrescue does not boot on older Macs as USB stick
X-Enigmail-Draft-Status: N1110
Message-ID: <5679AC5E.2080300@gmail.com>
Date: Tue, 22 Dec 2015 23:02:38 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.4.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::236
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
X-List-Received-Date: Tue, 22 Dec 2015 20:02:46 -0000

I tested stock grub-mkrescue on MacBook 3,1 (late 2007, Core 2 Duo) and
iMac 9.1 (2009, same CPU) as USB stick. Neither boots; moreover,
inserting USB stick when boot manager is shown hangs system (it stops
reacting to mouse/keyboard); if stick is inserted during boot it never
gets as far as even showing boot manager.

Alexander reported something similar for 2007 Macs.

Stick is not detected even when inserted under OS X. MacBook runs 10.7
and reports that USB stick is not readable and suggests to iniitialize
it; iMac runs 10.9 and simply ignores it (may be I do not know where to
look).

I tried two different USB and one of them boots fine here on Dell
Latitude E5450 as EFI so I do not think both of them are defect. Of
course, they are not of finest quality ...

Same image as CD boots (I tried only MacBook but do not have reasons to
think that iMac will not boot). It presents three choices - two EFI and
one Windows. Windows ends up in presenting 1, 2 menu (without any
additional explanation) and not accepting any input. This is known
problem with legacy El Torito boot. First EFI boots; checking $cmdpath
it boots from HFS+ partition. Second EFI does not boot and falls through
to default boot order. When I try to chainload bootx64.efi manually (I
have dual OS X/openSUSE on it) it actually boots fine. I /think/ it
tries to load \EFI\Boot\boot.efi which is 32 bit only. I need to test
with removed boot.efi and with fat image.

I do not know if mkrescue image ever booted as USB on Mac. Alexander
says it does on modern Mac; anyone ever tried it on earlier models?

