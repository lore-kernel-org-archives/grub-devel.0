Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nc2kr-0006QP-Qz
	for mharc-grub-devel@gnu.org; Mon, 01 Feb 2010 15:20:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nc2kq-0006Pk-78
	for grub-devel@gnu.org; Mon, 01 Feb 2010 15:20:16 -0500
Received: from [199.232.76.173] (port=59645 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nc2kp-0006PU-Of
	for grub-devel@gnu.org; Mon, 01 Feb 2010 15:20:15 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <karvonen.jorma@gmail.com>) id 1Nc2ko-0004en-V1
	for grub-devel@gnu.org; Mon, 01 Feb 2010 15:20:15 -0500
Received: from mail-fx0-f216.google.com ([209.85.220.216]:43695)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <karvonen.jorma@gmail.com>) id 1Nc2ko-0004eT-Gn
	for grub-devel@gnu.org; Mon, 01 Feb 2010 15:20:14 -0500
Received: by fxm8 with SMTP id 8so5161148fxm.26
	for <grub-devel@gnu.org>; Mon, 01 Feb 2010 12:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=1mwSVbM5tP5SLQjTXPvyiuczmS9c8I70xWt4xe0tjMc=;
	b=DiuKsncqF5TTsErsOw/Q9rT9smsfTAMioD83SKRyf/sNdb1peYZybz/X336NHLfq9Q
	uYpZPT9rIVU+TCikSl3it/bQPQ+LQmeMpqx1TtvB+3vjjzVDen3tm49hszNjyA86TF0l
	oPUc4gNHANqYMZiUuxu+nM8/1usehcdlXPlZY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=D4HDBuxxN6uWmcDmsig/GWIjw5oj72px+l+cWWWmtsx5Ic2sKUQtxVHSLmtC3LL0Az
	lLTrI8i8bcMHblfpBEbB3gGzcpP2l+piv+Qh1DKKY1dbV1eq1w3kdQLy8a44vPaCmiPY
	+2+Fw+5UejnMLE0aEySX4DpvD9gKjyME9d3bg=
MIME-Version: 1.0
Received: by 10.223.5.14 with SMTP id 14mr4968894fat.83.1265055613323; Mon, 01 
	Feb 2010 12:20:13 -0800 (PST)
In-Reply-To: <20100201200719.GA24156@pina.cat>
References: <79829cc61002011021w333fc348i194b1093db9896e4@mail.gmail.com>
	<20100201200719.GA24156@pina.cat>
Date: Mon, 1 Feb 2010 22:20:13 +0200
Message-ID: <79829cc61002011220s5d9a661bg1eea6f82c112b89@mail.gmail.com>
From: Jorma Karvonen <karvonen.jorma@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: The next TestGettext step?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 01 Feb 2010 20:20:16 -0000

Hi,

I had already installed grub2 with ./configure -prefix=/usr/local and
could not find grub-mkrescue in img directory.

My distribution is kubuntu and I'm just downloading
kubuntu-kde4-8.04.1-desktop-i386.iso file. I supppose that I can use
it as a test.iso file.

Br,

Jorma K.


