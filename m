Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B4Hlr-0001qQ-9w
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2004 06:02:35 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B4Hlf-0001br-Fj
	for grub-devel@gnu.org; Fri, 19 Mar 2004 06:02:23 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B4Hl0-0001Bs-SP
	for grub-devel@gnu.org; Fri, 19 Mar 2004 06:02:14 -0500
Received: from [213.147.57.66] (helo=mail.ciam.ru)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.30) id 1B4Hl0-0001As-CE
	for grub-devel@gnu.org; Fri, 19 Mar 2004 06:01:42 -0500
Received: from ppp9-226.pppoe.mtu-net.ru ([81.195.9.226] helo=ciam.ru)
	by mail.ciam.ru with esmtp (Exim 4.x) id 1B4Hkm-0000yL-PI
	for grub-devel@gnu.org; Fri, 19 Mar 2004 14:01:28 +0300
Message-ID: <405AD30D.7060405@ciam.ru>
Date: Fri, 19 Mar 2004 14:01:33 +0300
From: Sergey Matveychuk <sem@ciam.ru>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.6) Gecko/20040113
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4059603F.2080507@ciam.ru>
	<87brmu3whj.fsf@marco.marco-g.com>	<405A1E05.1070008@ciam.ru>
	<200403191116.22404.okuji@enbug.org>
In-Reply-To: <200403191116.22404.okuji@enbug.org>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Score: 2.6 (++)
Subject: Re: GRUB2 hangs on boot from floppy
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
X-List-Received-Date: Fri, 19 Mar 2004 11:02:33 -0000

Yoshinori K. Okuji wrote:

> On Thursday 18 March 2004 23:09, Sergey Matveychuk wrote:
> 
>>Does not work. The same result.
> 
> 
> Sergey, could you try your floppy image file with Bochs?

I installed bochs about a half year ago. But I couldn't to learn how can 
I debug grub with it.

The problem was descided with:

# dd if=core.img of=/dev/fd0 seek=1 conv=osync
41+1 records in
42+0 records out
21504 bytes transferred in 1.839696 secs (11689 bytes/sec)

grub2 has loaded and looks works. But when I press the reset button I 
still can't boot. I need to power off and on to boot my computer again.

-- 
Sem.


