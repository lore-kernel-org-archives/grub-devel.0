Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WVcxg-00086B-19
	for mharc-grub-devel@gnu.org; Thu, 03 Apr 2014 04:25:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39340)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVcxe-00080c-2a
	for grub-devel@gnu.org; Thu, 03 Apr 2014 04:25:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVcxc-00025m-EO
	for grub-devel@gnu.org; Thu, 03 Apr 2014 04:25:22 -0400
Received: from mail-wi0-x22b.google.com ([2a00:1450:400c:c05::22b]:44395)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WVcxc-00025Y-8H
	for grub-devel@gnu.org; Thu, 03 Apr 2014 04:25:20 -0400
Received: by mail-wi0-f171.google.com with SMTP id q5so8623281wiv.4
	for <grub-devel@gnu.org>; Thu, 03 Apr 2014 01:25:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=GqqC8AeeHBtzVM8GEQ8V8ZudRvHOIX8jEoqi3ziGjaA=;
	b=n5kI3Kr7MIj1kc1tRTz8OanO01qmmxjDq+fQkyc5P/f8i3Y3BQg8CqCWS7wi/YGHTu
	GtUvS22/uZeqZTZUCGDu7ZUMCu0XcR44AgxXOK7xBEgW7oxn6osFzleO6nC9k6FvrtLL
	JZhrHIUaCzYqCNanIAZ8Xn9E67D1K94FDI0Kv0Zyl89Kgz4Pfuj5sAGI2jUNSZHzJBwl
	yXVmxpksAhHloxmOSmF/Hkihi6ZfpBSgZQzW0Nu25QjMak4gu6mfwwr/2LzPiHJZGZB7
	tsHeQg71jy6OL4n9a0QpmUoxrPctiejju30NbjprY93Rs0O+LFZEvilHr2vKuBHzdGYz
	WoeQ==
MIME-Version: 1.0
X-Received: by 10.194.242.4 with SMTP id wm4mr7877725wjc.88.1396513519449;
	Thu, 03 Apr 2014 01:25:19 -0700 (PDT)
Received: by 10.216.253.135 with HTTP; Thu, 3 Apr 2014 01:25:19 -0700 (PDT)
In-Reply-To: <20140403065002.GA12346@linux-dsax.tai.apac.novell.com>
References: <20140401074548.GB28903@linux-dsax.tai.apac.novell.com>
	<20140401200644.0fecf331@opensuse.site>
	<20140402084330.GA6303@linux-dsax.tai.apac.novell.com>
	<CAA91j0U3P+EO0ihHTWdMyO9=rG3AEgCBWDLs74V7-u0eFFsHag@mail.gmail.com>
	<20140402201314.11f396b2@opensuse.site>
	<20140403065002.GA12346@linux-dsax.tai.apac.novell.com>
Date: Thu, 3 Apr 2014 12:25:19 +0400
Message-ID: <CAA91j0UTxHcZH_vy=8W2ZNX_29syz9EhGxc=-E9ZhN98ZpuxXg@mail.gmail.com>
Subject: Re: pvgrub2 and old grub menu.lst
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22b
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
X-List-Received-Date: Thu, 03 Apr 2014 08:25:23 -0000

On Thu, Apr 3, 2014 at 10:50 AM, Michael Chang <mchang@suse.com> wrote:
>
> I also setup two disks for testing, and set root=hdX,Y to list the
> file in repective disk correct. Then swapping the disk order in xen
> config and again the result is correct.
>

Did you compare disk order in pv-grub and grub2?

