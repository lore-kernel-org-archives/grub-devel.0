Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lnuci-0004Zm-UE
	for mharc-grub-devel@gnu.org; Sun, 29 Mar 2009 09:00:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lnuch-0004Y7-AN
	for grub-devel@gnu.org; Sun, 29 Mar 2009 09:00:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lnucc-0004UL-Jo
	for grub-devel@gnu.org; Sun, 29 Mar 2009 09:00:22 -0400
Received: from [199.232.76.173] (port=33587 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lnucc-0004UA-5j
	for grub-devel@gnu.org; Sun, 29 Mar 2009 09:00:18 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:25120)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Lnucb-0003qZ-Nl
	for grub-devel@gnu.org; Sun, 29 Mar 2009 09:00:17 -0400
Received: by fg-out-1718.google.com with SMTP id 19so564219fgg.7
	for <grub-devel@gnu.org>; Sun, 29 Mar 2009 06:00:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=1FZ0fA3QbW+HpRsJ2Qc3DuSPtqSgQWemgusZ08citZg=;
	b=inIs7Dggt0PtZZFhoqwD137+8lsyhkKevJ6NIMCJZpNPYLc7PcAbWhXrzqvrBS5WcI
	LsK8rPE739rkkLP8ef6T6sEmM+4CG1BjY5A9AwE75ytX20ZcK1tW6IXvug4TipCKO95v
	HcxLdRcwgV/6sUHv1DvMHxg5eNUWDW8jSIVv0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=l4Qp1A+hfW98wc/3pSTO3wsxB8E77dIzuOZut0X+jMEPOlb1f6FFF9iuZd366jVY6A
	at0GrYen720CINpSy1rA0X42XpQYJLcQ7oD+qE/RsxNI4Tga+puPaV7yMtZByDS328vD
	0eSPACknGzPQ4yZhDaC/BG4yGBgNbk2MUPSfA=
Received: by 10.86.72.15 with SMTP id u15mr1842895fga.27.1238331616706;
	Sun, 29 Mar 2009 06:00:16 -0700 (PDT)
Received: from ?192.168.1.25? (242-90.62-81.cust.bluewin.ch [81.62.90.242])
	by mx.google.com with ESMTPS id l12sm4175006fgb.26.2009.03.29.06.00.14
	(version=SSLv3 cipher=RC4-MD5); Sun, 29 Mar 2009 06:00:16 -0700 (PDT)
Message-ID: <49CF70D5.7010008@gmail.com>
Date: Sun, 29 Mar 2009 15:00:05 +0200
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090318)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980903290225u784b2421u5a50a9822ae27c7d@mail.gmail.com>	<49CF5318.2070607@nic.fi>
	<49CF5C9C.20208@gmail.com> <200903292051.07210.okuji@enbug.org>
In-Reply-To: <200903292051.07210.okuji@enbug.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of the normal mode
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Mar 2009 13:00:23 -0000

Yes, it's perfect
> For very small, trivial patches, I will fix the problem by giving the write 
> permission to you.
> 
> For complex or big patches, I recommend that you use the bug tracker on 
> Savannah. I know that not many people use it, but putting patches on the 
> mailing list is not quite convenient when we have a huge backlog. The 
> discussion can be still done in the mailing list, but I need an easy way to 
> glance at a list of all pending patches.
Savannah stuff is another point which needs to be fixed. E.g. we have 
todos both on savannah and on the wiki. Both are outdated
-- 

Regards
Vladimir 'phcoder' Serbinenko


