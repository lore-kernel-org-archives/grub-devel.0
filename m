Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J3mhT-0005nq-0X
	for mharc-grub-devel@gnu.org; Sun, 16 Dec 2007 01:10:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J3mhP-0005k7-95
	for grub-devel@gnu.org; Sun, 16 Dec 2007 01:10:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J3mhL-0005ed-M1
	for grub-devel@gnu.org; Sun, 16 Dec 2007 01:10:01 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J3mhK-0005cW-81
	for grub-devel@gnu.org; Sun, 16 Dec 2007 01:09:59 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J3jq7-0001NZ-9j
	for grub-devel@gnu.org; Sat, 15 Dec 2007 22:06:52 -0500
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1J3UYa-00045i-BD
	for grub-devel@gnu.org; Sat, 15 Dec 2007 05:47:44 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J3UUW-0000Zm-TJ
	for grub-devel@gnu.org; Sat, 15 Dec 2007 11:43:34 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J3UU8-0002dV-Tm
	for grub-devel@gnu.org; Sat, 15 Dec 2007 11:43:08 +0100
Date: Sat, 15 Dec 2007 11:43:08 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071215104308.GA2111@thorin>
References: <ca0f59980712010616p2791f2c0hb8e76ad9e9b9994e@mail.gmail.com>
	<20071206115646.GB13758@thorin>
	<ca0f59980712060813j54c94077s5b8e9d10b2ab2ed8@mail.gmail.com>
	<20071212153419.GA7962@thorin>
	<ca0f59980712120820p22622259q81540b9cd91094af@mail.gmail.com>
	<ca0f59980712121806oaebdec7j8962e71f2169f3e1@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980712121806oaebdec7j8962e71f2169f3e1@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: Convert grub2 kernel core.img to linux kernel format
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
X-List-Received-Date: Sun, 16 Dec 2007 06:10:05 -0000

On Thu, Dec 13, 2007 at 10:06:31AM +0800, Bean wrote:
> On second thoughts,the original patch is better, because lnxboot.img
> works with core.img, which depends on boot.img, kernel.img and
> grub-mkimage that exist only in i386-pc.

Ok, just checked that in.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


