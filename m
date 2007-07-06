Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I6wBe-0005CZ-V2
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2007 18:22:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I6wBc-00058L-Ub
	for grub-devel@gnu.org; Fri, 06 Jul 2007 18:22:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I6wBa-00054E-Vw
	for grub-devel@gnu.org; Fri, 06 Jul 2007 18:22:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I6wBa-00053g-Om
	for grub-devel@gnu.org; Fri, 06 Jul 2007 18:21:58 -0400
Received: from ug-out-1314.google.com ([66.249.92.174])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I6wBa-00032J-ED
	for grub-devel@gnu.org; Fri, 06 Jul 2007 18:21:58 -0400
Received: by ug-out-1314.google.com with SMTP id 34so944277ugf
	for <grub-devel@gnu.org>; Fri, 06 Jul 2007 15:21:56 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=qZ+AzJw4v2u8LjrWNprSITyn0Yaow90vJn1fdrWbG3hA2wz58OWeRi0BxkXtgwJ2uvPnASBS9Vr/M3cJHaVUwR2k1xKVHpit9Dgi8IVHARigHNu5o4pQpDm94D6SnEHTgioLEHaG+YZH43S756M/XizyUX4UN6Ug4DBWVsinuSE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=FRu8QqEzIdFjKXfYBVUv9neG9ex+XTYMOkuJ1iNn5KL9l99F2oIDR2HDacn20ftoU07GMU24hk60RpoqfGeT/wFf98WDz9cgoqXacGKgliCJpJc+htrydsppPjifEgzh0Qa0zgLDeWsUVZxv/P+E9E9YqCoFqdLWXpGP+4ttNoI=
Received: by 10.78.170.6 with SMTP id s6mr577035hue.1183760516173;
	Fri, 06 Jul 2007 15:21:56 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Fri, 6 Jul 2007 15:21:56 -0700 (PDT)
Message-ID: <8c0c43de0707061521s25f22cd8t38f3299b56604e94@mail.gmail.com>
Date: Fri, 6 Jul 2007 18:21:56 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <Prayer.1.0.16.0707061704190.9184@wm2.tc.umn.edu>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0707061457g5da7175cjf7720722f0547cd0@mail.gmail.com>
	<Prayer.1.0.16.0707061704190.9184@wm2.tc.umn.edu>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Timed wait/sleep
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 06 Jul 2007 22:22:01 -0000

On 06 Jul 2007 17:04:19 -0500, Haudy Kazemi <kaze0010@umn.edu> wrote:
> On Jul 6 2007, Alex Roman wrote:
> I'd avoid straight loops...with those you run into processor speed
> issues...runs too fast on new CPUs, runs too slow on old hardware. Of
> course I guess you could calibrate some straight loops to the RTC, and then
> use the loops rather than polling the RTC periodically, but I don't think
> the extra level of complication would provide any real benefit.

Yes, I am reluctant to use loops for that reason.

I could definitely do a simple read RTC in a loop until the time
difference from when I started the loop is what I want it to be...

I'll try to get that working, but I am open to other suggestions as well!


Thanks!

-- 
Alex Roman <alex.roman@gmail.com>


