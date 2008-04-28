Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JqN9i-0002ga-WB
	for mharc-grub-devel@gnu.org; Mon, 28 Apr 2008 02:48:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JqN9g-0002ev-Ts
	for grub-devel@gnu.org; Mon, 28 Apr 2008 02:48:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JqN9e-0002bM-9T
	for grub-devel@gnu.org; Mon, 28 Apr 2008 02:48:03 -0400
Received: from [199.232.76.173] (port=49697 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JqN9e-0002b2-2w
	for grub-devel@gnu.org; Mon, 28 Apr 2008 02:48:02 -0400
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <c2h5oh@web.de>) id 1JqN9d-0002kR-PP
	for grub-devel@gnu.org; Mon, 28 Apr 2008 02:48:01 -0400
Received: from fmmailgate05.web.de ([217.72.192.243])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <c2h5oh@web.de>) id 1JqN9c-0006qH-4p
	for grub-devel@gnu.org; Mon, 28 Apr 2008 02:48:00 -0400
Received: from web.de 
	by fmmailgate05.web.de (Postfix) with SMTP id 404195081D31
	for <grub-devel@gnu.org>; Mon, 28 Apr 2008 08:47:58 +0200 (CEST)
Received: from [84.175.114.98] by freemailng0803.web.de with HTTP;
	Mon, 28 Apr 2008 08:47:56 +0200
Date: Mon, 28 Apr 2008 08:47:56 +0200
Message-Id: <143520381@web.de>
MIME-Version: 1.0
From: Christian Meyer <c2h5oh@web.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Precedence: fm-user
Organization: http://freemail.web.de/
X-Provags-Id: V01U2FsdGVkX19s3bfJy2jZ1AOK6HWxGPaqkhzKQRdM94Zr4wWU0ZiP+xqJZ
	WJqDUfunLb9ylOSEJT7x2m3a/wqRpxMyYH0pqEk32sfhUXSVtI=
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Linux 2.4-2.6
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: grub2: symlink on reiserfs: error: file not found SOLVED
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 28 Apr 2008 06:48:05 -0000

Bean <bean123ch@gmail.com> schrieb am 25.04.2008 22:49:32:

> I just test your image using qemu and it works well, are you sure it's
> not working on your side ?

Of course I've been sure because I updated grub2 via apt / synaptic (the Debian way).
But how to verify? Lets see:
- uninstall all grub stuff with synaptic.
- search for files left on disk by uninstall: oops: /boot/grub/ still exists!
- deleting all grub relevant files manually (/boot/grub/ and /etc/grub.d/)
- emptying apt-cache (/var/apt/cache)
- reinstall grub-pc via synaptic: only 2 files in /boot/grub
- grub-install /dev/hda9: still no /boot/grub/grub.cfg there.
- update-grub & restoring my modified grub.cfg
- reboot

-> Now it works properly
-> Seemed to be an interferrence between old versions.
-> I'm sorry for the trouble, its fine now. Thanks a lot.

Christian

__________________________________________________
GRATIS: Movie-FLAT. Jetzt freischalten!
http://freemail.web.de/club/maxdome.htm/?mc=025557



