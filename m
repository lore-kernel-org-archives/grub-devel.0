Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVerl-0002ud-Q4
	for mharc-grub-devel@gnu.org; Thu, 03 Apr 2014 06:27:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40937)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1WVere-0002ty-Jc
	for grub-devel@gnu.org; Thu, 03 Apr 2014 06:27:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1WVerY-0002Q8-Vo
	for grub-devel@gnu.org; Thu, 03 Apr 2014 06:27:18 -0400
Received: from mail-oa0-x233.google.com ([2607:f8b0:4003:c02::233]:61632)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1WVerY-0002Q2-OV
	for grub-devel@gnu.org; Thu, 03 Apr 2014 06:27:12 -0400
Received: by mail-oa0-f51.google.com with SMTP id i4so1735284oah.10
	for <grub-devel@gnu.org>; Thu, 03 Apr 2014 03:27:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=sender:date:from:to:cc:subject:message-id:references:mime-version
	:content-type:content-disposition:in-reply-to:user-agent;
	bh=EN6VjRtaHc9RWY/ikZMiJm7/5rn9FQ7+Ey9GHeHHXGo=;
	b=xS0FSxoIHkDkG/S1afNyG59XWs9DyTSp7FC6XrTK83psar39mcOiP1yhCioplwiYr2
	c6/B1PsiYXqwMmD5ALMLuP/U771w0fxEKnEX0pH94DIkfaaAe1FS6GhpWkavFoFdh4VZ
	VYvRwin1lK/Q3hJ8pj6UsaqjYjPbB3luUgDrvhDB4xOXxHKMhY3Qb4zXsz9o0HhBozpi
	DpD6k2vHIJJd8IaI3UDPKmHvhSWhKwW+SHkTHQcTy3a7jRoOEibne0P4DBVbmTFXGbxK
	4VUXlqHoStewf2WkSlAKXm3t4UdApwAmdzhrt4ZLVYvX3GB5yDV9gdpD40P5Eyjj2xDK
	JGhw==
X-Received: by 10.60.160.201 with SMTP id xm9mr2117500oeb.50.1396520831742;
	Thu, 03 Apr 2014 03:27:11 -0700 (PDT)
Received: from linux-dsax.tai.apac.novell.com ([130.57.30.250])
	by mx.google.com with ESMTPSA id gm2sm8359861obb.3.2014.04.03.03.27.08
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Thu, 03 Apr 2014 03:27:10 -0700 (PDT)
Sender: =?UTF-8?B?5by15paH6I+v?= <mchang.novell@gmail.com>
Date: Thu, 3 Apr 2014 18:23:36 +0800
From: Michael Chang <mchang@suse.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: Re: pvgrub2 and old grub menu.lst
Message-ID: <20140403102336.GA6832@linux-dsax.tai.apac.novell.com>
References: <20140401074548.GB28903@linux-dsax.tai.apac.novell.com>
	<20140401200644.0fecf331@opensuse.site>
	<20140402084330.GA6303@linux-dsax.tai.apac.novell.com>
	<CAA91j0U3P+EO0ihHTWdMyO9=rG3AEgCBWDLs74V7-u0eFFsHag@mail.gmail.com>
	<20140402201314.11f396b2@opensuse.site>
	<20140403065002.GA12346@linux-dsax.tai.apac.novell.com>
	<CAA91j0UTxHcZH_vy=8W2ZNX_29syz9EhGxc=-E9ZhN98ZpuxXg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAA91j0UTxHcZH_vy=8W2ZNX_29syz9EhGxc=-E9ZhN98ZpuxXg@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::233
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Thu, 03 Apr 2014 10:27:24 -0000

On Thu, Apr 03, 2014 at 12:25:19PM +0400, Andrey Borzenkov wrote:
> On Thu, Apr 3, 2014 at 10:50 AM, Michael Chang <mchang@suse.com> wrote:
> >
> > I also setup two disks for testing, and set root=hdX,Y to list the
> > file in repective disk correct. Then swapping the disk order in xen
> > config and again the result is correct.
> >
> 
> Did you compare disk order in pv-grub and grub2?

No.
If you think it necessay I can test. But from the user experience I
didn't feel anything wrong so far.

Thanks,
Michael

