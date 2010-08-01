Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Offv1-0003hh-MT
	for mharc-grub-devel@gnu.org; Sun, 01 Aug 2010 17:18:03 -0400
Received: from [140.186.70.92] (port=38736 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Offux-0003gG-Fb
	for grub-devel@gnu.org; Sun, 01 Aug 2010 17:18:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Offuw-0004sQ-CJ
	for grub-devel@gnu.org; Sun, 01 Aug 2010 17:17:59 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:34954)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Offuw-0004rv-6u
	for grub-devel@gnu.org; Sun, 01 Aug 2010 17:17:58 -0400
Received: by iwn2 with SMTP id 2so4345473iwn.0
	for <grub-devel@gnu.org>; Sun, 01 Aug 2010 14:17:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=KwoPmleyoQDAbKsvvV3kAGfFIzt+upHPYVeGJZWep5M=;
	b=wagTa5h4e5sdhIgeowQvRfckH9RW8IhyLwX1J63y9Iz9+JQsztelBwr0bf3QhkrqLA
	Mu3J/C82KkLKtkK8wCMK0UNA/OIvOMbWiirKDIg5++CDACHUUqSw7c3dqxX8wAbM4zpu
	Im/Lr6o5Hbr1jh5oKtubSxa9uv4Sd3zNAovE8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=wMN5+xBjMnWQDiNfsXe7pm3HlF4QdiiLdGD/68DcyxjHwLNf7hzXEtF11ww10CoVng
	qtOQ51UGzNQaHYZTtBbQt4vOsSv6BJoENxJOiNBn/voBGpwMuY/cGURnJ1kByiLWcBLw
	yrG1QA9suwrl/iR7koXNB0U8Tnl0sPMaiDMJE=
MIME-Version: 1.0
Received: by 10.231.169.10 with SMTP id w10mr5773464iby.106.1280697473923; 
	Sun, 01 Aug 2010 14:17:53 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.152.140 with HTTP; Sun, 1 Aug 2010 14:17:53 -0700 (PDT)
In-Reply-To: <4C558332.4070603@gmail.com>
References: <AANLkTinLC0w1Tvd9fiN2y6QiEiRtPSw032-ZyP6LaP=X@mail.gmail.com>
	<AANLkTinfT96Ce9N+Texb6J=KjH29L04SeU14cDGG6azU@mail.gmail.com>
	<4C558332.4070603@gmail.com>
Date: Sun, 1 Aug 2010 23:17:53 +0200
X-Google-Sender-Auth: BJfJyyp2hEsCSh6ni5oTOLHk8K8
Message-ID: <AANLkTim8BOjLocYag+FdZ3QcJESChs=4EHOYXdKauqo_@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ZFS "(dev)/foo@/" pathnames
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 01 Aug 2010 21:18:00 -0000

Committed, with some adjustments.  I put the new code in misc.c instead
of getroot.c to prevent grub-mkrelpath (and others) from having to drag
a gazillon other files in.

