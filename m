Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ag8sx-0002LL-6o
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2016 06:41:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60388)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag8so-00025T-4D
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:40:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag8si-0007ra-2c
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:40:53 -0400
Received: from mail-ig0-x22b.google.com ([2607:f8b0:4001:c05::22b]:37151)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ag8sh-0007rI-TU
	for grub-devel@gnu.org; Wed, 16 Mar 2016 06:40:47 -0400
Received: by mail-ig0-x22b.google.com with SMTP id mh10so40413519igb.0
	for <grub-devel@gnu.org>; Wed, 16 Mar 2016 03:40:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=gvspf4sIFgM65EPwUf+/yJGgiqGrmgWX7VLpuHO81rA=;
	b=wR6lP0ZExxKncN8gTQNZQhlC1He8l3rUqznT9d3cUMfGj3ROg6ANNYEVPShr/qd5nD
	od0fJejEVAE2tsiLEDqoZDPEmFpCH2SkUBzBi5AKHi/tULI/I96b3YSPAYdl3vbEABM3
	knn1xvI7BmWGYHLeu/Bs3muuH3mMyGXju1kt3JqTbmwXe2Fz2gCcig+0EsVuLR6VKY+4
	34wSrDtzSOVu+++xLsdYzbQr+8c6kN1G5MBNA5gHb3sEe/JcWCQr7FB2zkZ9b7DnoGOv
	Q6IzFymOYu+Y2Bs+IyuPGbYE5qpVDUGjHw6JEBQkKo3dHgfErW6POhh7h6sdWd695MqE
	dxyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=gvspf4sIFgM65EPwUf+/yJGgiqGrmgWX7VLpuHO81rA=;
	b=j1oGgflwzurYcyC29sHbu3qADF/vry4ETNjq2eMN+/b3P6b9+lR3/IUgOv/gb8me/M
	UrAHAI8+OcVGI9Q8XHZTU2RFH20nEW2vxmIu2R72u15c0RP89XA7GLeus8Er/CmK+su1
	CogNXEiFn2BQxj6rGHn2jChllnVj8D5KJRnMCS4Yj8lfh9hWgVSmRVyBDBvDNfc87NbZ
	00dS3QPkLqyUm2dL+AQKO+qKPc+esHx6okFxb+Zwf/WQ7Crn9OQPK/kW4Fgt9GQT+S6s
	IdjYgclJeG6y1mLskWgEHcA/hgLkmMzKOscyqMOwLh4+F1vmeWsCQYF3tKZixs0e5NER
	nftQ==
X-Gm-Message-State: AD7BkJIcsPoFRl3uzojmVPm4vNkdfy4/g9jDkV9tVNjmFtoBXXWqEmW1HXMDeQUMM/l5N3FMe1sfLLo2EPbCxQ==
MIME-Version: 1.0
X-Received: by 10.50.4.73 with SMTP id i9mr4655267igi.24.1458124845773; Wed,
	16 Mar 2016 03:40:45 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Wed, 16 Mar 2016 03:40:45 -0700 (PDT)
Date: Wed, 16 Mar 2016 13:40:45 +0300
Message-ID: <CAA91j0XKJLbGvJ1TDSXwjGo4bRkmk9hc88M5XsqEcB+5bJ0C7Q@mail.gmail.com>
Subject: binutils 2.26: PIC vs. PIE
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c05::22b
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
X-List-Received-Date: Wed, 16 Mar 2016 10:41:00 -0000

At least x86 32 bit kernel built with binutils 2.26 does not boot.

https://bugzilla.kernel.org/show_bug.cgi?id=114671

I have a feeling that we may be affected as well (we do build with PIC
and we do use self relocating image and we do not use PIE).

