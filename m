Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G7GIl-0005Zu-Le
	for mharc-grub-devel@gnu.org; Sun, 30 Jul 2006 14:46:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G7GIj-0005ZS-PE
	for grub-devel@gnu.org; Sun, 30 Jul 2006 14:46:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G7GIh-0005Z3-D3
	for grub-devel@gnu.org; Sun, 30 Jul 2006 14:46:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G7GIh-0005Z0-7b
	for grub-devel@gnu.org; Sun, 30 Jul 2006 14:46:07 -0400
Received: from [66.249.92.172] (helo=ug-out-1314.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1G7GLB-0004Ib-QW
	for grub-devel@gnu.org; Sun, 30 Jul 2006 14:48:41 -0400
Received: by ug-out-1314.google.com with SMTP id u2so413937uge
	for <grub-devel@gnu.org>; Sun, 30 Jul 2006 11:46:05 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=QHITHF7xf471KH+46RxTHoD9R13G3U0SQExrAlEKx5cKyZyZuNc6Au7tv+9KwJbNcYLUysmPEZn47wDgacQKFre+AlMSazB7F9mlGDblwQSQdb8AnRn+HhiqYFlOxsrwSip6G0oUbmH0EddmrNXbEBZJNIgVLGU2p48hyuw+tNc=
Received: by 10.78.178.5 with SMTP id a5mr322618huf;
	Sun, 30 Jul 2006 11:46:05 -0700 (PDT)
Received: by 10.78.154.13 with HTTP; Sun, 30 Jul 2006 11:46:05 -0700 (PDT)
Message-ID: <5bdc1c8b0607301146h189edac5kfde6340481fda0e7@mail.gmail.com>
Date: Sun, 30 Jul 2006 11:46:05 -0700
From: "Mark Knecht" <markknecht@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Subject: OS Choice password protection?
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
X-List-Received-Date: Sun, 30 Jul 2006 18:46:09 -0000

Hi,
   First post here. I'm just a user who hasn't found a solution to
this question via normal user lists and forum searches. I figure you
developers are the best ones to tell me whether grub supports this.
Thanks in advance.

   I set up all my machines as dual-boot with Linux and Windows. For
fairly obvious reasons I want Linux to be the default boot option
which grub handles nicely. However, so far I have not figured out how
to *stop* someone from choosing Windows at boot time. I would prefer
to have the OS boot option screen default to Linux and if someone
chooses the Windows option then grub would ask for a password to
proceed. Can this be done with the current product versions of grub?

   Currently I've tried the password option but this doesn't stop
someone from booting Windows as best I can tell. It just unlocks the
editing of the grub commands.

   I also tried adding the hiddenmenu option but when that is running
it seems password doesn't work at all and I just get the default.

   Maybe there is a way to apply the password command inside the
specific OS section but I haven't located any documentation on that as
of yet.

   If it matters, this is a home environment where we all run Linux
but occasionally have to do something on Windows. I want to ensure
Windows is only run when I say it can be and not when kids decide to
do it. ;-)

   Anyway, thanks in advance for any info you can pass on.

Cheers,
Mark


