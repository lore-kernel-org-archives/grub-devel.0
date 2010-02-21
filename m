Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nj8cb-0001f4-QB
	for mharc-grub-devel@gnu.org; Sun, 21 Feb 2010 05:01:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nj8cZ-0001ex-Ad
	for grub-devel@gnu.org; Sun, 21 Feb 2010 05:01:03 -0500
Received: from [140.186.70.92] (port=40889 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nj8cX-0001em-Vl
	for grub-devel@gnu.org; Sun, 21 Feb 2010 05:01:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <robo.om1ld@gmail.com>) id 1Nj8cV-0001gG-LG
	for grub-devel@gnu.org; Sun, 21 Feb 2010 05:01:01 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:54830)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <robo.om1ld@gmail.com>) id 1Nj8cV-0001fu-Gb
	for grub-devel@gnu.org; Sun, 21 Feb 2010 05:00:59 -0500
Received: by fxm5 with SMTP id 5so1471579fxm.9
	for <grub-devel@gnu.org>; Sun, 21 Feb 2010 02:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=gk7nMRJdzzk1KFNdnmBYl2o1fxcuGaz18tTgbo2JsCg=;
	b=pmGxG/aHV36B/o5GbyorDjAM4efY+cvbCb/eGlt/gbbj2u2mvTmzBNFXbJgOCGnYbk
	RoVNyxyqqvF1eBT7Me56DNxmakun7dGjp00ieHmTxwRglOm7LZ4N2CyzVIwTw8Ee/5wv
	a9u2Sk1siYZWh1VkJx2AaGs5dI9Xx7L0guSbI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=OKp54G3aY5nBTwWT/KU69oqE4Eb3PnaY557pIMo1wsjcCiP8vwWoYfM96uMPpldiIy
	4zKB1pGyMgzOa8jRC9oRNAyeq+5tw2xb32RUa9w+ONnoR1InHu6rt4pTAEB2NgWyKx0p
	IjwGODWZQ0svA0zcd8Z0CZn3APZacawBl3jo0=
MIME-Version: 1.0
Received: by 10.103.80.31 with SMTP id h31mr3067097mul.8.1266746457169; Sun, 
	21 Feb 2010 02:00:57 -0800 (PST)
Date: Sun, 21 Feb 2010 11:00:57 +0100
Message-ID: <fecbf8581002210200pe0a4d81n4751042bfc1cf90d@mail.gmail.com>
From: Robo L <robo.om1ld@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0016e65b624899a1ee0480196403
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Lead-up message 'Welcome to GRUB!' inverted text printed lowlevel
	via BIOS ?!?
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
X-List-Received-Date: Sun, 21 Feb 2010 10:01:03 -0000

--0016e65b624899a1ee0480196403
Content-Type: text/plain; charset=ISO-8859-1

Hi all,

Firstly I would like to thank everyone for the reply and Your time.

I would like to clarify the issue.
First I need to hide the very first Welcom message because I need to hide
GRUB for other users of MS Windows on my PC. I need it only for myself.
Richard: redirection is not good idea for me, becouse II need classical
console. I wrote a module with hidden password (secret process - no response
on console - silent) If match then redirect to boot linux. The nature of the
process is that another user on my PC not venture a guess that there is a
GRUB and secound linux OS!

As a second I would like to understand how it works with the printing,
because I spent much time reversed analysis and still I can not understand
who, where and when print the first inverted message "Welcome to GRUB!".

Who, where and how much bothers me more than the original problem.

btw: for test I remove all Welcome message from binary (search for full
disk, MBR too) files and message is still printing :-)

Robo
-- 
-----------------------------------------
E=mc2

--0016e65b624899a1ee0480196403
Content-Type: text/html; charset=ISO-8859-1

<br clear="all">Hi all,<br>
<br>
Firstly I would like to thank everyone for the reply and Your time.<br>
<br>
I would like to clarify the issue.<br>
First I need to hide the very first Welcom message because I need to
hide GRUB for other users of MS Windows on my PC. I need it only for
myself. Richard: redirection is not good idea for me, becouse II need classical console. I wrote a
module with hidden password (secret process - no response on console -
silent) If match then redirect to boot linux. The nature of the process
is that another user on my PC not venture a guess that there is a GRUB and secound linux OS!<br>
<br>
As a second I would like to understand how it works with the printing,
because I spent much time reversed analysis and still I can not
understand who, where and when print the first inverted message
&quot;Welcome to GRUB!&quot;.<br>
<br>
Who, where and how much bothers me more than the original problem.<br>
<br>
btw: for test I remove all Welcome message from binary (search for full disk, MBR too) files and message is still printing :-)<br>
<br>
Robo<br>-- <br>-----------------------------------------<br>E=mc2<br>

--0016e65b624899a1ee0480196403--


