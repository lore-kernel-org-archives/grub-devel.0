Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGL1Z-0002Dq-Mn
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 18:51:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGL1Y-0002DY-1s
	for grub-devel@gnu.org; Mon, 15 Jun 2009 18:51:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGL1T-0002DE-5p
	for grub-devel@gnu.org; Mon, 15 Jun 2009 18:51:31 -0400
Received: from [199.232.76.173] (port=39963 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGL1S-0002DB-W6
	for grub-devel@gnu.org; Mon, 15 Jun 2009 18:51:27 -0400
Received: from c60.cesmail.net ([216.154.195.49]:54683)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MGL1S-0005dD-Dw
	for grub-devel@gnu.org; Mon, 15 Jun 2009 18:51:26 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 15 Jun 2009 18:51:25 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 2EDAA34C6D
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 18:56:33 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0906151501rb12a392p322c8683f260812b@mail.gmail.com>
References: <fd8d61830906151241n64598813me2aad1eb3b5a6408@mail.gmail.com>
	<d7ead6de0906151305l17f8c0c1rabb62f6680a3f522@mail.gmail.com>
	<fd8d61830906151444g7a5a860eyc5e62b22f80f1488@mail.gmail.com>
	<d7ead6de0906151501rb12a392p322c8683f260812b@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 15 Jun 2009 18:51:23 -0400
Message-Id: <1245106283.10970.51.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: how to boot Xen Dom0 in Grub2 SVN trunk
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
X-List-Received-Date: Mon, 15 Jun 2009 22:51:32 -0000

On Tue, 2009-06-16 at 00:01 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > Here is a part of terminal screen from MacOS X:
> Thank you for reporting this problem. Tomorrow I'll look for a fix

This message:

-nostdlib -static -Wl,-preload -Wl,-segalign,20 -Wl,-image_base,

comes from

AC_MSG_RESULT([$TARGET_IMG_LDFLAGS_AC])

which must be a leftover from temporary debugging code.

-- 
Regards,
Pavel Roskin


