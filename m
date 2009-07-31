Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWucL-00019X-0Y
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 12:06:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWucJ-00018v-9a
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:05:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWucE-00017R-Fo
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:05:58 -0400
Received: from [199.232.76.173] (port=46916 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWucE-00017E-A0
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:05:54 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:53911 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MWucD-0006va-36
	for grub-devel@gnu.org; Fri, 31 Jul 2009 12:05:54 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MWuc6-0000RC-L6
	for grub-devel@gnu.org; Fri, 31 Jul 2009 16:05:46 +0000
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MWuc6-0003ue-4T
	for grub-devel@gnu.org; Fri, 31 Jul 2009 18:05:46 +0200
Date: Fri, 31 Jul 2009 18:05:46 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090731160546.GF14675@thorin>
References: <1248617131.25072.13.camel@fz.local>
	<20090728181234.GI32726@thorin> <1248857003.3729.0.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1248857003.3729.0.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] use UUID to map system devices to grub devices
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
X-List-Received-Date: Fri, 31 Jul 2009 16:05:59 -0000

On Wed, Jul 29, 2009 at 10:43:23AM +0200, Felix Zielcke wrote:
> Am Dienstag, den 28.07.2009, 20:12 +0200 schrieb Robert Millan:
> > On Sun, Jul 26, 2009 at 04:05:31PM +0200, Felix Zielcke wrote:
> > > As requested by Robert on IRC, this is a split from my dmraid patch.
> > > On dmraid devices HDIO_GETGEO returns 0 for all fields, so the current
> > > way of grub_util_biosdisk_get_grub_dev just can't work.
> > > So I use blkid to get the UUID of the device and then a new nested
> > > function to find out the grub device like search does.
> > > 
> > > I think this is with intent from the kernel that it just returns 0's.
> > > Maybe it just can't distinguish between a device mapper setup which goes
> > > over multiple partitions or harddisks of different size not from one
> > > which goes only over complete harddisks with same size like in dmraid
> > > Hm but even if, I think it wouldn't help in case of RAID != 1. Sector
> > > count could be > then last sector of one disk or not?
> > 
> > I keep thinking this is an overkill solution.  We should to discuss more about
> > what's the problem we need to fix, and only ressort to this if we have no
> > other choice.
> > 
> 
> The problem is how do we map a device file to a grub device.
> Especially BSD partitions which only have numbers under Linux?
> I don't know how the devices are called under BSD.

What does grub device mean in this context?  If we're strictly in util/ land,
any arbitrary map will do as long as it's consistent.

If we're in both places, we already avoid making assumptions that there will
be consistency between them, so we don't need to make them now.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


