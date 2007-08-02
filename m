Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IGfOJ-0007HN-Oh
	for mharc-grub-devel@gnu.org; Thu, 02 Aug 2007 14:27:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IGfOI-0007HI-7s
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:27:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IGfOD-0007H5-R1
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:27:16 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IGfOD-0007H2-M6
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:27:13 -0400
Received: from py-out-1112.google.com ([64.233.166.177])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IGfOD-000731-BN
	for grub-devel@gnu.org; Thu, 02 Aug 2007 14:27:13 -0400
Received: by py-out-1112.google.com with SMTP id f31so1159486pyh
	for <grub-devel@gnu.org>; Thu, 02 Aug 2007 11:27:12 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=WgDB4t1myYOfymMLzgviuK160rRA6S/kBUKHNqCPMHxJR68Mx+e+j/ZvEKVoaNWTuzzxKUP7P18Aq8h26JQmfhevqcku104kibhZ3gFLg1I4Vrup9nFy7HvOs/1uDOtxANYH0UzwtEeivLX2jt11DBND2qbUCfiL20XbMHf7oRY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=CLcuKupfHz0YDJcrhMWtj66fYUIuCeHXK/YD4o+IUElSNaazFf1JfQDZ9mo6PiL3rnlLwMDzHeXWmNKgXGEUeSMrZ/ZonOqnbsNCSfpX0L2Dtx3gfby53xnMB+19w82Qmw5k5q41kaf9l66SyMPaW6nyELy0rtbXM9e+ovwdgMs=
Received: by 10.65.116.10 with SMTP id t10mr3726549qbm.1186079231557;
	Thu, 02 Aug 2007 11:27:11 -0700 (PDT)
Received: by 10.64.48.11 with HTTP; Thu, 2 Aug 2007 11:27:11 -0700 (PDT)
Message-ID: <ca0f59980708021127s511ddc30gac69d47d1ec0d3cf@mail.gmail.com>
Date: Fri, 3 Aug 2007 02:27:11 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87wswd98c8.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980707310129x128a532eua54fe29b29899bf5@mail.gmail.com>
	<87y7gwg7w6.fsf@xs4all.nl>
	<ca0f59980707310500v5e68159cm72486be15a55a59c@mail.gmail.com>
	<87k5sgg42g.fsf@xs4all.nl>
	<ca0f59980707310646o3d1b251bg4acf1fe26081908f@mail.gmail.com>
	<87wswd98c8.fsf@xs4all.nl>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: Problem with the blocklist command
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
X-List-Received-Date: Thu, 02 Aug 2007 18:27:18 -0000

On 8/3/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> Bean <bean123ch@gmail.com> writes:
>
> > On 7/31/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> >> Yes, I was afraid of that...  Can you make a patch+changelog of this
> >> so it can be fixed in CVS?
> >
> > Ok, i basicly change read_hook in grub_disk and grub_file, then fix
> > the warning. see if it works.
>
> Do you mean that this patch was not tested?  Can you please verify
> that this patch works before I commit this?
>

I have tested the blocklist command in fat, ntfs and ext2 partition,
the result seems fine. I didn't try the other fs, but I guess they'll
be ok.

> BTW, your changelog entry came without the header, but I can fix that
> before committing.
>

Thanks.



-- 
Bean


