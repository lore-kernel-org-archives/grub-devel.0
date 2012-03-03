Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S3ueL-0000Z4-Cq
	for mharc-grub-devel@gnu.org; Sat, 03 Mar 2012 14:29:49 -0500
Received: from eggs.gnu.org ([208.118.235.92]:51814)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Andreas.Vogel@anvo-it.de>) id 1S3ueI-0000YK-Jp
	for grub-devel@gnu.org; Sat, 03 Mar 2012 14:29:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Andreas.Vogel@anvo-it.de>) id 1S3ueG-0005LQ-OQ
	for grub-devel@gnu.org; Sat, 03 Mar 2012 14:29:46 -0500
Received: from wp191.webpack.hosteurope.de ([80.237.132.198]:42118)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Andreas.Vogel@anvo-it.de>) id 1S3ueG-0005JU-GQ
	for grub-devel@gnu.org; Sat, 03 Mar 2012 14:29:44 -0500
Received: from p54ba694b.dip.t-dialin.net ([84.186.105.75]
	helo=neptun.omega.ssw.de); authenticated
	by wp191.webpack.hosteurope.de running ExIM with esmtpsa
	(TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	id 1S3ueD-0004mZ-H7; Sat, 03 Mar 2012 20:29:41 +0100
Received: from localhost (localhost [127.0.0.1])
	by neptun.omega.ssw.de (Postfix) with ESMTP id B0918E180A8
	for <grub-devel@gnu.org>; Sat,  3 Mar 2012 20:29:40 +0100 (CET)
X-Virus-Scanned: amavisd-new at omega.ssw.de
Received: from neptun.omega.ssw.de ([127.0.0.1])
	by localhost (neptun.omega.ssw.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id QxzuQf9pgCvw for <grub-devel@gnu.org>;
	Sat,  3 Mar 2012 20:29:30 +0100 (CET)
Received: from [192.168.2.43] (p640.fritz.box [192.168.2.43])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested)
	by neptun.omega.ssw.de (Postfix) with ESMTP id 3958BE180A7
	for <grub-devel@gnu.org>; Sat,  3 Mar 2012 20:29:30 +0100 (CET)
Message-ID: <4F527118.6050205@anvo-it.de>
Date: Sat, 03 Mar 2012 20:29:28 +0100
From: Andreas Vogel <Andreas.Vogel@anvo-it.de>
User-Agent: Mozilla/5.0 (Windows NT 5.1;
	rv:10.0.2) Gecko/20120216 Thunderbird/10.0.2
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: default menuentry matching similar entries is broken
References: <BD0AA701-E11B-4396-A7C2-8309DD7C0A61@oracle.com>
	<4F525E94.2080304@anvo-it.de> <4F5260D6.5070201@gmail.com>
	<4F526B29.6050808@anvo-it.de> <4F526E53.4020903@gmail.com>
In-Reply-To: <4F526E53.4020903@gmail.com>
X-Enigmail-Version: 1.3.5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-bounce-key: webpack.hosteurope.de; andreas.vogel@anvo-it.de; 1330802984;
	eb4b4389; 
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 80.237.132.198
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
X-List-Received-Date: Sat, 03 Mar 2012 19:29:47 -0000


>>  BTW, one of the features which are missing and about what i read in
>>  different forums is that it's not possible to reference entries in the
>>  menu tree by number, e.g. "0>2>4>2".
>
> This should work but isn't recommended if it doesn't please supply a
> testcase or a fix.
>
>

Just to let you know: I created a quite complicated testcase with 4
submenus and it works!


