Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0x7h-0007Sa-HR
	for mharc-grub-devel@gnu.org; Wed, 29 Sep 2010 09:55:05 -0400
Received: from [140.186.70.92] (port=49057 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0x7a-0007SJ-DN
	for grub-devel@gnu.org; Wed, 29 Sep 2010 09:55:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <psusi@cfl.rr.com>) id 1P0x7V-00052b-E6
	for grub-devel@gnu.org; Wed, 29 Sep 2010 09:54:58 -0400
Received: from exhub016-1.exch016.msoutlookonline.net ([207.5.72.163]:54849)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <psusi@cfl.rr.com>) id 1P0x7V-00052T-A2
	for grub-devel@gnu.org; Wed, 29 Sep 2010 09:54:53 -0400
Received: from [10.1.1.235] (72.242.190.170) by smtpx16.msoutlookonline.net
	(207.5.72.190) with Microsoft SMTP Server (TLS) id 8.2.234.1;
	Wed, 29 Sep 2010 06:54:52 -0700
Message-ID: <4CA34528.9030706@cfl.rr.com>
Date: Wed, 29 Sep 2010 09:54:48 -0400
From: Phillip Susi <psusi@cfl.rr.com>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.9.2.9) Gecko/20100915 Thunderbird/3.1.4
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <AANLkTik-3zjJ+V7hg5JYqdwZ9X+gFLnkAwQfbu-viH11@mail.gmail.com>
In-Reply-To: <AANLkTik-3zjJ+V7hg5JYqdwZ9X+gFLnkAwQfbu-viH11@mail.gmail.com>
X-Enigmail-Version: 1.1.1
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP4, XP SP1+
Cc: Aurimas Vinckevicius <vinaur@gmail.com>
Subject: Re: Documentation update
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
X-List-Received-Date: Wed, 29 Sep 2010 13:55:03 -0000

On 9/29/2010 2:29 AM, Aurimas Vinckevicius wrote:
> GRUB_SAVEDEFAULT and grub-reboot with GRUB_DEFAULT=saved do not work if
> grubenv file resides on an LVM partition or a RAID device, since those
> cannot be written to. This patch adds a note regarding this issue into
> the manual.

Well that certainly explains why it hasn't been working for me.  Why
can't it be written to?

