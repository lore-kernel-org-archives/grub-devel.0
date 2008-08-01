Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOuRa-0007Tc-To
	for mharc-grub-devel@gnu.org; Fri, 01 Aug 2008 09:13:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOuRY-0007R5-OF
	for grub-devel@gnu.org; Fri, 01 Aug 2008 09:13:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOuRW-0007PO-0M
	for grub-devel@gnu.org; Fri, 01 Aug 2008 09:13:15 -0400
Received: from [199.232.76.173] (port=51250 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOuRV-0007OU-5p
	for grub-devel@gnu.org; Fri, 01 Aug 2008 09:13:13 -0400
Received: from aybabtu.com ([69.60.117.155]:56702)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KOuRU-0007Xu-SG
	for grub-devel@gnu.org; Fri, 01 Aug 2008 09:13:13 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KOuKc-0007x8-O3
	for grub-devel@gnu.org; Fri, 01 Aug 2008 15:06:07 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KOuQM-0003PX-0B
	for grub-devel@gnu.org; Fri, 01 Aug 2008 15:12:02 +0200
Date: Fri, 1 Aug 2008 15:12:01 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080801131201.GB12405@thorin>
References: <1217445082.23034.22.camel@fz-deb.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1217445082.23034.22.camel@fz-deb.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Add support for /dev/md/N style mdraid devices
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
X-List-Received-Date: Fri, 01 Aug 2008 13:13:17 -0000

On Wed, Jul 30, 2008 at 09:11:22PM +0200, Felix Zielcke wrote:
> +      else if (os_dev[7] == '/' && os_dev[8] >= '0' && os_dev[8] <= '9')
> +	{
> +	  memcpy (grub_dev, os_dev + 5, 2);
> +	  memcpy (grub_dev + 2, os_dev + 8, 5);
> +	  grub_dev[7] = '\0';
> +	}

This looks fine, but I'd suggest to avoid hardcoding numbers when possible.  So
if you're adding 5 because that's the size of "/dev/", I think it's a good idea
to use sizeof("/dev/")-1, and so on.  This way the code is much easier to
understand IMHO.

(yes, I know the existing code above yours doesn't do this, but i think it's
a good idea to push for higher quality standards anyway ;-))

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


