Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HqCo1-0008WT-25
	for mharc-grub-devel@gnu.org; Mon, 21 May 2007 14:40:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HqCnz-0008Vo-MF
	for grub-devel@gnu.org; Mon, 21 May 2007 14:40:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HqCny-0008U2-7Y
	for grub-devel@gnu.org; Mon, 21 May 2007 14:40:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HqCnx-0008Tm-PT
	for grub-devel@gnu.org; Mon, 21 May 2007 14:40:25 -0400
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1HqCnx-0005SW-Be
	for grub-devel@gnu.org; Mon, 21 May 2007 14:40:25 -0400
Received: from root by ciao.gmane.org with local (Exim 4.43)
	id 1HqCnc-0006cg-HD
	for grub-devel@gnu.org; Mon, 21 May 2007 20:40:04 +0200
Received: from 62-31-146-25.cable.ubr12.azte.blueyonder.co.uk ([62.31.146.25])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 21 May 2007 20:40:04 +0200
Received: from sam by 62-31-146-25.cable.ubr12.azte.blueyonder.co.uk with
	local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 21 May 2007 20:40:04 +0200
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Sam Morris <sam@robots.org.uk>
Date: Mon, 21 May 2007 18:35:38 +0000 (UTC)
Message-ID: <pan.2007.05.21.18.36.31@robots.org.uk>
References: <20070509151643.GB16077@aragorn>
	<1178725065.4102.65.camel@xerces> <20070509161344.GA25183@aragorn>
	<1179004601.3922.4.camel@xerces> <1179054146.4014.9.camel@xerces>
	<20070513164407.GA11143@aragorn> <20070518065137.GA2485@aragorn>
	<1179535793.4466.3.camel@xerces> <20070519093336.GA19265@aragorn>
	<1179575266.4466.5.camel@xerces> <20070519121051.GA7186@aragorn>
	<1179580232.4542.8.camel@xerces> <1179584038.4145.10.camel@xerces>
	<877ir2v3gd.wl@dekkers.cx> <1179750218.4178.17.camel@xerces>
	<871whauxoc.wl@dekkers.cx>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Complaints-To: usenet@sea.gmane.org
X-Gmane-NNTP-Posting-Host: 62-31-146-25.cable.ubr12.azte.blueyonder.co.uk
User-Agent: Pan/0.129 (Benson & Hedges Moscow Gold)
Sender: news <news@sea.gmane.org>
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Bug#423022: Bug#422851: "grub-probe -t partmap" doesn't work
	with software RAID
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
X-List-Received-Date: Mon, 21 May 2007 18:40:27 -0000

On Mon, 21 May 2007 15:13:39 +0200, Jeroen Dekkers wrote:
>> If this is the case, it would be nice if the raid module would only
>> throw a warning if some of the component devices could not be added to
>> a RAID1 array.
> 
> I think the handling of errors/warnings in GRUB2 can probably be
> improved, but it shouldn't give an error in this case. See the code in
> raid.c line 344. Can you test whether this patch makes the error go
> away?

It does indeed.

I also modified raid.mod to have a 'raidinfo' command that printed out 
the contents of the raid devices list, which seems to confirm my hunch--
md0 only consisted of hd1,2; and if I spend some time trying the ls 
command on various areas of hd3,2 I do get an 'out of disk' error.

> Jeroen Dekkers

-- 
Sam Morris
http://robots.org.uk/

PGP key id 1024D/5EA01078
3412 EA18 1277 354B 991B  C869 B219 7FDB 5EA0 1078



