Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B4sXu-0005jM-9f
	for mharc-grub-devel@gnu.org; Sat, 20 Mar 2004 21:18:38 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B4sXs-0005j1-10
	for grub-devel@gnu.org; Sat, 20 Mar 2004 21:18:36 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B4sXL-0005Jv-8w
	for grub-devel@gnu.org; Sat, 20 Mar 2004 21:18:35 -0500
Received: from [213.147.57.66] (helo=mail.ciam.ru)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.30) id 1B4sXK-0005JW-Qr
	for grub-devel@gnu.org; Sat, 20 Mar 2004 21:18:03 -0500
Received: from ppp8-232.pppoe.mtu-net.ru ([81.195.8.232] helo=ciam.ru)
	by mail.ciam.ru with esmtp (Exim 4.x) id 1B4sXE-000II8-74
	for grub-devel@gnu.org; Sun, 21 Mar 2004 05:17:56 +0300
Message-ID: <405CFB5D.3050507@ciam.ru>
Date: Sun, 21 Mar 2004 05:18:05 +0300
From: Sergey Matveychuk <sem@ciam.ru>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.6) Gecko/20040113
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <40595AA3.6000800@ciam.ru>
	<200403181331.51694.okuji@enbug.org>	<405B64FB.4020109@ciam.ru>
	<87ish0cy4z.fsf@marco.marco-g.com>	<405B6C8E.8070108@ciam.ru>
	<87ad2ccwaf.fsf@marco.marco-g.com>	<405B812C.7080301@ciam.ru>
	<87wu5gbddz.fsf@marco.marco-g.com>	<405B942B.4000001@ciam.ru>
	<20040320102929.GA1525@dekkers.cx>	<405C8DAF.5050705@ciam.ru>
	<87brmr1eyq.fsf@marco.marco-g.com>	<405CED3B.4090407@ciam.ru>
	<877jxf0y7m.fsf@marco.marco-g.com>
In-Reply-To: <877jxf0y7m.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: GRUB2: *BSD and more patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Mar 2004 02:18:36 -0000

Marco Gerards wrote:

>>>Does pupa-emu work for you after this patch is applied?
>>
>>Oops. A little typo in the last patch (#ifdev instead of #ifdef).
>>It's all right now.
> 
> 
> Was that a reply to my question if pupa-emu works or not? :)

:)
What did you mean "works"? Of course it works! Why I would sent patch 
made pupa-emu does not work. ;)

OK. May be I've checked not all functions. But it runs, does not 
crashed, right guess a root device, and right detects fat and ext2 FSs. 
That's all I've fixed.
So I guess it works :)

-- 
Sem.


