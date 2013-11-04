Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VdKrH-0007kM-Pv
	for mharc-grub-devel@gnu.org; Mon, 04 Nov 2013 09:10:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43541)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VdKr8-0007hW-9n
	for grub-devel@gnu.org; Mon, 04 Nov 2013 09:10:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VdKqz-0005jO-Si
	for grub-devel@gnu.org; Mon, 04 Nov 2013 09:10:14 -0500
Received: from mail-la0-x234.google.com ([2a00:1450:4010:c03::234]:41137)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VdKqz-0005h7-KY
	for grub-devel@gnu.org; Mon, 04 Nov 2013 09:10:05 -0500
Received: by mail-la0-f52.google.com with SMTP id ev20so3701809lab.11
	for <grub-devel@gnu.org>; Mon, 04 Nov 2013 06:10:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:in-reply-to:references:mime-version
	:content-type:content-transfer-encoding;
	bh=L+EttdXbToup8RNDEBhLTjbvsI5lFmSEM9wK5PlHqhw=;
	b=i9FVPDoJXdrpVussjGJgwvS0Tf2pUK4yUyNmk6hjUvpxhVMK9uJKTzWUalFuE6d/+z
	AXIeo9a9Z/vFrsRPPbe0HYqfwrLUKVBaZFTh2NtyJyv4KgbNxOR6pR20wBztubUO605p
	gmKYoOTmYtQa4d6AcLZPsX6a4SNcD/Cger3242zWWy75kVvAmuYSB13Qe8U3M9wH0ra+
	aBVGmKuchQcJsvtbBfp0Ij8Q5JczNpyfz8CiZdsLMBs4ac2xo9oEkBKd7LIa8IGQerTO
	vzKLwU+tKC5yHwp7Q85QStpxLWnOi91JuokmBmfTyjlmTvGg7On8CHM4XeRbgQ6p0L4J
	G6IA==
X-Received: by 10.152.19.66 with SMTP id c2mr1984931lae.27.1383574204546;
	Mon, 04 Nov 2013 06:10:04 -0800 (PST)
Received: from opensuse.site (ppp91-76-174-89.pppoe.mtu-net.ru. [91.76.174.89])
	by mx.google.com with ESMTPSA id f4sm22952146lah.0.2013.11.04.06.10.03
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Mon, 04 Nov 2013 06:10:04 -0800 (PST)
Date: Mon, 4 Nov 2013 18:10:01 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: How important is the MBR partition offset of grub-mkrescue ?
Message-ID: <20131104181001.5f7ed8d0@opensuse.site>
In-Reply-To: <5455651330173591329@scdbackup.webframe.org>
References: <20131104160843.5c0cabd2@opensuse.site>
	<5455651330173591329@scdbackup.webframe.org>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::234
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
X-List-Received-Date: Mon, 04 Nov 2013 14:10:22 -0000

В Mon, 04 Nov 2013 15:03:45 +0100
"Thomas Schmitt" <scdbackup@gmx.net> пишет:

> Is there an upstream with whom one could discuss this issue

Yes. It was on Cc on my message; you removed it.

