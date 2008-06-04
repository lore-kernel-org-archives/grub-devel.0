Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K41Ec-0002Qt-Ky
	for mharc-grub-devel@gnu.org; Wed, 04 Jun 2008 18:13:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K41Ea-0002Mh-DA
	for grub-devel@gnu.org; Wed, 04 Jun 2008 18:13:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K41EY-0002J6-Mo
	for grub-devel@gnu.org; Wed, 04 Jun 2008 18:13:31 -0400
Received: from [199.232.76.173] (port=44876 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K41EY-0002Ie-D4
	for grub-devel@gnu.org; Wed, 04 Jun 2008 18:13:30 -0400
Received: from aybabtu.com ([69.60.117.155]:42196)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K41EY-0000D1-6i
	for grub-devel@gnu.org; Wed, 04 Jun 2008 18:13:30 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K41DO-0002K6-8C
	for grub-devel@gnu.org; Thu, 05 Jun 2008 00:12:18 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K41E1-0006Ek-Gd
	for grub-devel@gnu.org; Thu, 05 Jun 2008 00:12:57 +0200
Date: Thu, 5 Jun 2008 00:12:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080604221257.GA23843@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: regression in fs/ext2.c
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
X-List-Received-Date: Wed, 04 Jun 2008 22:13:32 -0000


The following commit:

2008-05-20  Bean  <bean123ch@gmail.com>

introduced a regression in fs/ext2.c.  The effect is that when attempting
to access an ext2 filesystem from grub-emu (and AFAICT only from grub-emu),
it will spend a lot of time (a minute or so) in a loop that calls lseek()
repeatedly (with increasingly higher offsets).

I'm sorry, I spent a while looking into this, but haven't been able to
find the source of the problem.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


