Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B2ZJ9-00043j-E3
	for mharc-grub-devel@gnu.org; Sun, 14 Mar 2004 12:21:51 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B2ZJ4-00041e-Vo
	for grub-devel@gnu.org; Sun, 14 Mar 2004 12:21:47 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B2ZIX-0003rx-PX
	for grub-devel@gnu.org; Sun, 14 Mar 2004 12:21:44 -0500
Received: from [213.228.0.169] (helo=postfix3-2.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1B2Z1W-0008Br-Bm
	for grub-devel@gnu.org; Sun, 14 Mar 2004 12:03:38 -0500
Received: from openbrick.enbug.org (boitelle-1-82-66-127-114.fbx.proxad.net
	[82.66.127.114])
	by postfix3-2.free.fr (Postfix) with ESMTP id 2CE01C1E8
	for <grub-devel@gnu.org>; Sun, 14 Mar 2004 18:03:32 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by openbrick.enbug.org (Postfix) with ESMTP id 53B37177500
	for <grub-devel@gnu.org>; Sun, 14 Mar 2004 20:03:43 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 14 Mar 2004 18:06:28 +0100
User-Agent: KMail/1.5.3
References: <200403071235.50356.okuji@gnu.org> <40501B63.106@nic.fi>
In-Reply-To: <40501B63.106@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200403141806.28402.okuji@enbug.org>
Subject: Re: from pupa to grub or grub2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 14 Mar 2004 17:21:48 -0000

So, let's use grub mainly, and use grub2 only if it is required.

Marco, can I ask Savannah hackers to rename files now? I can wait, if 
you want to apply your patch.

We need to change these file names:

./include/pupa
./util/i386/pc/pupa-mkimage.c
./util/i386/pc/pupa-setup.c
./util/pupa-emu.c

Okuji



