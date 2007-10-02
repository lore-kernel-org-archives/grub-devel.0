Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IcneP-00065d-MX
	for mharc-grub-devel@gnu.org; Tue, 02 Oct 2007 15:43:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IcneM-000604-Rm
	for grub-devel@gnu.org; Tue, 02 Oct 2007 15:43:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IcneL-0005wc-0v
	for grub-devel@gnu.org; Tue, 02 Oct 2007 15:43:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IcneK-0005wZ-Uk
	for grub-devel@gnu.org; Tue, 02 Oct 2007 15:43:20 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IcneK-0000vO-Dg
	for grub-devel@gnu.org; Tue, 02 Oct 2007 15:43:20 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IcneI-0006bW-8s
	for grub-devel@gnu.org; Tue, 02 Oct 2007 21:43:18 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Icndx-0007gt-PS
	for grub-devel@gnu.org; Tue, 02 Oct 2007 21:42:57 +0200
Date: Tue, 2 Oct 2007 21:42:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071002194257.GA29487@thorin>
References: <20070729193011.GA7033@aragorn> <20070730201138.GA27359@aragorn>
	<fb412d760707301535x501fe4c2qf2487dffc7c9c25d@mail.gmail.com>
	<20070731143823.GA16557@aragorn>
	<fb412d760707310855n31bdeea5j6e1201d2c9d6e9fe@mail.gmail.com>
	<20070731194232.GA19385@aragorn>
	<fb412d760708011034l26550f33t1486179d6644b147@mail.gmail.com>
	<20070801182716.GA12782@aragorn> <20070930201035.GA12468@thorin>
	<8a2a06bb0710011525o2f5b6ce3g87fc648fcbeaa886@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8a2a06bb0710011525o2f5b6ce3g87fc648fcbeaa886@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: [PATCH] fix memory management on efika/pegasos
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
X-List-Received-Date: Tue, 02 Oct 2007 19:43:23 -0000

On Tue, Oct 02, 2007 at 12:25:15AM +0200, Marcin Kurek wrote:
> Hell[o]
> 
> > [...]
> 
> I just checked cvs grub2 with this patch on older version of pegasos
> firmware (1.2 - 20040810) and it seems to fail with out of memory
> message.

What happens if you increase HEAP_MIN_SIZE ?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


