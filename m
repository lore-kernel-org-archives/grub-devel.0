Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Of9M1-0002bG-UE
	for mharc-grub-devel@gnu.org; Sat, 31 Jul 2010 06:31:46 -0400
Received: from [140.186.70.92] (port=41306 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Of9Lx-0002ZE-0B
	for grub-devel@gnu.org; Sat, 31 Jul 2010 06:31:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Of9Lv-0007em-Ss
	for grub-devel@gnu.org; Sat, 31 Jul 2010 06:31:40 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:61559)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Of9Lv-0007eg-P6
	for grub-devel@gnu.org; Sat, 31 Jul 2010 06:31:39 -0400
Received: by iwn2 with SMTP id 2so2788995iwn.0
	for <grub-devel@gnu.org>; Sat, 31 Jul 2010 03:31:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=abaGl8gM7QBSoYD+USnAcZLiC/6yz1zisYcu1Xx4iOQ=;
	b=KPmHNx/iMdJiL33rjOfUphdw4A7a83oDeiJvfg+9wOB3wn9IXb4KrloxySurhc/ZH9
	gLaV2JAoJ3cCLquTaLdtJA7uH+YoeYELz2Ex2flXwg/7qsj3wnLtqf45GVg9jke627gy
	atkgvqymJ1YMdBjHodwpQkTOOHgQLVAG9zmXI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=AIO6XbxmItFwkLfZhKTJBFq6XavxInnGG/CmTigLxsLZ9PPXi+z0wnjQJOqo9uiGTk
	jFRW987bzWHNwe7Jjjid0/NswEQKsff2CfReAktFnZSAFiUbicLrXv0jCzUalv+/Y3rY
	JBOLx88Y+HY+dJ5kJM84cab1g7P1ooDY++EH4=
MIME-Version: 1.0
Received: by 10.231.145.1 with SMTP id b1mr3541951ibv.69.1280572299212; Sat, 
	31 Jul 2010 03:31:39 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.152.140 with HTTP; Sat, 31 Jul 2010 03:31:38 -0700 (PDT)
In-Reply-To: <alpine.GSO.2.00.1007301441520.101472@oretfbsg.ybpny>
References: <AANLkTinrawvT3qxKqvySFQNUarcv5QCEptA=1ZRo7=Ev@mail.gmail.com>
	<alpine.GSO.2.00.1007291130510.101472@oretfbsg.ybpny>
	<AANLkTikJe2sgSOLMju=OXSChFvpdRg2YGAzpA+UAn4DP@mail.gmail.com>
	<alpine.GSO.2.00.1007301407070.101472@oretfbsg.ybpny>
	<AANLkTi=f3Knk4CcSXcqKT4RmFjKNVmQ4epraCzABFrMG@mail.gmail.com>
	<alpine.GSO.2.00.1007301441520.101472@oretfbsg.ybpny>
Date: Sat, 31 Jul 2010 12:31:38 +0200
X-Google-Sender-Auth: L5oWWfKopNPikfaE4LWSHgIYI_0
Message-ID: <AANLkTik49yvZs85PyP4BeLZqgDbBseYkrF8v5JG4r5Ga@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Enable `grub-probe -t device' resolution on ZFS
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
X-List-Received-Date: Sat, 31 Jul 2010 10:31:42 -0000

2010/7/30, Seth Goldberg <seth.goldberg@oracle.com>:
>   Ah, ok.  As long as we try the system-installed libzfs.h first, I'm ok
> then.

We do now.

