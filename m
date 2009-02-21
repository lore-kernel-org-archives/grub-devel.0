Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LaraR-00066A-5K
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 08:08:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LaraP-000652-DZ
	for grub-devel@gnu.org; Sat, 21 Feb 2009 08:08:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LaraL-00061j-PB
	for grub-devel@gnu.org; Sat, 21 Feb 2009 08:08:04 -0500
Received: from [199.232.76.173] (port=49055 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LaraL-00061V-Gx
	for grub-devel@gnu.org; Sat, 21 Feb 2009 08:08:01 -0500
Received: from aybabtu.com ([69.60.117.155]:54310)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LaraL-0006X0-4m
	for grub-devel@gnu.org; Sat, 21 Feb 2009 08:08:01 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LarTp-0006wi-60
	for grub-devel@gnu.org; Sat, 21 Feb 2009 14:01:17 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LaraI-0004DK-7Y
	for grub-devel@gnu.org; Sat, 21 Feb 2009 14:07:58 +0100
Date: Sat, 21 Feb 2009 14:07:58 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090221130758.GE16068@thorin>
References: <497F303B.30608@gmail.com> <497F78D2.8000706@nic.fi>
	<200901272030.33342.bsd@makefile.in>
	<200902091506.40161.bsd@makefile.in>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200902091506.40161.bsd@makefile.in>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub 2 command : uppermem (patch proposal)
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
X-List-Received-Date: Sat, 21 Feb 2009 13:08:05 -0000

On Mon, Feb 09, 2009 at 03:06:39PM -0500, Bandan wrote:
> This description is wrt grub-legacy and I 
> will soon follow up with my observations with grub2.

Hi,

Please try with GRUB 2 first.  GRUB Legacy is not maintained anymore.

In particular, the problem you describe is unlikely to affect the multiboot
loader, as the relocation process makes it very flexible.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


