Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDT1u-0005yE-VJ
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 20:48:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDT1t-0005y1-EB
	for grub-devel@gnu.org; Sun, 07 Jun 2009 20:48:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDT1q-0005xm-0G
	for grub-devel@gnu.org; Sun, 07 Jun 2009 20:48:01 -0400
Received: from [199.232.76.173] (port=37380 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDT1p-0005xj-QO
	for grub-devel@gnu.org; Sun, 07 Jun 2009 20:47:57 -0400
Received: from c60.cesmail.net ([216.154.195.49]:33250)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MDT1p-00057i-Ep
	for grub-devel@gnu.org; Sun, 07 Jun 2009 20:47:57 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 07 Jun 2009 20:47:56 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 23D5334C6A
	for <grub-devel@gnu.org>; Sun,  7 Jun 2009 20:51:54 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <6d6c12960906071322s7db56a0na859eef2f6c6111b@mail.gmail.com>
References: <6d6c12960906071203r6e4a5dfek9a9da7522feaab4e@mail.gmail.com>
	<1244401853.27559.25.camel@mj>
	<6d6c12960906071322s7db56a0na859eef2f6c6111b@mail.gmail.com>
Content-Type: text/plain
Date: Sun, 07 Jun 2009 20:47:55 -0400
Message-Id: <1244422075.1098.13.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: insmod uhci causes computer to reset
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
X-List-Received-Date: Mon, 08 Jun 2009 00:48:01 -0000

On Sun, 2009-06-07 at 21:22 +0100, Oliver Henshaw wrote:
> 2009/6/7 Pavel Roskin <proski@gnu.org>:
> > Maybe the crash is in usb_keyboard?
> I don't think that can be it. AFAICS usb_keyboard would only be called
> if I manually loaded the model. And I've never done that.

I see.  Anyway, the USB code needs a lot of work, and I appreciate your
effort.  The original author of the USB code, Marco Gerards, wrote
recently that he doesn't have much time for the GRUB work.

-- 
Regards,
Pavel Roskin


