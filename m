Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1BGzU1-0005cF-DX
	for mharc-grub-devel@gnu.org; Fri, 23 Apr 2004 08:08:41 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1BGzTy-0005bd-UA
	for grub-devel@gnu.org; Fri, 23 Apr 2004 08:08:38 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1BGzTP-0005SO-5I
	for grub-devel@gnu.org; Fri, 23 Apr 2004 08:08:35 -0400
Received: from [213.228.0.80] (helo=postfix2-c.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1BGzTG-0005Rs-5X
	for grub-devel@gnu.org; Fri, 23 Apr 2004 08:07:54 -0400
Received: from postfix4-2.free.fr (postfix4-2.free.fr [213.228.0.176])
	by postfix2-c.free.fr (Postfix) with ESMTP id 1334B43A2AE
	for <grub-devel@gnu.org>; Fri, 23 Apr 2004 13:39:22 +0200 (CEST)
Received: from openbrick.enbug.org (boitelle-1-82-66-127-114.fbx.proxad.net
	[82.66.127.114])
	by postfix4-2.free.fr (Postfix) with ESMTP id 515709241A
	for <grub-devel@gnu.org>; Fri, 23 Apr 2004 13:38:51 +0200 (CEST)
Received: from localhost (localhost [127.0.0.1])
	by openbrick.enbug.org (Postfix) with ESMTP id 446C5177500
	for <grub-devel@gnu.org>; Fri, 23 Apr 2004 15:39:52 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 23 Apr 2004 13:42:10 +0200
User-Agent: KMail/1.5.3
References: <20040423034250.GA9407@cefala.org>
In-Reply-To: <20040423034250.GA9407@cefala.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200404231342.10697.okuji@enbug.org>
Subject: Re: creating a new ethernet driver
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
X-List-Received-Date: Fri, 23 Apr 2004 12:08:39 -0000

On Friday 23 April 2004 05:42, nwerneck@cefala.org wrote:
> If I adapt a Linux driver for an ethernet card to Etherboot=B4s
> specifications, how easy is it to make it work with GRUB?  I have 8
> machines with ASUS a7n8x-e mainboards, and I=B4m willing to try the
> challange...

GRUB 2 does not have network support yet, so I'm sure that it would be=20
hard work.

Okuji



