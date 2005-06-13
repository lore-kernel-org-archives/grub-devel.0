Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dhu4Z-0003Qi-VD
	for mharc-grub-devel@gnu.org; Mon, 13 Jun 2005 14:54:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dhu4W-0003P5-7p
	for grub-devel@gnu.org; Mon, 13 Jun 2005 14:54:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dhu4Q-0003Mv-UG
	for grub-devel@gnu.org; Mon, 13 Jun 2005 14:54:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dhu4Q-0003Lk-63
	for grub-devel@gnu.org; Mon, 13 Jun 2005 14:54:02 -0400
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dhu1l-0003jt-VS
	for grub-devel@gnu.org; Mon, 13 Jun 2005 14:51:18 -0400
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 30837F9ACD82
	for <grub-devel@gnu.org>; Mon, 13 Jun 2005 20:50:07 +0200 (CEST)
Received: from 127.0.0.1 ([127.0.0.1] helo=ip6-localhost) by ASSP-nospam ;
	13 Jun 05 18:50:06 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Mon, 13 Jun 2005 20:50:05 +0200
User-Agent: KMail/1.7.2
References: <429C6B12.4080608@inma.ucl.ac.be>
	<20050609230545.M85450@auto.ucl.ac.be> <42ABF841.1050706@list.ru>
In-Reply-To: <42ABF841.1050706@list.ru>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200506132050.05871.okuji@enbug.org>
Subject: Re: Scripting and keystrokes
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
X-List-Received-Date: Mon, 13 Jun 2005 18:54:09 -0000

On Sunday 12 June 2005 10:54, Serbinenko Vladimir wrote:
> Which scripting: I propose to make bash-like scripting and make it so
> close as possible to bash

Agreed.

> 2) Keystrokes: emulation of keypress: just write keys in buffer before
> booting. I propose to add array of functions grub_preboot that will be
> launched between grub_machine_fini and grub_loader_boot_func and
> functions grub_add_preboot and grub_remove_preboot
> And command syntax like:
> keystroke [<first key> [<second key> [...]]]
> Example
> keystroke h e l l o
> Space is needed because some keys can't be written with one symbol like:
> F1, insert, ...
> ex:
> keystroke F8 down enter

Can you describe the expected usage of this? For chain-loading Windows?

Okuji


