Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lqk21-0003Sn-5O
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2009 04:18:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lqk1y-0003SJ-01
	for grub-devel@gnu.org; Mon, 06 Apr 2009 04:18:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lqk1t-0003Rp-9E
	for grub-devel@gnu.org; Mon, 06 Apr 2009 04:18:09 -0400
Received: from [199.232.76.173] (port=51517 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lqk1s-0003Rk-My
	for grub-devel@gnu.org; Mon, 06 Apr 2009 04:18:04 -0400
Received: from moutng.kundenserver.de ([212.227.126.177]:57561)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Lqk1s-0008KL-4w
	for grub-devel@gnu.org; Mon, 06 Apr 2009 04:18:04 -0400
Received: from [85.180.50.104] (e180050104.adsl.alicedsl.de [85.180.50.104])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1Lqk1p3W2i-0004ti; Mon, 06 Apr 2009 10:18:02 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1238989953.32736.27.camel@mj>
References: <801b48df0904052047w45f3de40u752f002c92b09e20@mail.gmail.com>
	<1238989953.32736.27.camel@mj>
Content-Type: text/plain
Date: Mon, 06 Apr 2009 10:18:01 +0200
Message-Id: <1239005881.3527.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18f9tPjL3HtMi34amfi0U0eMOcqCY2XD9wg/yO
	Doh+0dVhLSFTvJVbFnyX3Qx55C6yT6e11P5PMzAOZCeYN/UezN
	J66ot3CTHyb4ftjCYE2bvfWFKhYOWBY
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 and network boot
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
X-List-Received-Date: Mon, 06 Apr 2009 08:18:10 -0000

Am Sonntag, den 05.04.2009, 23:52 -0400 schrieb Pavel Roskin:
> On Sun, 2009-04-05 at 22:47 -0500, Dallas Clement wrote:
> > Hello All,
> > 
> > Forgive me for asking a newb question, but could someone please tell
> > me how to configure grub2 to do either a TFTP or NFS boot?  I am
> > assuming this functionality exists in grub2.
> > 
> > I'm working with a 686 processor and a Realtek 8169 PHY.
> 
> GRUB2 has no networking support yet.  It is planned, but the current
> status is "looking for members": http://grub.enbug.org/Subprojects
> 
It supports though PXE so you can load grub2 via PXE and then load files
from a tftp server.
See the wiki at http://grub.enbug.org/PXEBOOT
-- 
Felix Zielcke



