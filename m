Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a9byT-0001V7-AU
	for mharc-grub-devel@gnu.org; Thu, 17 Dec 2015 12:04:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36933)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a9byR-0001SC-Jn
	for grub-devel@gnu.org; Thu, 17 Dec 2015 12:04:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a9byM-00032V-Ur
	for grub-devel@gnu.org; Thu, 17 Dec 2015 12:04:15 -0500
Received: from mail-lf0-x229.google.com ([2a00:1450:4010:c07::229]:35100)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a9byM-00032N-OB
	for grub-devel@gnu.org; Thu, 17 Dec 2015 12:04:10 -0500
Received: by mail-lf0-x229.google.com with SMTP id l133so55839988lfd.2
	for <grub-devel@gnu.org>; Thu, 17 Dec 2015 09:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type:content-transfer-encoding;
	bh=3CqcGiwtyOMDlklVC8E1JnYwO605zSB0gnkkCn5uuZ8=;
	b=DKLFzBDyHJGVnXtbEIWjxn+BIfmLpcdjx2vVPG/SC91bpCoReAXtIOVnYeI+s705HQ
	qEaUVpuoDOcNvuf7FMC4kdo0J/EUKnykGerMRy5eRw3zEqzv7H0cHY2x8lijsSaepiJu
	R/qV2+ANgXHTVnvOYMxjcgq/bnUQ9uxrJtfvupPJV5y6iOEz7lJumdCkfJ9PqQLRHSGg
	PbpwEettPc/DQsjSs3/TI90hhfZimXWWUhtGROlyiz2U9QVGW85w0+zKIjaTYpYa4fwz
	Or66CEN0EKupfJtq5qVuyE4xy53i3+vsh9lQWL+fCvPvlY2aW/83efgX/2n2p6LO2IUH
	p3LQ==
X-Received: by 10.25.150.72 with SMTP id y69mr22085159lfd.91.1450371849826;
	Thu, 17 Dec 2015 09:04:09 -0800 (PST)
Received: from [192.168.1.41] (ppp91-76-25-247.pppoe.mtu-net.ru.
	[91.76.25.247]) by smtp.gmail.com with ESMTPSA id
	f71sm2095348lfe.36.2015.12.17.09.04.08 for <grub-devel@gnu.org>
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 17 Dec 2015 09:04:09 -0800 (PST)
Subject: Re: A strange situation in the Git
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <2551361450360508@web21g.yandex.ru>
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <5672EB07.7060701@gmail.com>
Date: Thu, 17 Dec 2015 20:04:07 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.4.0
MIME-Version: 1.0
In-Reply-To: <2551361450360508@web21g.yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::229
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
X-List-Received-Date: Thu, 17 Dec 2015 17:04:16 -0000

17.12.2015 16:55, Empty Empty пишет:
> I decided to ask information about the vulnerability, "Back to 28" and learned 
> that the bug is fixed by a hash number: 451d80e52d851432e109771bb8febafca7a5f1f2
> http://git.savannah.gnu.org/cgit/grub.git/commit/?id=451d80e52d851432e109771bb8febafca7a5f1f2 But 
> an error on this page, which is not so !?
> 

I'll open Savannah ticket to clarify. In the meantime you can clone it,
commit is there, just checked :)

