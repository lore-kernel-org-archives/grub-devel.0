Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B4SAy-0000CM-23
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2004 17:09:12 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B4SAv-0000BJ-E3
	for grub-devel@gnu.org; Fri, 19 Mar 2004 17:09:09 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B4SAP-00008Y-JI
	for grub-devel@gnu.org; Fri, 19 Mar 2004 17:09:08 -0500
Received: from [213.147.57.66] (helo=mail.ciam.ru)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.30) id 1B4SAP-00008I-5g
	for grub-devel@gnu.org; Fri, 19 Mar 2004 17:08:37 -0500
Received: from ppp8-107.pppoe.mtu-net.ru ([81.195.8.107] helo=ciam.ru)
	by mail.ciam.ru with esmtp (Exim 4.x) id 1B4SAE-000Duc-L1
	for grub-devel@gnu.org; Sat, 20 Mar 2004 01:08:26 +0300
Message-ID: <405B6F61.3010001@ciam.ru>
Date: Sat, 20 Mar 2004 01:08:33 +0300
From: Sergey Matveychuk <sem@ciam.ru>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.6) Gecko/20040113
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <405B68BD.6050305@ciam.ru> <87ekrocx7u.fsf@marco.marco-g.com>
In-Reply-To: <87ekrocx7u.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Score: 2.6 (++)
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
X-List-Received-Date: Fri, 19 Mar 2004 22:09:10 -0000

Marco Gerards wrote:

> Sergey Matveychuk <sem@ciam.ru> writes:
> 
> 
>>OK. I've fixed my problem with dd. GRUB2 boots well. But how can I
>>boot Linux now? There is no 'kernel' command. And 'load' command too.
>>
>>chainloader +1 said:
>>error: invalid signature
>>
>>With chainloader I can boot only WinXP. Nether Linux nor FreeBSD.
> 
> 
> There is the "linux" command.  You just have to build in the loader.
> And of course you need rescue mode, just like you used it for the
> chainloader.

I can't see it on the 'help' command.
But what with a 'kernel' command?
And why 'chainloader +1' says "invalid signature"?

-- 
Sem.


