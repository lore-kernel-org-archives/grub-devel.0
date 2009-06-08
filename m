Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDSxu-0004v6-IH
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 20:43:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDSxs-0004t8-7S
	for grub-devel@gnu.org; Sun, 07 Jun 2009 20:43:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDSxn-0004nj-RH
	for grub-devel@gnu.org; Sun, 07 Jun 2009 20:43:51 -0400
Received: from [199.232.76.173] (port=52805 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDSxn-0004nO-JA
	for grub-devel@gnu.org; Sun, 07 Jun 2009 20:43:47 -0400
Received: from c60.cesmail.net ([216.154.195.49]:37139)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MDSxn-0004MB-8J
	for grub-devel@gnu.org; Sun, 07 Jun 2009 20:43:47 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 07 Jun 2009 20:43:45 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 72FB634C6A
	for <grub-devel@gnu.org>; Sun,  7 Jun 2009 20:47:43 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <6d6c12960906071131q5bd533a6i3043a1f2fa05f183@mail.gmail.com>
References: <6d6c12960906071131q5bd533a6i3043a1f2fa05f183@mail.gmail.com>
Content-Type: text/plain
Date: Sun, 07 Jun 2009 20:43:44 -0400
Message-Id: <1244421824.1098.10.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 (2.26.2-1.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 1/4] bus/usb minor cleanups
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
X-List-Received-Date: Mon, 08 Jun 2009 00:43:52 -0000

Hello, Oliver!

Your patches are sent as attachments, which makes it hard to view and
comment them.  It's better to send everything inline.  My preference is
to use STGit with the git mirror of grub, which is located at
git://repo.or.cz/grub2.git

Then "stg mail" will send the messages inline.  Use the first line of
the description for the subject, the second line for the word
"ChangeLog" (otherwise git will reformat the changelog).

I know that the ohci module hangs in qemu.  It's good to see that you
found out the reason.

It would be great if you don't include any spacing changes with your
patches.  We are discussing the global removal of the trailing
whitespace, but it's a separate issue.

-- 
Regards,
Pavel Roskin


