Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UiSju-0001CI-Ih
	for mharc-grub-devel@gnu.org; Fri, 31 May 2013 13:03:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47746)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1UiSjs-0001Bl-3o
	for grub-devel@gnu.org; Fri, 31 May 2013 13:03:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1UiSjq-0007Xj-KC
	for grub-devel@gnu.org; Fri, 31 May 2013 13:03:40 -0400
Received: from mail-qc0-x22c.google.com ([2607:f8b0:400d:c01::22c]:35718)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1UiSjq-0007XZ-Gs
	for grub-devel@gnu.org; Fri, 31 May 2013 13:03:38 -0400
Received: by mail-qc0-f172.google.com with SMTP id z1so955565qcx.17
	for <grub-devel@gnu.org>; Fri, 31 May 2013 10:03:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=yEz7z5PFJTWksVe/lDcJOdvN4nbej3AgsJgRmGEC1og=;
	b=NDmxwKElNTP7sgPTX3kzQKlUh2I6Pk45hPfkJW47hcuE94Q9xT71TU/KHaNtYzJ9jR
	NXCasd24m98N9ARFMYYhbY9Y4xYj7rzVD5P2zqCerEWHiN08HIQGDnMoajnbD0uaBPFL
	f8+sb8/GDOFlS2z2WaCyLynTf1Ocn2+ppyECR5uA5TPyIQtJE4nW7ciOfdOztYSZ+7Ua
	zY8noUnp2A/s0X7aK27J0a8jmoebnIp7jDuk/cjYTAn4V4Ib7+bEyGCR2dmlAlxcYA0k
	gRg8uP2bPkdNGruKi26c/5PSweMnK6g887cYwctjgGomUspbTtNEjAWN3h5873ic5jGO
	yDSQ==
X-Received: by 10.229.144.14 with SMTP id x14mr3850942qcu.36.1370019817460;
	Fri, 31 May 2013 10:03:37 -0700 (PDT)
Received: from [192.168.0.75] (cpe-70-123-200-41.satx.res.rr.com.
	[70.123.200.41])
	by mx.google.com with ESMTPSA id t3sm14001328qeg.6.2013.05.31.10.03.35
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 31 May 2013 10:03:36 -0700 (PDT)
Message-ID: <51A8D7E6.8030501@gmail.com>
Date: Fri, 31 May 2013 12:03:34 -0500
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:13.0) Gecko/20120628 Firefox/13.0.1 SeaMonkey/2.10.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Support for UEFI ESP in os-prober
References: <1348931070.2008.14.camel@opensuse.site>
	<CAEaD8JPoYzrKdG1uw6pfV_iFeeLEAvK7bbAqXCJiEv6UyikyYQ@mail.gmail.com>
	<20130531184843.235759e8@opensuse.site>
	<51A8CC08.8060303@gmail.com>
In-Reply-To: <51A8CC08.8060303@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22c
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
X-List-Received-Date: Fri, 31 May 2013 17:03:41 -0000

Vladimir 'φ-coder/phcoder' Serbinenko wrote:

> I must say I'm generally disappointed with os-prober and have
> ideas to move away from it. I'll start another topic for it.

I agree.  I would prefer adding an include command so grub.cfg could 
just do something like:

include /boot/grub/grub.d/*.cfg

and have an install procedure drop in one or more menu items instead of 
every os install or update rewriting the entire grub.cfg every time.

   -- Bruce Dubbs
      linuxfromscratch.org

