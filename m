Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4YWJ-0004C2-M4
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 05:46:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4YWG-0004Ad-8V
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:46:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4YWD-00049v-LN
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:45:59 -0400
Received: from [199.232.76.173] (port=38184 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4YWB-00049i-Lx
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:45:56 -0400
Received: from mx01.lb01.inode.at ([62.99.145.1]:52335 helo=mx.inode.at)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <cs@gup.uni-linz.ac.at>)
	id 1K4YWB-0008QS-5l
	for grub-devel@gnu.org; Fri, 06 Jun 2008 05:45:55 -0400
Received: from [83.65.55.34] (port=15008 helo=[192.168.0.11])
	by smartmx-01.inode.at with esmtpa (Exim 4.50) id 1K4YW8-0004YE-SK
	for grub-devel@gnu.org; Fri, 06 Jun 2008 11:45:52 +0200
Message-ID: <4849074F.7010308@gup.uni-linz.ac.at>
Date: Fri, 06 Jun 2008 11:45:51 +0200
From: Christian Schaubschlaeger <cs@gup.uni-linz.ac.at>
User-Agent: Thunderbird 2.0.0.14 (X11/20080508)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4848F5C6.1060706@gup.uni-linz.ac.at>	<ca0f59980806060156m4f994907ge632d63b5213570b@mail.gmail.com>	<4848FD8B.4040902@gup.uni-linz.ac.at>
	<ca0f59980806060212k73c4dd15s58b6b7ace6d1e796@mail.gmail.com>
In-Reply-To: <ca0f59980806060212k73c4dd15s58b6b7ace6d1e796@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: Grub-2 Multiboot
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
X-List-Received-Date: Fri, 06 Jun 2008 09:46:01 -0000


> It's an a.out format multiboot kernel, you should be able to load it in grub2.

Is it really a.out?

> file core.img
core.img: data
> objdump -D core.img
objdump: core.img: File format not recognized

Christian



