Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YiJOw-0001Zk-95
	for mharc-grub-devel@gnu.org; Wed, 15 Apr 2015 05:14:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40842)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YiJOq-0001Rj-QY
	for grub-devel@gnu.org; Wed, 15 Apr 2015 05:14:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YiJOn-0003lD-3g
	for grub-devel@gnu.org; Wed, 15 Apr 2015 05:14:24 -0400
Received: from mail-vn0-x22a.google.com ([2607:f8b0:400c:c0f::22a]:44510)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1YiJOm-0003kq-UN
	for grub-devel@gnu.org; Wed, 15 Apr 2015 05:14:21 -0400
Received: by vnbg7 with SMTP id g7so12617529vnb.11
	for <grub-devel@gnu.org>; Wed, 15 Apr 2015 02:14:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:from:to:subject:date:message-id;
	bh=vXk9SANcVd15xqaj5ir1HU7czq6SS5Ge2ECySQyt2Q4=;
	b=jFx/ZISDBrQQporpddau8BYykEHrWfRk9W73sdWGKV6rkcKzZ2aoJ15xE/5q1/UBvo
	jZH2e2CBTRIIrSWPzsNURoNpl/JhY5NAcqGUHB2Qadaam8JpAo4KOVQl1GJSYz64fFaP
	iGS/mUgLjhcIQVu8WQoKEiMDB5QMU8hmaCBGamYgCMuHrJ1f+XagQDcPzWqmABUE8+TB
	LG79Xt/uDEx/XPWMNBoB6yphaSd1+t1hYRjKtFgrmw8acs44ZWNjlfdishTvn8+pIawv
	4qHpjwbGjrdYfXq5QgVhtCu3zRkBDNNnrzT02tnR3UAe3Nebcngh2tg//b8G2lWDGu0L
	Ntog==
X-Received: by 10.202.182.136 with SMTP id g130mr14568513oif.94.1429089260044; 
	Wed, 15 Apr 2015 02:14:20 -0700 (PDT)
Received: from localhost.localdomain ([130.57.30.250])
	by mx.google.com with ESMTPSA id os15sm2022411oeb.8.2015.04.15.02.14.18
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 15 Apr 2015 02:14:19 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
From: Michael Chang <mchang@suse.com>
To: grub-devel@gnu.org
Subject: [RFC] Support DHCPv6 and UEFI IPv6 PXE
Date: Wed, 15 Apr 2015 17:05:06 +0800
Message-Id: <1429088709-924-1-git-send-email-mchang@suse.com>
X-Mailer: git-send-email 1.7.3.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c0f::22a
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
X-List-Received-Date: Wed, 15 Apr 2015 09:14:29 -0000

Hi,

This patch set tries to make support of configuring IPv6 network interface
through the DHCPv6 protocol. A new command, net_bootp6, is therefore introduced
to serve the purpose. You can think it as DHCPv6/IPv6 version of the existing
net_bootp command.

In addition to that, the UEFI IPv6 PXE support can be easily done by sharing
the same routine with net_bootp6 to parse DHCPv6 Reply packet cached in the
firmware.

I'd like to know any comment on this ?

Thanks,
Michael


