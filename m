Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K6jTJ-0004BE-LV
	for mharc-grub-devel@gnu.org; Thu, 12 Jun 2008 05:51:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K6jTH-00049t-Al
	for grub-devel@gnu.org; Thu, 12 Jun 2008 05:51:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K6jTD-00045m-Gq
	for grub-devel@gnu.org; Thu, 12 Jun 2008 05:51:54 -0400
Received: from [199.232.76.173] (port=54688 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K6jTD-00045b-Ar
	for grub-devel@gnu.org; Thu, 12 Jun 2008 05:51:51 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:50152)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K6jTC-0001CO-Jk
	for grub-devel@gnu.org; Thu, 12 Jun 2008 05:51:51 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1022086tia.10
	for <grub-devel@gnu.org>; Thu, 12 Jun 2008 02:51:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=KVJBW6AGIomIYpaawN1TwJO9soNtnKhXBSPOw7JtJ0Y=;
	b=cfZRDy578Baw6tid/qCG8DfZPDzJ2Ta7pvM4QO82bhB/GTfKmjcEhWOuO7vXpVZylG
	PkkWmY5M+TfmlmSz4B1nmcVNhzdcb9ua/8BSJQDxAeMK2GI/9Jgr8TbCG9OMV91vOz+f
	zq6xbv01/CyE2cpLahPrpYIE8ghUOnhXTnmSk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=VKX3+mAKXAEXYPSb/jAXOa48A/xZFuY44aBhTVVokRv08m2ms9Rt2qhdabuxZUQIF7
	WdGQzkIjJXBtJD4nalXikwR7qWUkTRDHllLghIEamHiR+sYom+Wg2LHgQz+XQ3UI5JLd
	hteAEs2I3cIkR5Rfk4Gj4yFu/N6GY9G+vmBGU=
Received: by 10.110.84.2 with SMTP id h2mr598113tib.47.1213264307396;
	Thu, 12 Jun 2008 02:51:47 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 12 Jun 2008 02:51:47 -0700 (PDT)
Message-ID: <ca0f59980806120251m7d3ef9cbq8c073079c983718f@mail.gmail.com>
Date: Thu, 12 Jun 2008 17:51:47 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080612022223.4xwra53cw0go0s8w-cebfxv@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin>
	<ca0f59980806081157v1d6fd59ducd9998c52a2196bc@mail.gmail.com>
	<1212975838.3863.35.camel@dv>
	<ca0f59980806091130n679c5d6av7301ccc738d92699@mail.gmail.com>
	<ca0f59980806100016k4f1307a9y16a260aab94a7887@mail.gmail.com>
	<1213122389.2348.21.camel@dv>
	<ca0f59980806101151m34dcd9a0pd575051d6f01398e@mail.gmail.com>
	<1213138695.2345.4.camel@dv>
	<ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
	<20080612022223.4xwra53cw0go0s8w-cebfxv@webmail.spamcop.net>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Thu, 12 Jun 2008 09:51:55 -0000

On Thu, Jun 12, 2008 at 2:22 PM, Pavel Roskin <proski@gnu.org> wrote:
> Quoting Bean <bean123ch@gmail.com>:
>
>> This should be all right, but we need to move the journal support from
>> fshelp.c to disk.c, anyone objects ?
>
> I've converted ext2.c.  The patch is attached.  The interface should be OK
> for reiserfs.  It looks like the call to grub_fshelp_map_block() from
> grub_ext2_read_inode() was also wrong.  I'm afraid there are some wrong
> places in reiserfs as well.

The call in grub_ext2_read_inode should be ok, blkoff would limit the
read access to within a block.

>
> I would like to commit the patch as soon as possible.  It's a serious issue,
> and we don't want to scare away potential testers and contributors.
>
> ChangeLog:
>        * fs/fshelp.c (grub_fshelp_read): New function.  Implement linear
>        disk read with journal translation.
>        * fs/ext2.c: Use grub_fshelp_read() instead of grub_disk_read().
>        * include/grub/fshelp.h: Declare grub_fshelp_read().

Seems fine to me. grub_ext3_get_journal still have some issue, but I
can fix it after you commit it.

-- 
Bean


