Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IjpUi-0004MI-Nm
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2007 01:06:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IjpUh-0004MD-Mg
	for grub-devel@gnu.org; Mon, 22 Oct 2007 01:06:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IjpUg-0004Lo-4w
	for grub-devel@gnu.org; Mon, 22 Oct 2007 01:06:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IjpUf-0004Lg-SE
	for grub-devel@gnu.org; Mon, 22 Oct 2007 01:06:25 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IjpUf-0004Ge-Ct
	for grub-devel@gnu.org; Mon, 22 Oct 2007 01:06:25 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IjpUd-00021I-Q9
	for grub-devel@gnu.org; Mon, 22 Oct 2007 07:06:24 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IjpUY-0008Ps-Eb
	for grub-devel@gnu.org; Mon, 22 Oct 2007 07:06:18 +0200
Date: Mon, 22 Oct 2007 07:06:18 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071022050618.GA32282@thorin>
References: <aa73b9a0710161930k770a3cxbb411ea9b715e254@mail.gmail.com>
	<1192994968.5334.40.camel@scary.spice>
	<1192997740.5334.60.camel@scary.spice>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1192997740.5334.60.camel@scary.spice>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub2 wiki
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
X-List-Received-Date: Mon, 22 Oct 2007 05:06:27 -0000

On Sun, Oct 21, 2007 at 09:15:40PM +0100, steve platt wrote:
> 
>   grub-install --grub-setup=/boot/grub/grub.cfg /dev/hda
> I think the error is to quote the path to the config file as an argument
> where the path to the grub-setup program is expected.

Fixed, thanks.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


