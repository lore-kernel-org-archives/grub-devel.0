Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UQLFL-0003vl-W7
	for mharc-grub-devel@gnu.org; Thu, 11 Apr 2013 13:25:16 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35154)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UQLFJ-0003sd-Gf
	for grub-devel@gnu.org; Thu, 11 Apr 2013 13:25:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UQLFH-0004eJ-Nk
	for grub-devel@gnu.org; Thu, 11 Apr 2013 13:25:13 -0400
Received: from mail-la0-x236.google.com ([2a00:1450:4010:c03::236]:55503)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UQLFH-0004dn-Gg
	for grub-devel@gnu.org; Thu, 11 Apr 2013 13:25:11 -0400
Received: by mail-la0-f54.google.com with SMTP id ec20so1689529lab.41
	for <grub-devel@gnu.org>; Thu, 11 Apr 2013 10:25:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:in-reply-to:references
	:x-mailer:mime-version:content-type:content-transfer-encoding;
	bh=Ay0bm3D8xu1qnDUyMhsy/HmMi+9UrWqwtgbjjNCcIqQ=;
	b=YOth+8a0OZ5MOTro/Lc2lJrGaP0ZtHI8ibEaC7f4SGKCdVzOtX0IDhM+7i5fQLW3WL
	aDD9AOCY1IQus7EhWbA3j6HMBsReHgXoK3tdSk3kOTChqds79m6bvlZqXmD4nCRFU7c3
	7m3dElQw1UN2MlATwx9bbTRZGFItakinuRBbVDfq+DQS8Mvu4Lhgz92mxJA3DbDZiD10
	Qv2SqeVQsNOv6rr3sDDj41wkcp1YQ5Ek9+sL+p6F7H7gC2pe78SFBKnzbRutiWsLRjsy
	MgXYw2YNACIrRx3XZKGc9ndeRsUptNJd8mN6GGPSzSfKsrU3WHyQ+4m0w4rauF79DbuF
	z1zw==
X-Received: by 10.152.20.226 with SMTP id q2mr3659147lae.16.1365701109934;
	Thu, 11 Apr 2013 10:25:09 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id t6sm1945958lae.3.2013.04.11.10.25.08
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Thu, 11 Apr 2013 10:25:09 -0700 (PDT)
Date: Thu, 11 Apr 2013 21:25:08 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] [9/11] [gfxmenu/list] minmax functions (taken from
	GRUB2 source code)
Message-ID: <20130411212508.5e3d744e@opensuse.site>
In-Reply-To: <1915075.qEp6UshPKv@icedphoenix>
References: <1915075.qEp6UshPKv@icedphoenix>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::236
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
X-List-Received-Date: Thu, 11 Apr 2013 17:25:14 -0000

В Thu, 11 Apr 2013 15:38:10 +0400
Vladimir Testov <vladimir.testov@rosalab.ru> пишет:

> functions currently included in grub2 source code.
> (grub_min, grub_max)
> 
> patch only for compatibility so someone could make grub2 binaries from 
> grub-2.00.tar.gz
> 

Already in trunk.

