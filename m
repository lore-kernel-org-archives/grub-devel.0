Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QjKvQ-0006JJ-W2
	for mharc-grub-devel@gnu.org; Tue, 19 Jul 2011 20:46:09 -0400
Received: from eggs.gnu.org ([140.186.70.92]:53918)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neverforget_2002@163.com>) id 1QjKvN-0006J2-3T
	for grub-devel@gnu.org; Tue, 19 Jul 2011 20:46:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neverforget_2002@163.com>) id 1QjKvM-0001UF-1Y
	for grub-devel@gnu.org; Tue, 19 Jul 2011 20:46:05 -0400
Received: from m50-133.163.com ([123.125.50.133]:56037)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neverforget_2002@163.com>) id 1QjKvH-0001TG-6N
	for grub-devel@gnu.org; Tue, 19 Jul 2011 20:46:03 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Received:Message-ID:Date:From:User-Agent:
	MIME-Version:To:Subject:References:In-Reply-To:Content-Type:
	Content-Transfer-Encoding; bh=CPFUoKsIATruR6AIlG7k/Ob1cjy9Xf5vum
	yhv292QRA=; b=k1apsJjoR8I/EbdNALUaOKHpG2JWl3t/M2+r4AqbeZeFZC3h9v
	rO3taDpWdMtDzdMitJtzTSso0G1u2OPfYTX5acnK8saYZQJAQJtyZzentc6V0A9P
	bS8hQ4gbvbMz3WF5Np5A6RqnuKseyRPqD6+oxOYc2BT9OzwcIkvmmos+g=
Received: from [10.2.8.35] (unknown [152.104.150.33])
	by smtp3 (Coremail) with SMTP id DdGowKCbkgI0JSZOX_kNAA--.4148S2;
	Wed, 20 Jul 2011 08:45:41 +0800 (CST)
Message-ID: <4E262532.5090209@163.com>
Date: Wed, 20 Jul 2011 08:45:38 +0800
From: Cui Lei <neverforget_2002@163.com>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:5.0) Gecko/20110627 Thunderbird/5.0
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Alternative booting method for grub2
References: <-1320435355318330207@unknownmsgid> <4E2614F9.6020303@gmail.com>
In-Reply-To: <4E2614F9.6020303@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: DdGowKCbkgI0JSZOX_kNAA--.4148S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU3g4SUUUUU
X-CM-SenderInfo: pqhyv25iruwvdwbsiiqs6rljoofrz/1tbiLgaCNk0vJYXKfAABsp
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
X-Received-From: 123.125.50.133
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
X-List-Received-Date: Wed, 20 Jul 2011 00:46:06 -0000

try -d ./grub-core
> When I command with -O i386-pc
> the result is
>
> grub-mkimage: error: cannot open ./moddep.lst.
>
> If I command as root, the result is same.
>
> Please help me.
>
> Thanks.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>



