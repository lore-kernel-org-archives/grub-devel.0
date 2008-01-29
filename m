Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJgsI-0004kR-28
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 22:11:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJgsG-0004j8-7d
	for grub-devel@gnu.org; Mon, 28 Jan 2008 22:11:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJgsE-0004if-QR
	for grub-devel@gnu.org; Mon, 28 Jan 2008 22:10:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJgsE-0004ic-Ks
	for grub-devel@gnu.org; Mon, 28 Jan 2008 22:10:58 -0500
Received: from wa-out-1112.google.com ([209.85.146.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JJgsE-0001QR-MR
	for grub-devel@gnu.org; Mon, 28 Jan 2008 22:10:58 -0500
Received: by wa-out-1112.google.com with SMTP id k34so4461733wah.10
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 19:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=x6gHbCwB77qprZ7nQh3Vb3W/RhwBY0WsLOrdmz8GLC0=;
	b=nTYM8tHyrowsnt0ijYkfJvUQPMVR6knq/2zmHvR2eEKQmgvunJAzFazIsj6LVrV8LPMQm1HfQJwbxyfw6aPrLs4r8Vnow/efacM+S3gSnO00CoT0BJ/p/Tqz5UrwtC3Q0P25KjkNihxg0CVIG2qahfWnXbUEOIvocq3iPI90dtY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=priQY+11SUXJlPouFkQIqKlc4eEp6EqpnnM/wuGJapxBJq36qHqEAntt6eqMNmw5lgnid3Awjr9bUQPF6nOuCb/cojiI2aTryXpqEz1mksuCui7b8gS+8KIIncrl0WK/ZjF7LMTMZBiVlZa/jBqWyfL0t7/P+E9Bb9fzEbjD6rw=
Received: by 10.141.211.13 with SMTP id n13mr4028731rvq.12.1201576257090;
	Mon, 28 Jan 2008 19:10:57 -0800 (PST)
Received: by 10.70.44.20 with HTTP; Mon, 28 Jan 2008 19:10:57 -0800 (PST)
Message-ID: <5cc84b460801281910v5fb8ac79pda9491c57b5cc585@mail.gmail.com>
Date: Tue, 29 Jan 2008 03:10:57 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_8614_4722232.1201576257057"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: eltorito support ..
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
X-List-Received-Date: Tue, 29 Jan 2008 03:11:00 -0000

------=_Part_8614_4722232.1201576257057
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

 Hi,

I read in previous mails that eltorito support would be getting worked on
for the summer of code projects, and that it should be getting merged into
the grub2 codebase at somepoint.

Im just wondering what is the current situation with this? Is there any
timeline when it will be completed?

The reason I ask is we (www.aros.org) currently use grub-legacy to boot our
x86 iso's and systems however lately we are seeing a lot of development
towards ppc ports and x86_64, and therefore would like to use grub2 instead
since it supports these architectures. However atm there seems to be no
information on using grub2 to boot a cd-rom in eltorito mode or indeed how
to create/install grub2 to the iso image.

ANy information on how this can be achieved or the current state of play
would be much appreciated.

------=_Part_8614_4722232.1201576257057
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div id="mb_0">
<div>Hi,</div>
<div>&nbsp;</div>
<div>I read in previous mails that eltorito support would be getting worked on for the summer of code projects, and that it should be getting merged into the grub2 codebase at somepoint.</div>
<div>&nbsp;</div>
<div>Im just wondering what is the current situation with this? Is there any timeline when it will be completed?</div>
<div>&nbsp;</div>
<div>The reason I ask is we (<a onclick="return top.js.OpenExtLink(window,event,this)" href="http://www.aros.org/" target="_blank">www.aros.org</a>) currently use grub-legacy to boot our x86 iso&#39;s and systems however lately we are seeing a lot of development towards ppc ports and x86_64, and therefore would like to use grub2 instead since it supports these architectures. However atm there seems to be no information on using grub2 to boot a cd-rom in eltorito mode or indeed how to create/install grub2 to the iso image.</div>

<div>&nbsp;</div>
<div>ANy information on how this can be achieved or the current state of play would be much appreciated.</div>
<div>&nbsp;</div></div>

------=_Part_8614_4722232.1201576257057--


