Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OjanB-0002MG-C7
	for mharc-grub-devel@gnu.org; Thu, 12 Aug 2010 12:38:09 -0400
Received: from [140.186.70.92] (port=53780 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ojan7-0002Ln-47
	for grub-devel@gnu.org; Thu, 12 Aug 2010 12:38:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Ojan5-00082H-Mt
	for grub-devel@gnu.org; Thu, 12 Aug 2010 12:38:04 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:65265)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1Ojan5-000826-Ib
	for grub-devel@gnu.org; Thu, 12 Aug 2010 12:38:03 -0400
Received: by ewy28 with SMTP id 28so843153ewy.0
	for <grub-devel@gnu.org>; Thu, 12 Aug 2010 09:38:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	bh=dmvtgxL+NykBSprBukl2N6ukVQuJ1HrfLDS2YB5kr/0=;
	b=TpkX6yg53QG/g3+o9p6ETDNujBQxKYAfQ7VF+ENa+JYxxe9nzLAFJcT6QfjOmgl7ku
	1S3NRYnsaL+2Kxx1enCrsKdtNuldfPEz8qXU49K7dYlWTKZIXF9tbk1wF+yt3qg1hnZZ
	5qzvNUhQRwqsvWVzt8hEAb6eatrsOcaOiY8IU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=RJWGIYgxJ1uWHd2hEJn2HCJ1rnphrWb7BtiN/h3uDaK5vQIvHJ/tWbzmKZ0zaZLgWn
	dWifMvvwsjhictlaWLJ/EdBzbKnP4YhNGEnUmWtPrMvoQod4UxgcjkvHhgcff5fRfJqz
	Wzbx6NrlFx1bxFb2/XasaeOc1RXedrOeAgc/g=
MIME-Version: 1.0
Received: by 10.216.188.81 with SMTP id z59mr129135wem.106.1281631080473; Thu,
	12 Aug 2010 09:38:00 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.216.181.4 with HTTP; Thu, 12 Aug 2010 09:38:00 -0700 (PDT)
In-Reply-To: <alpine.DEB.2.00.1008101054280.2956@brickies>
References: <alpine.DEB.2.00.1008101054280.2956@brickies>
Date: Thu, 12 Aug 2010 18:38:00 +0200
X-Google-Sender-Auth: PQvazisAdF9nmujo_yDIfEpI0VA
Message-ID: <AANLkTinbYhVHc4b4GzzY_7fGdvg9vHDfjYTa=XW8_pFQ@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] add grub-mbchk utility to grub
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
X-List-Received-Date: Thu, 12 Aug 2010 16:38:06 -0000

2010/8/10, Scott Moser <scott.moser@canonical.com>:
> Hi all,
>    I've been playing around with multiboot images, and found grub 0.97's
> 'mbchk' to be very useful.  Its really nice from a shell script or other
> to easily answer "is this file a multiboot image?".
>
>    The attached patch basically copies mbchk.c from grub-0.97 to current
> bzr with minimal changes.
>    Is that something that could be carried in grub2 ?

I think it would make more sense in multiboot itself (multiboot package
doesn't just include documentation, there's also sample C code and
such).

