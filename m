Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K70Gy-00089P-82
	for mharc-grub-devel@gnu.org; Thu, 12 Jun 2008 23:48:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K70Gv-00089E-S1
	for grub-devel@gnu.org; Thu, 12 Jun 2008 23:48:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K70Gt-000892-G4
	for grub-devel@gnu.org; Thu, 12 Jun 2008 23:48:16 -0400
Received: from [199.232.76.173] (port=57171 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K70Gt-00088z-9P
	for grub-devel@gnu.org; Thu, 12 Jun 2008 23:48:15 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:63266)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K70Gs-00053C-Ip
	for grub-devel@gnu.org; Thu, 12 Jun 2008 23:48:15 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1155266tia.10
	for <grub-devel@gnu.org>; Thu, 12 Jun 2008 20:48:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=hYV8c7CU3VK0Y+LEa3I/B7XlW5gjenpJgEnzEsOz82s=;
	b=VDds7JQdF/iZ2z1WTtV3lANEHNb3fRCA/3OmQFrOsWfE7pMotA+f1s+5uhjKLEaCeE
	Gj8IVnetPmeMIMVT5n3k7sppH2Y6J9QhkrYRb4FWu5HvluPOzGSADn2thInNQnmef7sC
	ezuWRErnOU3Hqy8udK1ox5ul19CaolsFi6fDY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Bz+PnxIlM3Mbq+Y95CaxahcJpXppUI6yciT1XeQzpImleqgfbvu5J5vEy08S6q3IhR
	3jQJYWqOoVQHzSsRUAZh5uP9YfWuoi8MyysarOUOsFJZlv0aUWtyW4sqUs/vtR+fWkcB
	CyCkynjD2I2XhOUJjt29lMLlgGdyoSBqaosbo=
Received: by 10.110.46.3 with SMTP id t3mr1293987tit.33.1213328892463;
	Thu, 12 Jun 2008 20:48:12 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 12 Jun 2008 20:48:11 -0700 (PDT)
Message-ID: <ca0f59980806122048n799ef52eue7af82888e0f0fee@mail.gmail.com>
Date: Fri, 13 Jun 2008 11:48:11 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213287918.20094.4.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin>
	<ca0f59980806091130n679c5d6av7301ccc738d92699@mail.gmail.com>
	<ca0f59980806100016k4f1307a9y16a260aab94a7887@mail.gmail.com>
	<1213122389.2348.21.camel@dv>
	<ca0f59980806101151m34dcd9a0pd575051d6f01398e@mail.gmail.com>
	<1213138695.2345.4.camel@dv>
	<ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
	<20080612022223.4xwra53cw0go0s8w-cebfxv@webmail.spamcop.net>
	<ca0f59980806120251m7d3ef9cbq8c073079c983718f@mail.gmail.com>
	<1213287918.20094.4.camel@dv>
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
X-List-Received-Date: Fri, 13 Jun 2008 03:48:18 -0000

On Fri, Jun 13, 2008 at 12:25 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Thu, 2008-06-12 at 17:51 +0800, Bean wrote:
>
>> The call in grub_ext2_read_inode should be ok, blkoff would limit the
>> read access to within a block.
>
> You are right.  Now that we have grub_fshelp_read(), we don't need that
> code, so I'm removing it.  The block normalization should be done in one
> place.
>
>> Seems fine to me.
>
> Committed.
>
>>  grub_ext3_get_journal still have some issue, but I
>> can fix it after you commit it.
>
> Please go ahead.  And please take care of reiserfs if you can.

Hi,

After more thoughts, I think the current method still have problem.
grub_disk_read reads up to 8192 bytes at a time, which can be larger
than the block size. Unless all or none of the sectors in the same
block is mapped, we end up reading the wrong sector. So we need to do
the mapping inside grub_disk_read.

-- 
Bean


