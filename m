Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Or2NG-0005PC-SP
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2010 01:30:10 -0400
Received: from [140.186.70.92] (port=54833 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Or2NC-0005No-L7
	for grub-devel@gnu.org; Thu, 02 Sep 2010 01:30:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <metatechbe@gmail.com>) id 1Or2NB-00047K-HD
	for grub-devel@gnu.org; Thu, 02 Sep 2010 01:30:06 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:39859)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <metatechbe@gmail.com>) id 1Or2NB-00047D-EO
	for grub-devel@gnu.org; Thu, 02 Sep 2010 01:30:05 -0400
Received: by iwn33 with SMTP id 33so197550iwn.0
	for <grub-devel@gnu.org>; Wed, 01 Sep 2010 22:30:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=JfWlXnPUtAjvTtVYo0ulNrFKWVU8dShWmnkiYlaEyQ4=;
	b=AxCtf9EGhydFo1DFnujQdVK5EQHQR0kj1MD8BpSx00wOrkEO4gxMW9lVHbolMaLpYb
	W1vW72JM4Hh+mKil3JPCm5LQ4GwaM2HCn7/IlfkJAAPen4LR9ZLu3rOBuN/n6Wv5ZuG7
	scsZxPCLXMb2/RsCFeH39k/fVSiiGJic7vRYk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=LLrBZLGoooYntz3RTz63gtbbOmohuLr7UuqGlvukejxfSrG0EzS5Lmi/BRnGgTuhaq
	h5JX/YMeEAWcmf0+X/yvWjmfoNmrdCz0TBtfNmTanMkRACm8wGMJP0YyXgLORqy3ds61
	eAqC9/T+OsIqb98FQjACbEfSVaWFx2thmxgzc=
Received: by 10.231.168.21 with SMTP id s21mr9840501iby.123.1283405404106;
	Wed, 01 Sep 2010 22:30:04 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.231.170.83 with HTTP; Wed, 1 Sep 2010 22:29:34 -0700 (PDT)
From: meta tech <metatechbe@gmail.com>
Date: Thu, 2 Sep 2010 07:29:34 +0200
Message-ID: <AANLkTi=7y2O9JFpNzXVp3tkP9q_jszmefRN1cNk+5EW+@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Reverse video highlighting oddity under grub EFI 64-bit
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 02 Sep 2010 05:30:08 -0000

Hi,

I compiled grub2 from bzr for EFI 64-bit and installed it.
The command line mode works normally, but the menu selection has some
graphical oddity.
When a line is selected, its characters should normally be video reversed.
However, instead of that, each normal letter is replaced by two dark
grey solid character boxes (each has the size of the character box of
a single character).
Each space character is replaced by a middle grey solid character box
(the colour is correct for the video reversed mode).
When moving up one entry, the entry that becomes unselected stays with
the dark grey solid boxes and is not redisplayed in non-video reverse
mode.
When moving down one entry, the entry that becomes unselected comes
back to the normal non-video reverse mode.

Apart from the visual problem, the menu entries work fine.
I installed grub in a separate directory using the instructions on
http://grub.enbug.org/TestingOnMacbook
Version 1.98 has not the problem.

I hope you can visualise my explanation.
If you wish more information, do not hesitate to ask.

Regards,

metatech

