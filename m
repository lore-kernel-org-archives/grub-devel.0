Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NjHue-0001Kd-2m
	for mharc-grub-devel@gnu.org; Sun, 21 Feb 2010 14:56:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NjHuc-0001KA-Fy
	for grub-devel@gnu.org; Sun, 21 Feb 2010 14:56:18 -0500
Received: from [140.186.70.92] (port=54325 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NjHub-0001JY-Cq
	for grub-devel@gnu.org; Sun, 21 Feb 2010 14:56:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <robo.om1ld@gmail.com>) id 1NjHua-0003Yc-U2
	for grub-devel@gnu.org; Sun, 21 Feb 2010 14:56:17 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:59235)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <robo.om1ld@gmail.com>) id 1NjHua-0003YM-D7
	for grub-devel@gnu.org; Sun, 21 Feb 2010 14:56:16 -0500
Received: by fxm5 with SMTP id 5so1829284fxm.9
	for <grub-devel@gnu.org>; Sun, 21 Feb 2010 11:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=p1HPxj0hh/m9256NbXwHnsPwq8xMWsy22yIU9TtChhA=;
	b=lwRrSboHhQmBPhh813LMHQ7e58uo4h0VX3Fdzit/uEOCFDpN74K0GV54YCwPaHyjvw
	clQ1PhX5Rf15hnjXEQz+AEezH+rS4KxoTIALV7mbPwSLFw62JMNbHmV55SZc+U0lThSJ
	WL/31YLbR8k5uFRPKrY3NCeAVJG7fFGqJoQAY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=SfWN8T4/hLnOOw3uPAh8A4yNN2eZXwkV3Fahx/X+I4BL8jkVGzBbjCZVgUWnGuU2Nh
	3ozAEaUQ1ilFQ1R+iUvmS6iDva4245YMAjVab7E7PlXPAQ9kITlPcpSJ6spfQWv81nT4
	jAzlWm6G4Tgmjnx8rF1LeGqOqvzk4OQInm4fw=
MIME-Version: 1.0
Received: by 10.102.17.28 with SMTP id 28mr10083080muq.120.1266782175340; Sun, 
	21 Feb 2010 11:56:15 -0800 (PST)
In-Reply-To: <fecbf8581002210200pe0a4d81n4751042bfc1cf90d@mail.gmail.com>
References: <fecbf8581002210200pe0a4d81n4751042bfc1cf90d@mail.gmail.com>
Date: Sun, 21 Feb 2010 20:56:15 +0100
Message-ID: <fecbf8581002211156q18e706b0u89edaab760ccb4f4@mail.gmail.com>
From: Robo L <robo.om1ld@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=00163646b99a91a7bf048021b5c5
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Lead-up message 'Welcome to GRUB!' inverted text printed
	lowlevel via BIOS ?!?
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
X-List-Received-Date: Sun, 21 Feb 2010 19:56:18 -0000

--00163646b99a91a7bf048021b5c5
Content-Type: text/plain; charset=ISO-8859-1

Hi Colins,

I found this function and make comment long ago
After compilations welcome text not exist in binaries and GRUB still printed
Welcome.
Must be other function. I search in asm code, but still unsuccessfully.

Rebuild or reedit binaries is like a last kick of dead :-)

btw: This function do not print Inverted.

Robo

--00163646b99a91a7bf048021b5c5
Content-Type: text/html; charset=ISO-8859-2
Content-Transfer-Encoding: quoted-printable

<span><span title=3D"Hi Colins,">Hi Colins,<br><br></span><span title=3D"tu=
to funkciu som nasiel a spravil komentova=BB uz d=E1vno">I found this funct=
ion and make comment long ago<br></span><span title=3D"V binarke po kompilo=
vani neexistuje.">After compilations welcome text not exist in binaries and=
 GRUB still printed Welcome. <br>

</span><span title=3D"This function do not print inverted"></span></span><s=
pan><span title=3D"It is wrong way."></span></span>Must be other function. =
I search in asm code, but still unsuccessfully.<br clear=3D"all">
<br>Rebuild or reedit binaries is like a <span id=3D"result_box" class=3D"s=
hort_text"><span title=3D"posledn=FD kopanec mrtveho">last kick of dead :-)=
</span></span><br><br><span><span title=3D"This function do not print inver=
ted">btw: This function do not print Inverted.<br>
</span><span title=3D"It is wrong way."></span></span><br>Robo<br>

--00163646b99a91a7bf048021b5c5--


