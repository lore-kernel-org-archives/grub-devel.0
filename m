Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtNTE-0002xk-SW
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 10:49:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtNTC-0002wC-Pd
	for grub-devel@gnu.org; Mon, 13 Apr 2009 10:49:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtNT7-0002s3-PE
	for grub-devel@gnu.org; Mon, 13 Apr 2009 10:49:10 -0400
Received: from [199.232.76.173] (port=58957 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtNT7-0002rh-Gs
	for grub-devel@gnu.org; Mon, 13 Apr 2009 10:49:05 -0400
Received: from aybabtu.com ([69.60.117.155]:52826)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LtNT7-0002nT-2F
	for grub-devel@gnu.org; Mon, 13 Apr 2009 10:49:05 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LtNHf-0003uC-Sn
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:37:16 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LtNT4-0005o6-BC
	for grub-devel@gnu.org; Mon, 13 Apr 2009 16:49:02 +0200
Date: Mon, 13 Apr 2009 16:49:02 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090413144902.GB22165@thorin>
References: <1239629520.3747.28.camel@fz.local>
	<1239632779.3747.32.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1239632779.3747.32.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] fix grub-setup on kfreebsd by adding 0x10 to the
	sysctl ("kern.geom.debugflags") flags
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
X-List-Received-Date: Mon, 13 Apr 2009 14:49:11 -0000

On Mon, Apr 13, 2009 at 04:26:19PM +0200, Felix Zielcke wrote:
> +#ifdef __FreeBSD_kernel__

Unfortunately FreeBSD doesn't define __FreeBSD_kernel__, so we need
to check for both macros.

> +#if defined __FreeBSD_kernel__
> +  int sysctl_flags, sysctl_oldflags;
> +  size_t sysctl_size = sizeof (sysctl_flags);

You can add a `const' on this one.

> +  sysctl_flags = sysctl_oldflags |= 0x10;

Shouldn't this be "sysctl_oldflags | 0x10" ?

Btw you can avoid the two subsequent calls if sysctl_flags == sysctl_oldflags.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


