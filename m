Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKCBc-0001Z6-8b
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 07:37:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKCBa-0001YU-Dn
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:37:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKCBZ-0001Y1-HX
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:37:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKCBZ-0001Xy-A0
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:37:01 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JKCBZ-0000Co-3I
	for grub-devel@gnu.org; Wed, 30 Jan 2008 07:37:01 -0500
Received: by py-out-1112.google.com with SMTP id u52so267656pyb.1
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 04:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=hqQ44U4GCoQlJ51Kwi69BUXBoMlE97Krzrd0T4CaO2M=;
	b=T1XnzvRMKzsEOn6SssrGSvW7sA3e3SXtELpPeGbprH182iAb/WAON5W4nK/xsfG6H/EFvU8qu2Xdm0j4aQhG7qn0BnSqtMGZHUyoQRTFOan9eoY96bapkybNsHuqnEyzmPvoG4vYNY6zmcTK2kB1wAzLdiviylb/ZLRRloDQ/A0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=wOL+STynYtz+EuA2nj91Jq8hmXMNfk+5BcWiX32kR1+4bjRcTBD7Dcn7VT2+un0iQUc9ICdqa9HOmLa74Mk1QeqFTokdSx2bs6RZWQxnEMSzKcTB8Xq38cBUEMqVEa/3cbVZmrHsFF06c9YsGz3MmGnVmjRPcGi/o1LVjeajOPA=
Received: by 10.110.8.5 with SMTP id 5mr17042tih.53.1201696618885;
	Wed, 30 Jan 2008 04:36:58 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Wed, 30 Jan 2008 04:36:58 -0800 (PST)
Message-ID: <ca0f59980801300436t1675975fme1c6a897ea2657ee@mail.gmail.com>
Date: Wed, 30 Jan 2008 20:36:58 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87ve5bjz2j.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080129122733.GA24823@thorin>
	<20080129155021.GG18831@tufnell.london.poggs.net>
	<20080129183005.GC12993@thorin> <479F8A02.9050901@poggs.co.uk>
	<20080129212257.GA4487@thorin> <479F9B60.1080509@poggs.co.uk>
	<20080129213911.GA4954@thorin>
	<ca0f59980801292311q4240d378ue86399033f1d3a1f@mail.gmail.com>
	<ca0f59980801300217n748009abvfe4d3327c9f93136@mail.gmail.com>
	<87ve5bjz2j.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2 resets machine when reading from an xfs filesystem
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
X-List-Received-Date: Wed, 30 Jan 2008 12:37:02 -0000

On Jan 30, 2008 8:08 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
>
> Bean <bean123ch@gmail.com> writes:
>
> > I figure it out, the problem is caused by nested function:
> >
> > int call_hook (grub_uint64_t ino, char *filename)
> >
> > it would take 3 registry to pass the parameter ! (2 for ino), so %ecx
> > will be overwritten agian.
> >
> > NESTED_FUNC_ATTR doesn't help, because there is only 2 parameters
> > here, so you need to use  __attribute__ ((regparm (1))) explicitly.
> >
> > diff --git a/fs/xfs.c b/fs/xfs.c
> > index b3154c7..0e5f323 100644
> > --- a/fs/xfs.c
> > +++ b/fs/xfs.c
> > @@ -306,9 +306,9 @@ grub_xfs_iterate_dir (grub_fshelp_node_t dir,
> >                               grub_fshelp_node_t node))
> >  {
> >    struct grub_fshelp_node *diro = (struct grub_fshelp_node *) dir;
> > -  auto int call_hook (grub_uint64_t ino, char *filename);
> > +  auto int __attribute__ ((regparm(1))) call_hook (grub_uint64_t ino,
> > char *filename);
> >
> > -  int call_hook (grub_uint64_t ino, char *filename)
> > +  int __attribute__ ((regparm(1))) call_hook (grub_uint64_t ino, char
> > *filename)
> >      {
> >        struct grub_fshelp_node *fdiro;
>
> Do you have a more generic solution to this?  Something that can be
> compared with NESTED_FUNC_ATTR?  This is an i386 only bug...

perhaps define NESTED_FUNC_ADDR2 as __attribute__ ((regparm(1)))  ?

> Besides that, XFS is still not finished as BTrees are not yet
> supported.  So big files/directories cannot be accessed yet :-/

i'll check this out later.

-- 
Bean


