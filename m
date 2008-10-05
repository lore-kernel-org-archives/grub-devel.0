Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KmRDt-0003wT-Hb
	for mharc-grub-devel@gnu.org; Sun, 05 Oct 2008 06:52:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KmRDr-0003w2-Ea
	for grub-devel@gnu.org; Sun, 05 Oct 2008 06:52:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KmRDp-0003vC-Ep
	for grub-devel@gnu.org; Sun, 05 Oct 2008 06:52:22 -0400
Received: from [199.232.76.173] (port=44564 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KmRDp-0003v5-8b
	for grub-devel@gnu.org; Sun, 05 Oct 2008 06:52:21 -0400
Received: from aybabtu.com ([69.60.117.155]:52923)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KmRDp-0005vq-4h
	for grub-devel@gnu.org; Sun, 05 Oct 2008 06:52:21 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KmR07-00045X-Ea
	for grub-devel@gnu.org; Sun, 05 Oct 2008 12:38:11 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KmRBn-0003mR-W0
	for grub-devel@gnu.org; Sun, 05 Oct 2008 12:50:16 +0200
Date: Sun, 5 Oct 2008 12:50:15 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081005105015.GA5541@thorin>
References: <20080828111405.GD8224@gagh.ehv.newtec.eu>
	<1219922711.4598.49.camel@fz.local>
	<20080829090019.GA6721@gagh.ehv.newtec.eu>
	<87wshzhkh7.fsf@xs4all.nl> <1220476513.21922.7.camel@fz.local>
	<20080909130351.GB6969@gagh.ehv.newtec.eu>
	<20080923082929.GA7205@gagh.ehv.newtec.eu>
	<1222160281.4118.1.camel@fz.local> <20080924094517.GA6973@thorin>
	<20080930123436.GA8865@gagh.ehv.newtec.eu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080930123436.GA8865@gagh.ehv.newtec.eu>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub 1.96 svn 20080813 and circular lvm2 metadata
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
X-List-Received-Date: Sun, 05 Oct 2008 10:52:23 -0000

On Tue, Sep 30, 2008 at 02:34:36PM +0200, Hans Lambermont wrote:
> Robert Millan wrote on 20080924:
> 
> > On Tue, Sep 23, 2008 at 10:58:01AM +0200, Felix Zielcke wrote:
> >> Am Dienstag, den 23.09.2008, 10:29 +0200 schrieb Hans Lambermont:
> >>> The new patch was sent to the list 2 weeks ago.
> >>> (See http://lists.gnu.org/archive/html/grub-devel/2008-09/msg00210.html )
> >>> Is there anything else that is needed ?
> >> For me personally it looks fine, but it would be good if Marco has a
> >> look over it and unfornatunately he doestn't have much free time now.
> > So let's put him in CC.
> 
> My email address I put in the changelog proposal will stop working soon, so
> here's a new one that'll last longer :
> 
> This is intended for the Changelog :
> 
> 2008-09-09  Hans Lambermont  <hans@lambermont.dyndns.org>
> 
>        * disk/lvm.c (grub_lvm_scan_device): Allocate buffer space for the
>        circular metadata worst case scenario. If the metadata is circular
>        then copy the wrap in place.
>        * include/grub/lvm.h: Add GRUB_LVM_MDA_HEADER_SIZE, from the LVM2
>        project lib/format_text/layout.h
>        Circular metadata bug found and patch debugged by
>        Jan Derk Gerlings  <jan.derk.gerlings@newtec.eu>
> 
> The address of Jan Derk will stop working too, I'll send an new one as
> soon as I have it.

Hi,

I checked this in, but ommitted Jan's address, since it will stop working as
you said.

Thanks!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


