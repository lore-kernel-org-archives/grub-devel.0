Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B4Rje-0002Dh-Nf
	for mharc-grub-devel@gnu.org; Fri, 19 Mar 2004 16:40:58 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B4RjX-0002Bv-3D
	for grub-devel@gnu.org; Fri, 19 Mar 2004 16:40:51 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B4Riz-0001wH-BO
	for grub-devel@gnu.org; Fri, 19 Mar 2004 16:40:48 -0500
Received: from [213.147.57.66] (helo=mail.ciam.ru)
	by monty-python.gnu.org with esmtp (TLSv1:DES-CBC3-SHA:168)
	(Exim 4.30) id 1B4Riy-0001td-Ia
	for grub-devel@gnu.org; Fri, 19 Mar 2004 16:40:16 -0500
Received: from ppp8-107.pppoe.mtu-net.ru ([81.195.8.107] helo=ciam.ru)
	by mail.ciam.ru with esmtp (Exim 4.x) id 1B4Rio-000DOR-Ba
	for grub-devel@gnu.org; Sat, 20 Mar 2004 00:40:06 +0300
Message-ID: <405B68BD.6050305@ciam.ru>
Date: Sat, 20 Mar 2004 00:40:13 +0300
From: Sergey Matveychuk <sem@ciam.ru>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.6) Gecko/20040113
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Score: 2.6 (++)
Subject: GRUB2: booting Linux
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
X-List-Received-Date: Fri, 19 Mar 2004 21:40:52 -0000

OK. I've fixed my problem with dd. GRUB2 boots well. But how can I boot 
Linux now? There is no 'kernel' command. And 'load' command too.

chainloader +1 said:
error: invalid signature

With chainloader I can boot only WinXP. Nether Linux nor FreeBSD.

-- 
Sem.


