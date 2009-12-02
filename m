Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NFl5s-0007Dz-UM
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2009 04:01:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NFl5q-0007CF-RS
	for grub-devel@gnu.org; Wed, 02 Dec 2009 04:01:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NFl5m-000792-6v
	for grub-devel@gnu.org; Wed, 02 Dec 2009 04:01:50 -0500
Received: from [199.232.76.173] (port=54034 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NFl5m-00078v-22
	for grub-devel@gnu.org; Wed, 02 Dec 2009 04:01:46 -0500
Received: from mail-ew0-f224.google.com ([209.85.219.224]:44713)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richih.mailinglist@gmail.com>) id 1NFl5l-0004vO-JJ
	for grub-devel@gnu.org; Wed, 02 Dec 2009 04:01:45 -0500
Received: by ewy24 with SMTP id 24so6329256ewy.26
	for <grub-devel@gnu.org>; Wed, 02 Dec 2009 01:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=jrmyydwDvpuwetDQU3k+mN3WNwRCAzARlGYEn2Ps2zw=;
	b=nDozGgJDYVlH7bGxXtgDE4OozUu1wgj5QZXQi+ndaTTLZrRkmXHlef2fyylV6JKKWM
	cMlFo8x67YJ+KYzGFfDZHRWBkUqHDP0CWjUfYazYlreLzqM4dk05oASstrz+zmNz54gu
	RI7pJjZUryex+Mb9J5UdlB6OJcHu27vhbCZUk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OWoICz9kWVm0/prjPfc5qnigXLYBTGUoFSFAbg5wtZookMMRuawdLTQsh88YPoieKX
	34cwgo9VzrSb0Zt4bUnIMlETv2jilpPVW2TRAfQcddAurjcO0Ef3uU0rd2m8F0DhUi4m
	sR2IogGzuPY2aM2hklqSEVnGuQeJU4/AZ6H44=
MIME-Version: 1.0
Received: by 10.213.107.17 with SMTP id z17mr7456150ebo.10.1259744504370; Wed, 
	02 Dec 2009 01:01:44 -0800 (PST)
In-Reply-To: <20091202084721.GJ6439@riva.ucam.org>
References: <2d460de70912011836maee8ab8m58b4c626e6240eb5@mail.gmail.com>
	<20091202084721.GJ6439@riva.ucam.org>
Date: Wed, 2 Dec 2009 10:01:44 +0100
Message-ID: <2d460de70912020101l26498693k2e7b8a8e94821cd1@mail.gmail.com>
From: Richard Hartmann <richih.mailinglist@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fixed some typos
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
X-List-Received-Date: Wed, 02 Dec 2009 09:01:51 -0000

On Wed, Dec 2, 2009 at 09:47, Colin Watson <cjwatson@ubuntu.com> wrote:

> Thanks for your patch. However, it appears to be against GRUB Legacy,
> which no longer has an upstream maintainer. The same typos aren't
> present in GRUB 2.

Correct, GRUB 2 is fine.

Personally, I think it's worth committing to legacy because _if_, for
whatever reason, there is another release, it will help a tiny bit. If not,
no harm is done and no one needs to care.


Richard


