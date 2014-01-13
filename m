Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W2bqP-0006fQ-Qs
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2014 02:21:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49996)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1W2bqM-0006eC-6J
	for grub-devel@gnu.org; Mon, 13 Jan 2014 02:21:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1W2bqK-0007V5-W4
	for grub-devel@gnu.org; Mon, 13 Jan 2014 02:21:54 -0500
Received: from mail-pb0-x231.google.com ([2607:f8b0:400e:c01::231]:36635)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregg.drwho8@gmail.com>) id 1W2bqK-0007Us-NW
	for grub-devel@gnu.org; Mon, 13 Jan 2014 02:21:52 -0500
Received: by mail-pb0-f49.google.com with SMTP id jt11so6866080pbb.8
	for <grub-devel@gnu.org>; Sun, 12 Jan 2014 23:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=pFqdoPtRCxqXYu1mb05ZqfYyhQJYN7QF0+fw1ipwito=;
	b=D7PLSOZWnh6g/AGtGhZh+kduHFtYFxCA+RC/UppstLlY+joP3Lb8e/vn6TTUlc0qkh
	67cblXBn/GiV/3BQAs8gZZIVBsL2BDZHINdFZp0D8YKlCNB4++r86DNvtwFYD9BVpFUK
	BTGEafl3QJV3+pF4LEVvm3OqbNu9H8YLb92tHEQhCXHHSfD+/yZc8y3XHsitUz+xpYTn
	iZwSxmsDNWCshkwaSBPWl7cPPxis/n3Ur+UDL1dSGmwMPFV2g3gEbUShuArQB4Ix3mpf
	3FPKWndCHKWMgLzg6IoHYeUPIOma/x6P1C2rTZxWlh+f3bCoNd/zNYkjbPdgF8iFzP6z
	XyIA==
MIME-Version: 1.0
X-Received: by 10.69.0.39 with SMTP id av7mr27816990pbd.4.1389597711373; Sun,
	12 Jan 2014 23:21:51 -0800 (PST)
Received: by 10.69.19.161 with HTTP; Sun, 12 Jan 2014 23:21:51 -0800 (PST)
In-Reply-To: <EAEC0BCD44614F499E7CCE37C3B71F11372F537498@BLRX7MCDC202.AMER.DELL.COM>
References: <EAEC0BCD44614F499E7CCE37C3B71F11372F537498@BLRX7MCDC202.AMER.DELL.COM>
Date: Mon, 13 Jan 2014 02:21:51 -0500
Message-ID: <CAC5iaNHFozFWuEiBD3_mENcAUf=KPHjuSX2OaROTvfQAd6atMw@mail.gmail.com>
Subject: Re: problem on installion grub on 1TB of partition
From: Gregg Levine <gregg.drwho8@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c01::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 13 Jan 2014 07:21:55 -0000

Hello!
Probably because GRUB 0.97 is too old, Its from the period of time
when drives were much smaller.

 And as it happens we normally discuss problems with the later
releases of GRUB2.

Also not enough information. What distribution are you trying this on,
and what hardware platform is this being tried on.

Also please configure your mailer to send out your messages in
plaintext mode. The displayed form is frowned upon here.
-----
Gregg C Levine gregg.drwho8@gmail.com
"This signature fought the Time Wars, time and again."


On Mon, Jan 13, 2014 at 1:26 AM,  <Parmeshwr_Prasad@dell.com> wrote:
> Dell - Internal Use - Confidential
>
> Hi All,
>
>
>
> Is there any limitation on disk size of more than 1TB.
>
> Grub .97 getting failed on these king of disk partition.
>
>
>
> Regards
>
> Param
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

