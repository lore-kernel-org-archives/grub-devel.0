Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dwso6-00069s-DM
	for mharc-grub-devel@gnu.org; Sun, 24 Jul 2005 22:35:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dwso0-00068Q-VG
	for grub-devel@gnu.org; Sun, 24 Jul 2005 22:35:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dwsjt-0004yN-Ju
	for grub-devel@gnu.org; Sun, 24 Jul 2005 22:30:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dwsjt-0004my-8q
	for grub-devel@gnu.org; Sun, 24 Jul 2005 22:30:45 -0400
Received: from [64.78.83.245] (helo=smtp5.suscom.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1DwsVE-0001Lt-V4
	for grub-devel@gnu.org; Sun, 24 Jul 2005 22:15:37 -0400
Received: from localhost (unknown [127.0.0.1])
	by smtp5.suscom.net (Postfix) with ESMTP id 7A55051022B
	for <grub-devel@gnu.org>; Sun, 24 Jul 2005 22:04:48 -0400 (EDT)
Received: from smtp5.suscom.net ([127.0.0.1])
	by localhost (smtp5 [127.0.0.1]) (amavisd-new, port 10024) with LMTP
	id 27051-01-39 for <grub-devel@gnu.org>;
	Sun, 24 Jul 2005 22:04:38 -0400 (EDT)
Received: from [10.0.1.4] (ip13.194.susc.suscom.net [216.45.194.13])
	by smtp5.suscom.net (Postfix) with SMTP id 1ED0251021C
	for <grub-devel@gnu.org>; Sun, 24 Jul 2005 22:04:38 -0400 (EDT)
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <200507242044.19861.okuji@enbug.org>
References: <200507242044.19861.okuji@enbug.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <b26fbc12845012da894d84a60dc0f2df@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 24 Jul 2005 22:04:44 -0400
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-Virus-Scanned: by amavisd-new .250  at suscom.net
Subject: Re: grub-install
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
X-List-Received-Date: Mon, 25 Jul 2005 02:35:01 -0000

On Jul 24, 2005, at 2:44 PM, Yoshinori K. Okuji wrote:
> I have mostly implemented grub-install as a shell script. I just 
> copied it
> from GRUB Legacy then adapted it to GRUB 2. This script is much 
> simpler in
> GRUB 2, because grub-setup handles most things.

Great! This is something we still need to do on PowerPC before grub2 is 
generally usable...

> It has one remaining issue, and I'm not sure what is appropriate for 
> this.
> Since the core image in GRUB 2 is generated dynamically, it is 
> necessary to
> specify what modules should be included in it. When the user uses
> grub-install, I believe that they should be automatically determined.

Is there a reason not to add all modules all the time?

-Hollis



