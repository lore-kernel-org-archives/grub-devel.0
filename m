Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iqwg5-0004UN-Sv
	for mharc-grub-devel@gnu.org; Sat, 10 Nov 2007 15:11:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iqwg3-0004Tp-VU
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:11:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iqwg2-0004SQ-8s
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:11:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iqwg2-0004S9-3o
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:11:34 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Iqwg1-0002xl-EM
	for grub-devel@gnu.org; Sat, 10 Nov 2007 15:11:33 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Iqwg0-0004ZH-0y
	for grub-devel@gnu.org; Sat, 10 Nov 2007 21:11:32 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Iqwfm-00048k-My
	for grub-devel@gnu.org; Sat, 10 Nov 2007 21:11:18 +0100
Date: Sat, 10 Nov 2007 21:11:18 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071110201118.GB15633@thorin>
References: <20070905184109.GA30281@thorin> <87lk96c7t7.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87lk96c7t7.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: detecting other versions of SmartFirmware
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
X-List-Received-Date: Sat, 10 Nov 2007 20:11:36 -0000

On Sat, Nov 10, 2007 at 06:46:28PM +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > 2007-09-05  Robert Millan  <rmh@aybabtu.com>
> >
> >         * kern/powerpc/ieee1275/cmain.c (grub_ieee1275_test_flag): Detect
> >         SmartFirmware version updates (as released by Sven Luther), and avoid
> >         setting GRUB_IEEE1275_FLAG_NO_PARTITION_0 or
> >         GRUB_IEEE1275_FLAG_0_BASED_PARTITIONS unless the running version is
> >         known broken.
> 
> This doesn't break anything, right?  In that case we better have this
> applied soon :-)

It was already.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


