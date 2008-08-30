Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZP2n-0000ho-Ek
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 07:55:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZP2l-0000hF-SY
	for grub-devel@gnu.org; Sat, 30 Aug 2008 07:55:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZP2l-0000gi-0b
	for grub-devel@gnu.org; Sat, 30 Aug 2008 07:55:03 -0400
Received: from [199.232.76.173] (port=60242 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZP2k-0000ge-9E
	for grub-devel@gnu.org; Sat, 30 Aug 2008 07:55:02 -0400
Received: from aybabtu.com ([69.60.117.155]:42100)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KZP2j-0007eS-NT
	for grub-devel@gnu.org; Sat, 30 Aug 2008 07:55:01 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KZOst-0006sM-Qg
	for grub-devel@gnu.org; Sat, 30 Aug 2008 13:44:52 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KZP1J-0001IG-Q6
	for grub-devel@gnu.org; Sat, 30 Aug 2008 13:53:33 +0200
Date: Sat, 30 Aug 2008 13:53:33 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080830115333.GF16775@thorin>
References: <87prnuw7tl.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87prnuw7tl.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] USB Support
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
X-List-Received-Date: Sat, 30 Aug 2008 11:55:04 -0000

On Wed, Aug 27, 2008 at 09:56:22PM +0200, Marco Gerards wrote:
> Index: disk/usbms.c
> ===================================================================
> --- disk/usbms.c	(revision 0)
> +++ disk/usbms.c	(revision 0)

I think 'usbms' is a cryptic name.  I'd personally prefer something more
explicit, like 'usb_storage' or so.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


