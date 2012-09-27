Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1THFf1-0007WT-Vw
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2012 11:05:55 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53986)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1THFeq-000784-LM
	for grub-devel@gnu.org; Thu, 27 Sep 2012 11:05:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1THFel-0006m1-Sn
	for grub-devel@gnu.org; Thu, 27 Sep 2012 11:05:44 -0400
Received: from mail-bk0-f41.google.com ([209.85.214.41]:52542)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1THFel-0006lh-M5
	for grub-devel@gnu.org; Thu, 27 Sep 2012 11:05:39 -0400
Received: by bkcjm1 with SMTP id jm1so1928844bkc.0
	for <grub-devel@gnu.org>; Thu, 27 Sep 2012 08:05:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:subject:from:to:date:in-reply-to:references:content-type
	:x-mailer:mime-version:content-transfer-encoding;
	bh=lxvCT0r2LfepnR+N71httLzfEnA3RhTbW5+D2pqxw3Q=;
	b=EIJcyOA7nETp7pu/teWP2o1bnICz2EjOggVZVws3OBZSosijjaWZUKq4gcjCaEIEqj
	p6BNUKKwQwI59BiWfM/YwR2TqPKNvuHpG/Ygm58UBFis+KvtTjOdvPRHdcVRqdp6immi
	UHFHl2Kla9wFw1FrYKvWyBuQTDSfUAbn05DpbJ7d/xOUR9UjCp6vr/Me+jqafjxnSQwV
	iCL4pOf7qKj7LloHS668POJGnRE3IeQk/sW8h2sPqYEgw9240Jf1dyy3stw4m/A0DhUY
	kp5hazDVxv7Rlp9HqWce5FKOxZlkYJQHMPgWIHT43bh8qmA9rP2a3la4Ge5O3uTzu1Ih
	jOmw==
Received: by 10.112.36.138 with SMTP id q10mr1729752lbj.63.1348758338313;
	Thu, 27 Sep 2012 08:05:38 -0700 (PDT)
Received: from [192.168.10.142] (ppp83-237-11-186.pppoe.mtu-net.ru.
	[83.237.11.186])
	by mx.google.com with ESMTPS id t3sm1813740lby.8.2012.09.27.08.05.35
	(version=SSLv3 cipher=OTHER); Thu, 27 Sep 2012 08:05:37 -0700 (PDT)
Message-ID: <1348758333.1735.7.camel@opensuse.site>
Subject: Re: [2.00] grub-install use on UEFI system?
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Thu, 27 Sep 2012 19:05:33 +0400
In-Reply-To: <50635C40.5000803@gmail.com>
References: <CAHCtW1j=H5WRXSvoCgst5mtYnAcXH_Pa-HWz==T5TCjoUXeTvQ@mail.gmail.com>
	<CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
	<CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
	<2454CB9A-1CA0-4A60-95E8-10CF0A1975EB@colorremedies.com>
	<CAHCtW1goPzO4ZNhazGAi9WfO-gKsXTuXdz6X5U4DnsZHDeWzqw@mail.gmail.com>
	<50629EE1.1080000@gmail.com>
	<CAHCtW1i8RsBuEa3KVmxbxrSYY_BaxW-fQDoh_tQuWH4m1bvFFQ@mail.gmail.com>
	<5062C6E7.5050603@gmail.com>
	<98A9D87A-00D2-4F55-8A1D-ED0B5023F87A@colorremedies.com>
	<506338A0.7090701@gmail.com>
	<10BDB000-AA1A-4445-9FD7-A5E1BECA4A48@colorremedies.com>
	<1348683759.1735.4.camel@opensuse.site>
	<02C28A6B-C84C-46A3-BE5E-CA894A43363C@colorremedies.com>
	<50635C40.5000803@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4 
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Thu, 27 Sep 2012 15:05:54 -0000

В Ср., 26/09/2012 в 21:49 +0200, Vladimir 'φ-coder/phcoder' Serbinenko
пишет:
> I have no time to write this doc and
> nobody else proposed himself to do it.

What does it involve beyond submitting a patch for documentation? I ask
because a while back I sent small doc patch and as still there is no
response I am not sure - was content wrong, was submission wrong or
documentation changes must go via different route.

Thank you

-andrey


