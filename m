Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vkzyb-0008Vf-CI
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 12:29:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52676)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VkzyT-0008Ud-NJ
	for grub-devel@gnu.org; Mon, 25 Nov 2013 12:29:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VkzyN-0004ay-5W
	for grub-devel@gnu.org; Mon, 25 Nov 2013 12:29:29 -0500
Received: from mail-lb0-x229.google.com ([2a00:1450:4010:c04::229]:53460)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VkzyM-0004a3-UZ
	for grub-devel@gnu.org; Mon, 25 Nov 2013 12:29:23 -0500
Received: by mail-lb0-f169.google.com with SMTP id y6so3560619lbh.0
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 09:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=31XmZQGkl/3hSoCPJaL7VQ3FqlZsV78DeMO7caM+0vc=;
	b=rAFsljZXyVBaU3baqjTeF6BxUHy7c3N07cuK36zCP/S5Rafn0ZskFiNigfm/TN5jnM
	6JLIkrIWfpB+ZoDO90iLgf4/w8+XaiSA1XTsLLCWvfzH2180JRsxZKd3E+9ESUeCZinq
	H0BYOFGCHfbHQ5tBc4PEdYCcp8rJmvKRlJPAxNFoJ2rvJfJdpYy4Z7vXXVSp2xcurlpE
	h8pUdnHlY7/wUnDRSxC3hxpqQ2wIr7YYWsQ7jFcCdQXYmndfydtSg+YeH9U69SE4kGFf
	6IfbnG30XRA0V44Z0u6F6kD7XJBXhfB4I7MNzTcpUzd4cvJzPL1oTd23qiCX1hT80UYy
	Mcyw==
X-Received: by 10.112.190.106 with SMTP id gp10mr2027315lbc.37.1385400561205; 
	Mon, 25 Nov 2013 09:29:21 -0800 (PST)
Received: from opensuse.site (ppp91-76-170-113.pppoe.mtu-net.ru.
	[91.76.170.113])
	by mx.google.com with ESMTPSA id r7sm38737114lbo.5.2013.11.25.09.29.20
	for <multiple recipients>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Mon, 25 Nov 2013 09:29:20 -0800 (PST)
Date: Mon, 25 Nov 2013 21:29:17 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot root-on-zfs errors
Message-ID: <20131125212917.278aba02@opensuse.site>
In-Reply-To: <CAPSTskuwTB0+V31Oopbhu0wbsTOyBMZF__G1dLjV82XzYEiJWw@mail.gmail.com>
References: <CAPSTsksxNk2Rz5EKHuDH3vZK1GT=WibQPjrc8GV-Anc2pu_h4g@mail.gmail.com>
	<20131124190855.1ffc1147@opensuse.site>
	<CAPSTskuwTB0+V31Oopbhu0wbsTOyBMZF__G1dLjV82XzYEiJWw@mail.gmail.com>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::229
Cc: zaphod@berentweb.com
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
X-List-Received-Date: Mon, 25 Nov 2013 17:29:36 -0000

В Mon, 25 Nov 2013 13:08:45 +0200
Beeblebrox <zaphod@berentweb.com> пишет:

> * grub-mkconfig does not detect an ubuntu linux (btrfs) install on separate HDD.

Detection of other systems is implemented outside of grub2; it is done
by os-prober. grub-mkconfig will launch os-prober if it is found and
interpret its output, that's all. It is done as part of /etc/grub.d framework, so any custom code is possible instead of os-prober.

