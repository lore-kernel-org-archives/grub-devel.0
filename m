Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FtCF4-0003gG-Qm
	for mharc-grub-devel@gnu.org; Wed, 21 Jun 2006 19:36:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FtCF3-0003g4-Lq
	for grub-devel@gnu.org; Wed, 21 Jun 2006 19:36:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FtCF2-0003fA-2b
	for grub-devel@gnu.org; Wed, 21 Jun 2006 19:36:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FtCF1-0003eo-RA
	for grub-devel@gnu.org; Wed, 21 Jun 2006 19:36:11 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FtCPs-0005ey-DN
	for grub-devel@gnu.org; Wed, 21 Jun 2006 19:47:24 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 5D0E23CD54B7E
	for <grub-devel@gnu.org>; Thu, 22 Jun 2006 03:20:04 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 414663CD54B7D
	for <grub-devel@gnu.org>; Thu, 22 Jun 2006 03:20:03 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 22 Jun 2006 01:36:08 +0200
User-Agent: KMail/1.8.2
References: <200606211517.45154.anes.lihovac@web.de>
In-Reply-To: <200606211517.45154.anes.lihovac@web.de>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200606220136.09001.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.001526, version=0.17.2
Subject: Re: Passwords in 1.94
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
X-List-Received-Date: Wed, 21 Jun 2006 23:36:13 -0000

On Wednesday 21 June 2006 15:17, Anes Lihovac wrote:
> Hi
>
> Any idea if Passwords are working in Grub 1.94 ?
> Regards

Not yet. The implementation of this feature is blocked by the status of the 
menu code, which I'm planning to rewrite as soon as possible. I didn't have 
time in the last several days, but I will in next week.

Okuji


