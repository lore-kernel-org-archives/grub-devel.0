Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KNP3o-0006B3-Rn
	for mharc-grub-devel@gnu.org; Mon, 28 Jul 2008 05:30:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KNP3g-00064w-Se
	for grub-devel@gnu.org; Mon, 28 Jul 2008 05:30:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KNP3d-0005z9-LZ
	for grub-devel@gnu.org; Mon, 28 Jul 2008 05:30:22 -0400
Received: from [199.232.76.173] (port=39972 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KNP3c-0005xy-HG
	for grub-devel@gnu.org; Mon, 28 Jul 2008 05:30:20 -0400
Received: from aybabtu.com ([69.60.117.155]:38040)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KNP3b-0006zh-Vt
	for grub-devel@gnu.org; Mon, 28 Jul 2008 05:30:20 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KNOx9-0004qv-Qa
	for grub-devel@gnu.org; Mon, 28 Jul 2008 11:23:40 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KNP2b-0002Ss-IF
	for grub-devel@gnu.org; Mon, 28 Jul 2008 11:29:17 +0200
Date: Mon, 28 Jul 2008 11:29:17 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080728092917.GA9449@thorin>
References: <pan.2008.07.05.12.32.03@robots.org.uk>
	<20080712152800.GB5235@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080712152800.GB5235@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Found two disks with the same number 0?!?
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
X-List-Received-Date: Mon, 28 Jul 2008 09:30:27 -0000

On Sat, Jul 12, 2008 at 05:28:00PM +0200, Robert Millan wrote:
> 
> Any comments on this?  I'm inclined to remove the check (or disable it, or
> turn it into a warning), but I'd like to hear what everyone else thinks
> first.

I just turned it into a grub_dprintf() warning.

> On Sat, Jul 05, 2008 at 12:32:05PM +0000, Sam Morris wrote:
> > On my raid1-using system, I get the following error at boot:
> > 
> >   error: Found two disks with the number 0?!?
> > 
> > Robert Millan suggested I apply a patch to print out the two disks with 
> > this problem; they are (hd1,2) and (hd3,2).
> > 
> > If I comment out this check then I can boot normally. Robert things GRUB 
> > is being too conservative here; perhaps this check should be removed?
> > 
> > Index: disk/raid.c
> > ===================================================================
> > --- disk/raid.c	(revision 1691)
> > +++ disk/raid.c	(working copy)
> > @@ -440,18 +440,6 @@
> >  
> >  	  return 0;
> >  	}
> > -  
> > -      if (array->device[sb.this_disk.number] != NULL)
> > -	{
> > -	  /* We found multiple devices with the same number. Again,
> > -	     this shouldn't happen.*/
> > -
> > -	  grub_error (GRUB_ERR_BAD_NUMBER,
> > -		      "Found two disks with the number %d?!?",
> > -		      sb.this_disk.number);
> > -
> > -	  return 0;
> > -	}
> >      }
> >  
> >    /* Add an array to the list if we didn't find any.  */
> > 
> > 
> > -- 
> > Sam Morris
> > http://robots.org.uk/
> >  
> > PGP key id 1024D/5EA01078
> > 3412 EA18 1277 354B 991B  C869 B219 7FDB 5EA0 1078
> > 
> > 
> > 
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> > 
> 
> -- 
> Robert Millan
> 
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What good is a phone call… if you are unable to speak?
> (as seen on /.)
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


