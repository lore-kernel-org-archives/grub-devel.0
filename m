Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GQSh5-0007bW-Jj
	for mharc-grub-devel@gnu.org; Thu, 21 Sep 2006 13:50:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GQSh4-0007aB-Mb
	for grub-devel@gnu.org; Thu, 21 Sep 2006 13:50:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GQSh2-0007WW-6Q
	for grub-devel@gnu.org; Thu, 21 Sep 2006 13:50:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GQSh1-0007WJ-P7
	for grub-devel@gnu.org; Thu, 21 Sep 2006 13:50:35 -0400
Received: from [69.60.117.155] (helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1GQSka-0002nX-DW
	for grub-devel@gnu.org; Thu, 21 Sep 2006 13:54:16 -0400
Received: from 138.red-62-57-141.user.auna.net ([62.57.141.138]
	helo=khazad.dyndns.org)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1GQSgl-00061J-UV
	for grub-devel@gnu.org; Thu, 21 Sep 2006 19:50:20 +0200
Received: from rmh by khazad.dyndns.org with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1GQSgq-0006rK-R2
	for grub-devel@gnu.org; Thu, 21 Sep 2006 19:50:24 +0200
Date: Thu, 21 Sep 2006 19:50:24 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060921175024.GB25993@khazad.dyndns.org>
References: <20060917210823.GA22994@khazad.dyndns.org>
	<20060917212558.GA23125@khazad.dyndns.org>
	<200609210359.30068.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200609210359.30068.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
User-Agent: Mutt/1.5.13 (2006-08-11)
Subject: Re: [PATCH] Linux I2O devices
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
X-List-Received-Date: Thu, 21 Sep 2006 17:50:39 -0000

On Thu, Sep 21, 2006 at 03:59:29AM +0200, Yoshinori K. Okuji wrote:
> On Sunday 17 September 2006 23:25, Robert Millan wrote:
> > For I2O we have /dev/i2o/hd[a-z][0-9].  There's also a big family of device
> > sets using this scheme (/dev/*/hd[a-z][0-9]).  Unless the second "if" can
> > be made the default option, we'll have to add knowledge of every of these
> > device paths here?
> 
> If you think we can make this ugly code simpler and more consistent, let me 
> know... Is there ever any rule in Linux?!

I think grub legacy did it right.  This is the code from lib/device.c:

  strcpy (dev, map[drive]);
  if (have_devfs ())
    {
      if (strcmp (dev + strlen(dev) - 5, "/disc") == 0)
        strcpy (dev + strlen(dev) - 5, "/part");
    }
  else
    {
      if ((strncmp (dev, "/dev/ataraid/", 13) == 0) ||
         (strncmp (dev, "/dev/rd/", 8) == 0))
        strcpy (dev + strlen(dev), "p");
    }
  sprintf (dev + strlen(dev), "%d", ((partition >> 16) & 0xFF) + 1);

There's a generic case that just appends partition suffix at the end.  I think
this covers the majority of cases, and grub2 doesn't have it.

I'll try to cook up something.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended for
spam harvesters.  Writing to it will get you added to my black list.


