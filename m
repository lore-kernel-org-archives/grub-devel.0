Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S1hIl-0001HU-Cw
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2012 11:50:23 -0500
Received: from eggs.gnu.org ([208.118.235.92]:34577)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1S1hIg-0001An-Md
	for grub-devel@gnu.org; Sun, 26 Feb 2012 11:50:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1S1hIf-0005fF-En
	for grub-devel@gnu.org; Sun, 26 Feb 2012 11:50:18 -0500
Received: from mail-yw0-f41.google.com ([209.85.213.41]:61161)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1S1hIf-0005f1-9t
	for grub-devel@gnu.org; Sun, 26 Feb 2012 11:50:17 -0500
Received: by yhr47 with SMTP id 47so108yhr.0
	for <grub-devel@gnu.org>; Sun, 26 Feb 2012 08:50:15 -0800 (PST)
Received-SPF: pass (google.com: domain of bruce.dubbs@gmail.com designates
	10.236.174.106 as permitted sender) client-ip=10.236.174.106; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of bruce.dubbs@gmail.com
	designates 10.236.174.106 as permitted sender)
	smtp.mail=bruce.dubbs@gmail.com;
	dkim=pass header.i=bruce.dubbs@gmail.com
Received: from mr.google.com ([10.236.174.106])
	by 10.236.174.106 with SMTP id w70mr16295441yhl.68.1330275014005
	(num_hops = 1); Sun, 26 Feb 2012 08:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=C1QAsI0DI7706Ds5srlafhPeK+QOMkH0Y1ab7hWOdHc=;
	b=To6DN5fn98vXGHUN/YV+DqkI8tygvhaYTq4AGx/fHTKHwESLIgL6rpWWl/Atkr8sKg
	MUjijfZiSoxs22VKFtDiS6DI9Uzsf98ldTBCQCVpVd0tvF3nfJSh14wcv3kQwI+4wI8M
	Q7NH3bKVSC4n7+C6YbE5lknMmLrfUEJf+Z6/Q=
Received: by 10.236.174.106 with SMTP id w70mr12164034yhl.68.1330275013933;
	Sun, 26 Feb 2012 08:50:13 -0800 (PST)
Received: from [192.168.0.75] (cpe-67-11-147-202.satx.res.rr.com.
	[67.11.147.202])
	by mx.google.com with ESMTPS id b4sm18655237anb.22.2012.02.26.08.50.11
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 26 Feb 2012 08:50:11 -0800 (PST)
Message-ID: <4F4A62C2.9070500@gmail.com>
Date: Sun, 26 Feb 2012 10:50:10 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: The submenu command shows a text-based menu when using a GFX
	theme.
References: <1329961829.75149.YahooMailNeo@web113502.mail.gq1.yahoo.com>	<4F45CD9F.7020408@gmail.com>	<1330046651.95459.YahooMailNeo@web113503.mail.gq1.yahoo.com>	<4F473FE2.7050301@gmail.com>	<1330123849.11966.YahooMailNeo@web113501.mail.gq1.yahoo.com>	<4F48174D.90800@gmail.com>	<1330222728.2745.YahooMailNeo@web113509.mail.gq1.yahoo.com>	<4F49FAF2.3030303@gmail.com>
	<1330273259.58740.YahooMailNeo@web113512.mail.gq1.yahoo.com>
In-Reply-To: <1330273259.58740.YahooMailNeo@web113512.mail.gq1.yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.213.41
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
X-List-Received-Date: Sun, 26 Feb 2012 16:50:19 -0000

Towheed Mohammed wrote:
> I have tested this on separate distros, including but not limited to:
> ArchLinux, Debian (and Debian-based distros), Slackware, Fedora,
> VectorLinux and openSUSE (some others I can't recall ATM), all with
> and without separate /boot partitions and all with GRUB 1.99
> installed..  Actually, my demo theme is located in /usr/share/grub
> and not in /boot/grub.  As it is, the fully qualified filename works
> as intended.  Placing the themes in /usr/share/grub removes the
> incompatibility of having a separate /boot partition and also removes
> any incompatibility from  some distro that use /boot/grub2 instead of
> /boot/grub.
> 
> If the unreliability is because of separate /boot partitions and/or
> other distros using /boot/grub2 instead of /boot/grub then please
> consider placing themes in /usr/share/grub instead of /boot/grub.
> This removes the unreliability and ensures the theme will display
> properly across all distros and all partitioning schemes.
> 
> I don't think users should place files in /boot/grub.  Files there
> should only be those necessary for the bootloader to function
> properly.  Although it's a protected directory, it's all to easy for
> 'inexperienced' users to simply 'su' and delete critical files
> (unintentionally while working on themes) thus preventing their
> system from booting.
> 
> Please keep this feature and consider placing themes in
> /usr/share/grub.

This is not a good suggestion.  I have several instances of /usr/share 
on my system in different root filesystem partitions.  Which one would 
grub use?  All the files for the boot process need to be in a single 
partition.

/boot/grub2 is a distro specific issue and distros that use it need to 
maintain it.

   -- Bruce

