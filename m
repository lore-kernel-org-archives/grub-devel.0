Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B5L2I-0004bD-A7
	for mharc-grub-devel@gnu.org; Mon, 22 Mar 2004 03:43:54 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B5L2F-0004aa-RC
	for grub-devel@gnu.org; Mon, 22 Mar 2004 03:43:51 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B5Kve-0003ma-TD
	for grub-devel@gnu.org; Mon, 22 Mar 2004 03:37:37 -0500
Received: from [213.147.57.66] (helo=mail.ciam.ru)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.30) id 1B5Kvb-0003le-I7
	for grub-devel@gnu.org; Mon, 22 Mar 2004 03:36:59 -0500
Received: from sem.ciam.ru ([192.168.45.10] helo=ciam.ru)
	by mail.ciam.ru with esmtp (Exim 4.x) id 1B5KvU-000MO9-UY
	for grub-devel@gnu.org; Mon, 22 Mar 2004 11:36:52 +0300
Message-ID: <405EA5E8.4040303@ciam.ru>
Date: Mon, 22 Mar 2004 11:38:00 +0300
From: Sergey Matveychuk <sem@ciam.ru>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.6) Gecko/20040113
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <405B68BD.6050305@ciam.ru>
	<87ekrocx7u.fsf@marco.marco-g.com>	<405B6F61.3010001@ciam.ru>
	<8765d0cvnh.fsf@marco.marco-g.com>
In-Reply-To: <8765d0cvnh.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Re: GRUB2: booting Linux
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
X-List-Received-Date: Mon, 22 Mar 2004 08:43:52 -0000

Marco Gerards wrote:

> I do not remember any problem with the chainloader.  From what I can
> derive from the sourcecode, it checks if the block is a valid block
> with bootcode.  It seems to be possible to use --force to ignore the
> result of this test.
> 
> I assume you understand that --force can lead to unpredictable
> results.

Yes. Really unpredictable results. My hard disk data is complete broken :(

-- 
Sem.


