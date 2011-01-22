Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pgd6X-0006wR-HO
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2011 08:02:09 -0500
Received: from [140.186.70.92] (port=52047 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pgd6W-0006vs-5R
	for grub-devel@gnu.org; Sat, 22 Jan 2011 08:02:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1Pgd6V-00037L-DW
	for grub-devel@gnu.org; Sat, 22 Jan 2011 08:02:08 -0500
Received: from mail-iy0-f169.google.com ([209.85.210.169]:58810)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alberich2k5@gmail.com>) id 1Pgd6V-000379-AT
	for grub-devel@gnu.org; Sat, 22 Jan 2011 08:02:07 -0500
Received: by iyj17 with SMTP id 17so3057122iyj.0
	for <grub-devel@gnu.org>; Sat, 22 Jan 2011 05:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=y53qqO/M8FwLzxJW/ZqGxoKSeYAnZuEJduiE7oZB6xA=;
	b=T0yzGnF00eHMBkPIsyy5Chr2PSiIpXr7JkhwW6Iq9nwfyhM4zpS7y8UX+aFbIw0W+1
	nf01g4ePvupulfLtKJT2mFNacLy9pULmQSDiCsutlDxkoOjVn2MDGTY8ApN35t0tNqG1
	efAhKG0hby3p6v35ygrASDbes5dsQ06R73ri8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=PoDaqQiXlHD5r0FtKzPks4IPWxo2BqqP2zzM3uciQTRZf+zgDayGqJ1OXjeoG5T6ky
	YrAjopP+bDgI9KFPm7hAWiaEGJ9J2ezfaXTmlPu/a3BBcjJdyuUuCbCJ6nzLlnXIqRx5
	o9+wbNqRvkBoqxrb5pRCSe1KD4a/ysfQaXoEo=
MIME-Version: 1.0
Received: by 10.231.173.67 with SMTP id o3mr2203498ibz.29.1295701326074; Sat,
	22 Jan 2011 05:02:06 -0800 (PST)
Received: by 10.231.35.129 with HTTP; Sat, 22 Jan 2011 05:02:06 -0800 (PST)
Date: Sat, 22 Jan 2011 14:02:06 +0100
Message-ID: <AANLkTi=tHKUM6UMU6-u9CsjSrpOgJ-f_MU_OZJHwGmsz@mail.gmail.com>
From: Alberich de megres <alberich2k5@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: graphic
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
X-List-Received-Date: Sat, 22 Jan 2011 13:02:09 -0000

Hi list!

We are working on some boot cd.
We searched throught the wiki, and also on google.

The doutb we have is how to change grub menu layout. The idea is to
have something like ubuntu boot cd menu.
Checking on the grub menu source code I saw a module called gfxmenu
which I cannot found on the grub compiled sources (v1.98).

Can any one point some light? is it posible to have something like that?
thanks!!!

