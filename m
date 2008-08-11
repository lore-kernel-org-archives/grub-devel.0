Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSerw-00071g-UT
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 17:24:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KServ-0006yd-Bt
	for grub-devel@gnu.org; Mon, 11 Aug 2008 17:23:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSert-0006vH-KO
	for grub-devel@gnu.org; Mon, 11 Aug 2008 17:23:58 -0400
Received: from [199.232.76.173] (port=39271 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSert-0006v4-GL
	for grub-devel@gnu.org; Mon, 11 Aug 2008 17:23:57 -0400
Received: from aybabtu.com ([69.60.117.155]:40348)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KSers-0000i5-Up
	for grub-devel@gnu.org; Mon, 11 Aug 2008 17:23:57 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KSejw-0007Ew-6p
	for grub-devel@gnu.org; Mon, 11 Aug 2008 23:15:44 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KSeqf-0002HO-Ed
	for grub-devel@gnu.org; Mon, 11 Aug 2008 23:22:41 +0200
Date: Mon, 11 Aug 2008 23:22:41 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080811212241.GB6883@thorin>
References: <1218454936.4035.19.camel@fz.local> <20080811142856.GB15950@thorin>
	<1218473418.6939.23.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1218473418.6939.23.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] just skip over invalid/unsupported RAID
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
X-List-Received-Date: Mon, 11 Aug 2008 21:23:59 -0000

On Mon, Aug 11, 2008 at 06:50:18PM +0200, Felix Zielcke wrote:
> Am Montag, den 11.08.2008, 16:28 +0200 schrieb Robert Millan:
> > GRUB_MOD_INIT(raid) could handle them just fine, with something like:
> > 
> >   grub_print_error ();
> >   grub_errno = GRUB_ERR_NONE;
> > 
> > if an error was found.
> > 
> 
> Thanks for your hint, this is now something I thought initially with the
> invalid BSD partitions.
> Showing an error but not aborting the whole thing.

IIRC, the difference is that with the invalid BSD partitions, rising errors
is ineffective as there can't be anyone to handle them (since we're inside
an iteration).

> I don't care much about the changelog, if you e.g. don't like the 2nd
> sentence then just remove it please on commit.
> 
> 
> 2008-08-11  Felix Zielcke  <fzielcke@z-51.de>
> 
>         * disk/raid.c (GRUB_MOD_INIT): Use grub_print_error() to show RAID 
>         errors and reset grub_errno. Do not give errors to the underlying layer.

That'd be the upper layer.  E.g.

   (normal mode)
        |
        V
(GRUB_MOD_INIT(raid))
        |
        V
(grub_raid_scan_device)


> +  grub_print_error();

Missing space here (before the parenthesis).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


