Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BcQec-0003B0-84
	for mharc-grub-devel@gnu.org; Mon, 21 Jun 2004 11:24:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BcQea-0003Av-6o
	for grub-devel@gnu.org; Mon, 21 Jun 2004 11:24:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BcQeY-0003Ai-KV
	for grub-devel@gnu.org; Mon, 21 Jun 2004 11:24:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BcQeY-0003Af-Gh
	for grub-devel@gnu.org; Mon, 21 Jun 2004 11:24:10 -0400
Received: from [193.96.115.65] (helo=relay.materna.de)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BcQcr-0007vc-6Z
	for grub-devel@gnu.org; Mon, 21 Jun 2004 11:22:25 -0400
Received: from ganymed.materna.de (ganymed [139.2.34.141])
	by relay.materna.de (Postfix) with ESMTP id CC3E867EF
	for <grub-devel@gnu.org>; Mon, 21 Jun 2004 17:22:23 +0200 (MEST)
Received: from ganymed.materna.de (localhost [127.0.0.1])
	by mail.materna.de (Postfix) with ESMTP id 7BD342522E
	for <grub-devel@gnu.org>; Mon, 21 Jun 2004 17:22:24 +0200 (MEST)
Received: from seven.materna.de (seven.materna.de [139.2.152.163])
	by mail.materna.de (Postfix) with ESMTP id 65120251E9
	for <grub-devel@gnu.org>; Mon, 21 Jun 2004 17:22:24 +0200 (MEST)
From: Tobias Wollgam <tobias.wollgam@materna.de>
Organization: Materna GmbH
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 21 Jun 2004 17:22:22 +0200
User-Agent: KMail/1.6
References: <BAY22-F7wA19mzRjo2E00013d98@hotmail.com>
In-Reply-To: <BAY22-F7wA19mzRjo2E00013d98@hotmail.com>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-15"
Content-Transfer-Encoding: 7bit
Message-Id: <200406211722.22375.tobias.wollgam@materna.de>
Subject: Re: calling UNDI API
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Mon, 21 Jun 2004 15:24:12 -0000


> Hi,
>
> does anyone have code to call UNDI functions from withing GRUB?

Ask Feng Shuo <fengshuo@ict.ac.cn>. He has integrated the etherboot 
driver into grub legacy. I think it could be a good way to start here, 
with integrating etherboot drivers first and the etherboot undi driver 
second.



