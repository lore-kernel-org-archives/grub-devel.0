Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7ENu-0007c1-Re
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 10:34:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7ENt-0007ba-D9
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:34:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7ENr-0007bN-Tn
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:34:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7ENr-0007bK-Qk
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:34:15 -0400
Received: from [193.96.115.65] (helo=relay.materna.de)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7EHg-0001Tk-N2
	for grub-devel@gnu.org; Tue, 14 Sep 2004 10:27:52 -0400
Received: from ganymed.materna.de (ganymed.materna.de [139.2.34.141])
	by relay.materna.de (Postfix) with ESMTP id 027C767F6
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 16:27:50 +0200 (MEST)
Received: from ganymed.materna.de (localhost [127.0.0.1])
	by mail.materna.de (Postfix) with ESMTP id 09ECB2542E
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 16:27:52 +0200 (MEST)
Received: from seven.materna.de (seven.materna.de [139.2.152.163])
	by mail.materna.de (Postfix) with ESMTP id E79252544F
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 16:27:51 +0200 (MEST)
From: Tobias Wollgam <tobias@wollgam.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 14 Sep 2004 16:27:46 +0200
User-Agent: KMail/1.6.2
References: <200409141612.25330.okuji@enbug.org>
In-Reply-To: <200409141612.25330.okuji@enbug.org>
MIME-Version: 1.0
Content-Disposition: inline
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Message-Id: <200409141627.46894.tobias@wollgam.de>
Subject: Re: editing a menu entry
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
X-List-Received-Date: Tue, 14 Sep 2004 14:34:17 -0000


> I'd like to hear your opinion about editing a menu entry.
>
> I'm now writing code for editing a menu entry. Unlike GRUB Legacy,
> I'd like to edit a menu entry directly using GRUB as a screen editor
> rather than going to a command-line and going back to the menu-like
> interface. Conceptually, the interface for menu entry editing will
> behave like a subset of GNU Emacs.
>
> Then, there is a key bind problem. In GRUB Legacy, we use 'b' to boot
> an entry and use ENTER to edit a specified command. In GRUB 2, these
> must be used to insert the character 'b' and to insert a newline or
> split a command into two, respectively. Then, how to boot the entry?
> I don't know what the right way is. Using an unusual key (such as
> C-c)? Or, a combination of keys (such as C-x b)?
>
> What do you think?

I do not know which possibilities there are, but I don't like the key 
combination stuff. 

How is ALT-b?



