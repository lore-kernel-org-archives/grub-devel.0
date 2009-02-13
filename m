Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LXu8y-00021O-7o
	for mharc-grub-devel@gnu.org; Fri, 13 Feb 2009 04:15:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LXu8w-0001zP-C5
	for grub-devel@gnu.org; Fri, 13 Feb 2009 04:15:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LXu8v-0001yD-CC
	for grub-devel@gnu.org; Fri, 13 Feb 2009 04:15:29 -0500
Received: from [199.232.76.173] (port=50084 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LXu8v-0001y1-98
	for grub-devel@gnu.org; Fri, 13 Feb 2009 04:15:29 -0500
Received: from mail-fx0-f16.google.com ([209.85.220.16]:34201)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LXu8u-0004fL-QZ
	for grub-devel@gnu.org; Fri, 13 Feb 2009 04:15:29 -0500
Received: by fxm9 with SMTP id 9so2869581fxm.18
	for <grub-devel@gnu.org>; Fri, 13 Feb 2009 01:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=IApzrlDwuCQR2Rq4RIJzietXf/6T7dTEx7PhE0jx0fU=;
	b=r4VOig4Ro/HS1zqQtbABEH0AtQv5fDw354wWE21DdnKGp0pGPlvnbW64p7JSsfWjsI
	yvwYB6BAv8RE0/7RqG/ZgrAiIkxaxb+v+KzspSNrUI7YmjibXjBzv53lmb73jzpRkaTg
	yrflmDx/F2mhojPRNxoaaR1r+bzr2CjaSMv+A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=erYLd9INbvln9GsVWW7gr85L1k+0rrOqTFW27K/Pzuf3jcUSBCz/UP21TPsogV4VbS
	GTKD0YG3+AR9qam7y7jEJmicBn7gblNFwiN0DQgDyi/a79qCsmsOw2MbhRHsgIFUNloQ
	TcTZBYkxCDpFIYWCWAbnbn6iLZQxWjEs2iMNg=
Received: by 10.86.89.20 with SMTP id m20mr132528fgb.71.1234516431959;
	Fri, 13 Feb 2009 01:13:51 -0800 (PST)
Received: from ?192.168.1.25? (120-197.62-81.cust.bluewin.ch [81.62.197.120])
	by mx.google.com with ESMTPS id 12sm1355626fgg.53.2009.02.13.01.13.51
	(version=SSLv3 cipher=RC4-MD5); Fri, 13 Feb 2009 01:13:51 -0800 (PST)
Message-ID: <499539CF.3030506@gmail.com>
Date: Fri, 13 Feb 2009 10:13:51 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <499358D6.5080300@earthlink.net>
In-Reply-To: <499358D6.5080300@earthlink.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Where?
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
X-List-Received-Date: Fri, 13 Feb 2009 09:15:30 -0000

./configure:577:PACKAGE_VERSION='1.96'
BandiPat wrote:
> Hey guys, where does it specify the initial screen border title?
> (GNU GRUB version 1.96)
> 
> I would at least like to change that for the Zenwalk build, if that's 
> ok?  I've looked in several pieces of the code, but can't seem to find it.
> 
> Thanks,
> Pat
> 
> 



