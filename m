Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g5bYs-0000If-GZ
	for mharc-grub-devel@gnu.org; Thu, 27 Sep 2018 15:02:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47104)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <micah.parrish@hpe.com>) id 1g5bYp-0000IJ-ER
	for grub-devel@gnu.org; Thu, 27 Sep 2018 15:02:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <micah.parrish@hpe.com>) id 1g5bYm-0004AD-73
	for grub-devel@gnu.org; Thu, 27 Sep 2018 15:02:51 -0400
Received: from g4t3426.houston.hpe.com ([15.241.140.75]:21354)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <micah.parrish@hpe.com>)
	id 1g5bYi-00044c-9u
	for grub-devel@gnu.org; Thu, 27 Sep 2018 15:02:46 -0400
Received: from [0.0.0.0] (cce02cs4046-fa12-z.ams.hpecore.net [15.203.233.87])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128
	bits)) (No client certificate requested)
	by g4t3426.houston.hpe.com (Postfix) with ESMTPS id 567DE59
	for <grub-devel@gnu.org>; Thu, 27 Sep 2018 19:02:40 +0000 (UTC)
Subject: Re: efinet SNP issue affects iscsi boot
To: grub-devel@gnu.org
References: <mailman.31.1538064006.6859.grub-devel@gnu.org>
From: Micah Parrish <micah.parrish@hpe.com>
Message-ID: <ffc864b2-3b5b-827f-5d1b-a85ee9cee85d@hpe.com>
Date: Thu, 27 Sep 2018 12:58:02 -0600
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.9.1
MIME-Version: 1.0
In-Reply-To: <mailman.31.1538064006.6859.grub-devel@gnu.org>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.241.140.75
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 27 Sep 2018 19:02:52 -0000

On Thu, Sep 27, 2018 at 06:15:45PM +0800, Michael Chang wrote:

> I have posted the RFC patch to the list. If you don't see it please let me know.
>

I will give it a try, thanks!

>
>> I also read through the efinet.c from OpenSolaris.? It is quite different
>> from the current SNP efinet.c, since it uses a ring buffer and filters.? I
>> assume a naive switch over to MNP might run into the same lost packet
>> problem seen before.? Was it seen across many platforms, or specific to a
>> few?
> I did not experience any packet loss problem. But neverthelast I would like to
> have a look on the OpenSolaris patch. Where can I find it ?

Its buried in a big tarball. 
https://www.oracle.com/technetwork/opensource/systems-solaris-1562786.html

It is in the part1 source code tarball, under osnet/usr/src/grub/

-Micah

