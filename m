Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHG7d-0008QU-GQ
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2008 05:12:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHG7b-0008Oc-Sd
	for grub-devel@gnu.org; Tue, 22 Jan 2008 05:12:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHG7Z-0008M1-56
	for grub-devel@gnu.org; Tue, 22 Jan 2008 05:12:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHG7Y-0008Lm-SX
	for grub-devel@gnu.org; Tue, 22 Jan 2008 05:12:44 -0500
Received: from nz-out-0506.google.com ([64.233.162.237])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHG7Z-0001KY-0b
	for grub-devel@gnu.org; Tue, 22 Jan 2008 05:12:45 -0500
Received: by nz-out-0506.google.com with SMTP id f1so1320427nzc.21
	for <grub-devel@gnu.org>; Tue, 22 Jan 2008 02:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=1ZzDkjw/Uk4cpIU5fpsl59DENXgSaEbRhp1qnrblfKU=;
	b=WC2/GEpWtIlw0ufQJLzb7YCMZPqxr0d9REVXQr/1IluE/1X2+x3yhUhIyFDALZFsp/qhKEI8GQ3B4ov+VIFrxpCCOYd8XPzFweZnab7eLuxJ/zdLVXhZoTIOaAU8nJznzWBODNBugF2kiN4irYKNKyfc9x46RC7eQvkCxbfssa0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=GGVkphMTlljULFg+JEfrmXnx+ELyJedXlJ0Vp+Zy4OOQK3H6FX9Ar3H6nhFgaiM9tAaPWVRkgPdiW9Bd5VWr5JOPQcvZl224ErRn5UMmwBOZ8w188Vf7QUG7t4QkFAY4XnSfrFCmSuTGBJorBqesM8IbTWuxOQm5YYmlxMShVJk=
Received: by 10.110.32.9 with SMTP id f9mr3310658tif.33.1200996762703;
	Tue, 22 Jan 2008 02:12:42 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Tue, 22 Jan 2008 02:12:42 -0800 (PST)
Message-ID: <ca0f59980801220212k61782777m7f319a1fd903a862@mail.gmail.com>
Date: Tue, 22 Jan 2008 18:12:42 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1200967267.32578.40.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080121165209.GA2557@thorin> <1200937626.4686.17.camel@dv>
	<20080121210903.GD15119@thorin> <1200967267.32578.40.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub_cpio_find_file() finds unexisting files (Re: [PATCH]
	memdisk + grub-mkrescue)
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
X-List-Received-Date: Tue, 22 Jan 2008 10:12:48 -0000

On Jan 22, 2008 10:01 AM, Pavel Roskin <proski@gnu.org> wrote:
>
> On Mon, 2008-01-21 at 22:09 +0100, Robert Millan wrote:
> > On Mon, Jan 21, 2008 at 12:47:06PM -0500, Pavel Roskin wrote:
> > >
> > > I've tested the patch, and it seems to be OK, although I was surprised
> > > to see an empty menu on startup.  Perhaps a command line would be more
> > > appropriate in absence of grub.cfg?
> >
> > I wanted to send a new mail about this, and then forgot.
> >
> > This is because of a bug in cpio.mod.  The menu code thinks grub.cfg is
> > present due to grub_cpio_find_file() returning here:
> >
> >       if (!hd.name[0])
> >         {
> >           *ofs = 0;
> >           return GRUB_ERR_NONE;
> >         }
> >
> > but I'm too clueless about tar format to figure this out.
>
> I guess the meaning of GRUB_ERR_NONE is confusing (no file vs. no
> error), and the return value of grub_cpio_find_file() is not well
> defined.
>
> Perhaps it should be GRUB_ERR_FILE_NOT_FOUND instead.

you're right, i didn't notice this previously.

-- 
Bean


