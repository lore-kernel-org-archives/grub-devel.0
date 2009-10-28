Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3HUz-0001Mu-Q5
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2009 19:00:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3HUx-0001L5-Ig
	for grub-devel@gnu.org; Wed, 28 Oct 2009 19:00:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3HUs-0001HB-Vo
	for grub-devel@gnu.org; Wed, 28 Oct 2009 19:00:11 -0400
Received: from [199.232.76.173] (port=41816 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3HUs-0001Gw-GV
	for grub-devel@gnu.org; Wed, 28 Oct 2009 19:00:06 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:53454 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N3HUr-0006c9-VA
	for grub-devel@gnu.org; Wed, 28 Oct 2009 19:00:06 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N3HUq-0002DJ-BE
	for grub-devel@gnu.org; Thu, 29 Oct 2009 00:00:04 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N3HUp-0004U8-R0
	for grub-devel@gnu.org; Thu, 29 Oct 2009 00:00:03 +0100
Date: Thu, 29 Oct 2009 00:00:03 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091028230003.GB16736@thorin>
References: <1256769231.12048.16.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1256769231.12048.16.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] try to reread partition table in 10_linux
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
X-List-Received-Date: Wed, 28 Oct 2009 23:00:12 -0000

On Wed, Oct 28, 2009 at 11:33:51PM +0100, Felix Zielcke wrote:
> +if which sfdisk /dev/null ; then
> +  GRUB_DEVICE_DISK=`echo ${GRUB_DEVICE} | sed -e "s/[0-9]*$//"`
> +  sfdisk -R ${GRUB_DEVICE_DISK} 2>/dev/null
> +fi

s/[0-9]*$// doesn't catch all partition path layouts.  More heuristic
is needed for that (we have this in util/hostdisk.c), but duplicating it
doesn't sound like a good idea.

Can this be avoided altogether?  E.g. by telling Linux the partition path
instead, or by using another interface.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


