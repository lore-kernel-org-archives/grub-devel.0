Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ed3sp-0006UV-K5
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2005 05:54:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ed3qS-0006N4-PM
	for grub-devel@gnu.org; Fri, 18 Nov 2005 05:51:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ed3qL-0006Mb-T8
	for grub-devel@gnu.org; Fri, 18 Nov 2005 05:51:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ed3qG-0006M5-3M
	for grub-devel@gnu.org; Fri, 18 Nov 2005 05:51:41 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Ed3qG-0005Jl-95
	for grub-devel@gnu.org; Fri, 18 Nov 2005 05:51:40 -0500
Received: by kotoba.storever.com (Postfix, from userid 1067)
	id B18003C000E6B; Fri, 18 Nov 2005 12:01:49 +0100 (CET)
Received: from ip6-localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 92F7A3C000F11
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 12:01:49 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 18 Nov 2005 11:51:36 +0100
User-Agent: KMail/1.7.2
References: <20051114040302.GA3883@panix.com>
In-Reply-To: <20051114040302.GA3883@panix.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200511181151.36215.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.752300, version=0.17.2
Subject: Re: memory leak in normal/command.c(grub_command_find)?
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
X-List-Received-Date: Fri, 18 Nov 2005 10:54:14 -0000

On Monday 14 November 2005 05:03 am, Mike Small wrote:
> It looks to me like there is a memory leak in grub_command_find:

You are right. Thank you.

Okuji


