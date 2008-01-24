Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JI1g8-0005Hb-EL
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 07:59:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JI1g6-0005Ft-Lg
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:59:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JI1g3-0005Ca-Ot
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:59:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JI1g3-0005CL-GL
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:59:31 -0500
Received: from nz-out-0506.google.com ([64.233.162.233])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JI1g3-0007mJ-51
	for grub-devel@gnu.org; Thu, 24 Jan 2008 07:59:31 -0500
Received: by nz-out-0506.google.com with SMTP id f1so165499nzc.21
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 04:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=MlC4lhya/xye+Sxfp3YKO+tJeLHHE8G+wY0vfLKq/wc=;
	b=T6DHjYCBW034QT89nX4LTsoVKCv0hFvc8LzUKA6RgGMwwCrNz16gMUbT7hTX7VlJky8trJZctiSzcqTUMQenUoEuWzYX2+nU89HSW1cwLMEqXxdNV8Xeq5mFVIUPSeDZHUR0UtyXXyM0v37o+DzwR5pDunE8pyWUrLNaBsSLInY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Fg0D3vzV2Wc4dbUloDl2vjn3R5mzBbI6n0l1Kis22cfMYfRayf87/GBK80fgDZ8KupV4BMBQt8g6ZbYRMLI31MRPQX84eMzcYaGb/1LQUpvPQBqp4g7oUED6u11T9U/LmtHhnYFMr6NeLhx+s+qy60hxMRnS+IEVOt6WAA7n1GU=
Received: by 10.110.70.5 with SMTP id s5mr119235tia.8.1201179567814;
	Thu, 24 Jan 2008 04:59:27 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Thu, 24 Jan 2008 04:59:27 -0800 (PST)
Message-ID: <ca0f59980801240459k4f01b18elc231e05eb3e06d2e@mail.gmail.com>
Date: Thu, 24 Jan 2008 20:59:27 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87ve5j4e0k.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801111514r7198c934h2b6bafd1465bb4f@mail.gmail.com>
	<ca0f59980801112145o7dd6de5fy3972092ad201080b@mail.gmail.com>
	<ca0f59980801140912o56231ba1m370624854d132039@mail.gmail.com>
	<87d4rssu9h.fsf@xs4all.nl>
	<ca0f59980801231012y684cc181k712cb423c13d2064@mail.gmail.com>
	<87r6g7zkx3.fsf@xs4all.nl>
	<ca0f59980801240402g7b725aa0p463aefa24c95252b@mail.gmail.com>
	<87ve5j4e0k.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] PNG image reader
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
X-List-Received-Date: Thu, 24 Jan 2008 12:59:35 -0000

On Jan 24, 2008 8:14 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> It would be nice, not required.  I don't expect too much problems
> here...
>
> Perhaps a better approach would be possible to do a check after
> reading a size:
>
> int size = foo();
>
> Check the size of the file here
>
> while (size--)
> {
>   read pixels;
> }
>
>
png is compressed, it's not easy to separate the pixels.

> Or just check for grub_errno or so after reading the picture?

yes, after the picture is decoded, grub_errno is checked, if it's non
zero, the bitmap image will be deallocated.

-- 
Bean


