Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OGPaR-0000z4-1i
	for mharc-grub-devel@gnu.org; Mon, 24 May 2010 00:48:23 -0400
Received: from [140.186.70.92] (port=48833 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OGPaO-0000v9-24
	for grub-devel@gnu.org; Mon, 24 May 2010 00:48:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <joey+lists@kidfixit.com>) id 1OGPaM-0000SO-HH
	for grub-devel@gnu.org; Mon, 24 May 2010 00:48:19 -0400
Received: from fed1rmmtao105.cox.net ([68.230.241.41]:62380)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <joey+lists@kidfixit.com>) id 1OGPaM-0000S7-8L
	for grub-devel@gnu.org; Mon, 24 May 2010 00:48:18 -0400
Received: from fed1rmimpo03.cox.net ([70.169.32.75]) by fed1rmmtao105.cox.net
	(InterMail vM.8.00.01.00 201-2244-105-20090324) with ESMTP id
	<20100524044816.VBJA20564.fed1rmmtao105.cox.net@fed1rmimpo03.cox.net>
	for <grub-devel@gnu.org>; Mon, 24 May 2010 00:48:16 -0400
Received: from mail.phx1.kidfixit.com ([68.110.127.170])
	by fed1rmimpo03.cox.net with bizsmtp
	id MGqj1e0093gixDg04GqjFx; Mon, 24 May 2010 00:50:43 -0400
X-VR-Score: -130.00
X-Authority-Analysis: v=1.1 cv=J9nKiAzC1i4Zu+W6sBS6yxThnclaloco8GN1DV7uelw=
	c=1 sm=1 a=wQOVz3y5OjgA:10 a=ood2b7iyd8MA:10 a=kj9zAlcOel0A:10
	a=wuBMPUXIKj/V06tqseGGQw==:17 a=fk6Zqkj9gIP1OvifGIIA:9
	a=B00s9M1kIrRYckshJsrx7VXPbMYA:4 a=CjuIK1q_8ugA:10
	a=wuBMPUXIKj/V06tqseGGQw==:117
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher ADH-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 1EA5F80ADED7
	for <grub-devel@gnu.org>; Mon, 24 May 2010 04:48:58 +0000 (UTC)
References: <AANLkTinJBFqnIcHO7YKOMm-bWu0XoTxHlbIIp53AnAaK@mail.gmail.com>
	<4BF5CB75.20101@gmail.com>
	<AANLkTinAUJcvAdvzZQNpvRAVDUkEf_PMyZe3EGFVqeyH@mail.gmail.com>
	<4BF5D564.6090701@gmail.com>
Message-ID: <cone.1274676537.299695.12334.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Sun, 23 May 2010 21:48:57 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Re: update-grub & Xen boot stanza generation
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
X-List-Received-Date: Mon, 24 May 2010 04:48:21 -0000

>>     This is aready worked on but the problem is that it generates too much
>>     entries. If you have 5 different versions of hypervisor and 10
>>     different
>>     kernels you have 100 entries.
>>
>>
>> What if I add a max_entries option. Say, don't generate more than 4
>> stanzas total. Although I suppose then I need to go through and pick
>> the most recent kernel and hypervisor versions.
>>
> It feels like a kludgy solution

My $0.02:

Including this patch would probably save some Xen.gz help questions from 
having to be sent to grub-devel@ by newbies.

If a user doesn't like a bulky boot menu, then they can clear out all 
their old hypervisors and kernels after they verify that their upgraded 
versions are stable.

I use a local version of this script and it is very handy.

-joey (a GRUB2 and Xen user)

