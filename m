Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHmmQ-0008Tu-1q
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 16:05:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHmmO-0008Oq-1m
	for grub-devel@gnu.org; Wed, 23 Jan 2008 16:05:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHmmL-0008Ha-Dd
	for grub-devel@gnu.org; Wed, 23 Jan 2008 16:05:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHmmL-0008HL-A3
	for grub-devel@gnu.org; Wed, 23 Jan 2008 16:05:01 -0500
Received: from py-out-1112.google.com ([64.233.166.176])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHmmK-0008By-Q2
	for grub-devel@gnu.org; Wed, 23 Jan 2008 16:05:00 -0500
Received: by py-out-1112.google.com with SMTP id u52so3526645pyb.1
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 13:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=QVuF0ZAvOHcWFbbYg3Ot5nGZSNq0RlRZveGKScmdDoM=;
	b=q/uwiXtzw7MqU83wiDQY4YeD4NCX9jHKRUdRIdvprSCTs8IE3dsMSx+y9DMcJiaw6B2ghdL2+yEyrOBbitCG6umLVV4fr5SZ34O40myBG5XtscgaGm7lNXgkPbD/OsOsbF/SloukuohOkOeapF2DEMOCpCdlJ5UlARZ57pebo8U=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=LRUeOOwvN2QVXffwPZpcqXsxTS2nG30Dvk5Fctr4ZjS6ZN+WkA4suPgTfQ1wOydK8QKuvhbtx6vS3clrE/Tu1RejVA19VJgzpVUNnRNZyi7v2NuIIybvLNAlNTA0c0193R2gNJcb+3x3RavDL1tcqJyjWUPko5YIbWEmtruCtEw=
Received: by 10.140.177.15 with SMTP id z15mr6672513rve.128.1201122296870;
	Wed, 23 Jan 2008 13:04:56 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Wed, 23 Jan 2008 13:04:56 -0800 (PST)
Message-ID: <ca0f59980801231304q41a25f54q4db1bafa20a2ceab@mail.gmail.com>
Date: Thu, 24 Jan 2008 05:04:56 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080123201534.GA25534@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712290105m2565457dx56ce59b5debfeedb@mail.gmail.com>
	<20080120232435.GB16365@thorin>
	<ca0f59980801212025l719a6f00rff20417ba3022328@mail.gmail.com>
	<20080122135757.GA11484@thorin> <873asoudkm.fsf@xs4all.nl>
	<ca0f59980801230818r7978a084o8c75de8ff6269795@mail.gmail.com>
	<ca0f59980801231101k146c19e8g3a305a20f6b630a2@mail.gmail.com>
	<20080123191449.GB15742@thorin>
	<ca0f59980801231124u3f01c4fbv9eaf53f11cf4b358@mail.gmail.com>
	<20080123201534.GA25534@thorin>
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
X-List-Received-Date: Wed, 23 Jan 2008 21:05:04 -0000

On Jan 24, 2008 4:15 AM, Robert Millan <rmh@aybabtu.com> wrote:
> The region where memdisk is normally put has no size limit, only the core
> image itself does.  Why not load it at the same address?

I just check, the lzo decompression will overwrite the area, so we
can't copy initrd there.

-- 
Bean


