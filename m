Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJnHK-00047G-0r
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 05:01:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJnHG-00046i-DU
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:01:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJnHF-00046W-DC
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:01:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJnHE-00046T-SX
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:01:13 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJnHE-00074j-Hv
	for grub-devel@gnu.org; Tue, 29 Jan 2008 05:01:12 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJnHB-00017h-M0
	for grub-devel@gnu.org; Tue, 29 Jan 2008 11:01:11 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJnFS-0008LI-Dg
	for grub-devel@gnu.org; Tue, 29 Jan 2008 10:59:22 +0100
Date: Tue, 29 Jan 2008 10:59:22 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129095922.GA31756@thorin>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129051252.GA2504@saphi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080129051252.GA2504@saphi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: IA64 port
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
X-List-Received-Date: Tue, 29 Jan 2008 10:01:14 -0000

On Tue, Jan 29, 2008 at 06:12:52AM +0100, Tristan Gingold wrote:
> > > --- grub2.orig/fs/fat.c	2007-08-02 20:40:36.000000000 +0200
> > > +++ grub2/fs/fat.c	2008-01-28 16:29:57.000000000 +0100
> > > @@ -568,7 +568,7 @@ grub_fat_find_dir (grub_disk_t disk, str
> > >  		  continue;
> > >  		}
> > >  
> > > -	      if (grub_strcmp (dirname, filename) == 0)
> > > +	      if (grub_strcasecmp (dirname, filename) == 0)
> > >  		{
> > >  		  if (call_hook)
> > >  		    hook (filename, dir.attr & GRUB_FAT_ATTR_DIRECTORY);
> > > @@ -601,7 +601,7 @@ grub_fat_find_dir (grub_disk_t disk, str
> > >  	  if (hook (filename, dir.attr & GRUB_FAT_ATTR_DIRECTORY))
> > >  	    break;
> > >  	}
> > > -      else if (grub_strcmp (dirname, filename) == 0)
> > > +      else if (grub_strcasecmp (dirname, filename) == 0)
> > >  	{
> > >  	  if (call_hook)
> > >  	    hook (filename, dir.attr & GRUB_FAT_ATTR_DIRECTORY);
> > 
> > Why is this needed?  I'm not sure if it's good to exploit this "unreliability"
> > feature that fat provides us ;-)
> 
> On EFI, the prefix is extracted from an EFI path, whose case may not match
> the FAT entries.

Can you be more specific about this?  What do the specs say?  We wrote
/boot/grub ourselves via grub-install;  is an EFI-compliant firmware
allowed to actively mess up case in paths we provided?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


