Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHlDH-0004p8-BK
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 14:24:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHlDF-0004mN-72
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:24:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHlDD-0004jW-BV
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:24:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHlDD-0004jH-6b
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:24:39 -0500
Received: from nz-out-0506.google.com ([64.233.162.235])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHlDD-0002AP-5q
	for grub-devel@gnu.org; Wed, 23 Jan 2008 14:24:39 -0500
Received: by nz-out-0506.google.com with SMTP id f1so1796061nzc.21
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 11:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=2UyuhZatRhwDYJvppKxVKN/W39TNpfnjh2ic8MIKWC4=;
	b=olIfWlFN7Y5Sp7z47kmYtHjHFtMlvOx+Kl7bK9hoeVm0cGHRfX/TXzxR8e/oNEpLgVYf/iQ6iKN4eo/Fe9ufK8mEOxlrl7V2oM8rAHjz8gBO7dU8rpxUHwNzMO14oev189AeZr8/3cXIcFzLCQzGSZdzIBL+RgeQcvg6ijWMo38=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=GriUgSTJ/26TSOnm40P7UZScO1Vg5/LfA0VA1DaKaaTx5tfWfLvDys50LyEblrw5snUOxwbn2ps9L1mCU6a7+s6CPknxefpGu0VPc7/xXR7VabfxCOduJ0cc4bmz38VuUnzNl0bYpBhQQeaqD46CDUHNvEYXG1KJiZ17wPGOLdU=
Received: by 10.140.136.1 with SMTP id j1mr6581489rvd.233.1201116277596;
	Wed, 23 Jan 2008 11:24:37 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Wed, 23 Jan 2008 11:24:37 -0800 (PST)
Message-ID: <ca0f59980801231124u3f01c4fbv9eaf53f11cf4b358@mail.gmail.com>
Date: Thu, 24 Jan 2008 03:24:37 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080123191449.GB15742@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712290105m2565457dx56ce59b5debfeedb@mail.gmail.com>
	<20071230134824.GB21397@thorin> <20080120232435.GB16365@thorin>
	<ca0f59980801212025l719a6f00rff20417ba3022328@mail.gmail.com>
	<20080122135757.GA11484@thorin> <873asoudkm.fsf@xs4all.nl>
	<ca0f59980801230818r7978a084o8c75de8ff6269795@mail.gmail.com>
	<ca0f59980801231101k146c19e8g3a305a20f6b630a2@mail.gmail.com>
	<20080123191449.GB15742@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] memdisk plus lnxboot extension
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
X-List-Received-Date: Wed, 23 Jan 2008 19:24:41 -0000

On Jan 24, 2008 3:14 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, Jan 24, 2008 at 03:01:33AM +0800, Bean wrote:
> > On Jan 24, 2008 12:18 AM, Bean <bean123ch@gmail.com> wrote:
> > > On Jan 23, 2008 4:54 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> > > > When is this feature useful?  Can you give an example?  More features
> > > > can mean more bugs, more maintainance work, etc.  If the feature is
> > > > not worthwhile for more than one person, I am not sure if it should be
> > > > included.  Perhaps a better explaination of the problem to solve,
> > > > instead of what the patch does might help here.
> > >
> > > the most important usage of external initrd is to overcome the size
> > > limit of core.img.
> >
> > this is the new patch, now no need to modify grub-mkimage, use cat
> > just as before.
>
> Well..  even though I still don't see the motivation, I'm less concerned about
> this if it's just added to lnxboot.img.
>
> > +VARIABLE(grub_memdisk_image_addr)
> > +     .long   0
>
> I recall you said use of this variable could be avoided ?

This variable can't be avoided. it's used by grub_arch_memdisk_addr to
return the address of initrd. however, i can copy initrd to the
location to make it look like core.img load it, but that means an
extra memory copy.


-- 
Bean


