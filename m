Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B45iI-0003Tv-Bf
	for mharc-grub-devel@gnu.org; Thu, 18 Mar 2004 17:10:06 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B45i4-0003MW-Sj
	for grub-devel@gnu.org; Thu, 18 Mar 2004 17:09:52 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B45hV-00033z-Uo
	for grub-devel@gnu.org; Thu, 18 Mar 2004 17:09:49 -0500
Received: from [213.147.57.66] (helo=mail.ciam.ru)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.30) id 1B45hV-00032z-H9
	for grub-devel@gnu.org; Thu, 18 Mar 2004 17:09:17 -0500
Received: from ppp9-198.pppoe.mtu-net.ru ([81.195.9.198] helo=ciam.ru)
	by mail.ciam.ru with esmtp (Exim 4.x) id 1B45hL-000CpC-Ai
	for grub-devel@gnu.org; Fri, 19 Mar 2004 01:09:07 +0300
Message-ID: <405A1E05.1070008@ciam.ru>
Date: Fri, 19 Mar 2004 01:09:09 +0300
From: Sergey Matveychuk <sem@ciam.ru>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.6) Gecko/20040113
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4059603F.2080507@ciam.ru> <200403181334.28323.okuji@enbug.org>
	<87brmu3whj.fsf@marco.marco-g.com>
In-Reply-To: <87brmu3whj.fsf@marco.marco-g.com>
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
X-List-Received-Date: Thu, 18 Mar 2004 22:10:03 -0000

Marco Gerards wrote:
> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>>Apparently, dd fails in your environment. Doesn't your FreeBSD support 
>>seeking on a floppy device?
> 
> 
> That would be weird, but it looks like it.
> 
> Sergey, can you write to a file first and write that file to disk?

Magic? :)
Does not work. The same result.

-- 
Sem.


