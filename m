Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCEVT-0004DB-CY
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 08:28:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCEVR-0004BL-4d
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:28:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCEVQ-0004Ao-BE
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:28:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCEVQ-0004Aj-6g
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:28:36 -0500
Received: from py-out-1112.google.com ([64.233.166.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JCEVQ-00087D-0d
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:28:36 -0500
Received: by py-out-1112.google.com with SMTP id u52so10677457pyb.1
	for <grub-devel@gnu.org>; Tue, 08 Jan 2008 05:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=EYHDcwTbNxYriJnRqEHurRMzUYngdHqS7TDj4bDjRkg=;
	b=UDYoPCzHAgdA8FPWvewhbjV+KlHkvRjabqHkKMkcP90hsLR2qPfXBBNXnw9Sbf9mGOEpga8Fn9xMxb65QMn5x1iXzvTGzHhl/eOwfGgOfz3fSr7bw1L1ZKS+E0+GjLVtLmXyXblfes/ns0sf4Hob/dXESePpJwMqy67NCjzZKpo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=E277fZLzGUgojCwt2MN976S7Cjj1xHpP74qXAIO6/NzMBlFEFb5aHHP6CsVp7p/sZgsJUTHSbbo9Loq2qQamgPFRtZhDer+t8JDYWwXJduJ+l4yDx4Q0paRZ6TSW/lkHEZvBB3bcyczKgJU3tHyZVK5ccOAbuqfb6zQTqH9FDr0=
Received: by 10.35.41.12 with SMTP id t12mr21071431pyj.0.1199798915477;
	Tue, 08 Jan 2008 05:28:35 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Tue, 8 Jan 2008 05:28:35 -0800 (PST)
Message-ID: <ca0f59980801080528w2b254850m52d7ecd11f9c4979@mail.gmail.com>
Date: Tue, 8 Jan 2008 21:28:35 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1199798453.7601.17.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: LVM on debian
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
X-List-Received-Date: Tue, 08 Jan 2008 13:28:37 -0000

On Jan 8, 2008 9:20 PM, Martin Braure de Calignon <braurede@free.fr> wrote:
>
> On mar, 2008-01-08 at 21:11 +0800, Bean wrote:
> > I think the most likely command to cause the error is
> >
> > font (mainvg-usr)/share/grub/unicode.pff
> > or
> > terminal gfxterm
>
> I think 'font' line can't work because font are on my /usr, and /usr is
> LVM and lvm module is not loaded... But I though grub2 know how to deals
> with it.
> You're patch for the parser is on the cvs or svn or git (I don't know
> which one you use)

It's here:

http://lists.gnu.org/archive/html/grub-devel/2007-12/msg00204.html

-- 
Bean


