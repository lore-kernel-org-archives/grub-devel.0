Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JS1rA-0001ep-2U
	for mharc-grub-devel@gnu.org; Wed, 20 Feb 2008 22:12:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JS1r8-0001cp-Hw
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:12:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JS1r7-0001aC-1f
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:12:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JS1r6-0001a5-Qb
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:12:16 -0500
Received: from ti-out-0910.google.com ([209.85.142.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JS1r6-0006mA-BA
	for grub-devel@gnu.org; Wed, 20 Feb 2008 22:12:16 -0500
Received: by ti-out-0910.google.com with SMTP id a20so1428296tia.10
	for <grub-devel@gnu.org>; Wed, 20 Feb 2008 19:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=ZkE96C8NPjA9J1kXDvdLHndyPJTxOsjNvcBY1AapdnU=;
	b=vKaLhRYfpXdU9vNBciO8aBiva57gXqjHWry3eWKCAVWLktvWsqd3lQE9GokvDXyC+lT5pL9vAiPocF81T7SZiygl1NRzBrH+3QTjN5ZV3mGiqOJrOHBo9ULrPSOL4emgcDSuddzc5AIHBcVCnDUL5ds6m2qvLdpBCiYIjTI4F7Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=DGqLU6ZVn6fDTgISDlDCvWJQSnBVTC3vluIfRgNetJl0uDUtB1LytylEEZ7eT8LulsNaK4hEVbBEvpGKySBrno8FoBTT5tFHUVBgvWJQ6TjJMkWD+KE6+d9T4I/0WSVZY64fKlCiY6ID6/QG9+xJGOIkrz86UXtIvRGSVHCHcZ4=
Received: by 10.110.73.3 with SMTP id v3mr6407466tia.27.1203563534098;
	Wed, 20 Feb 2008 19:12:14 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Wed, 20 Feb 2008 19:12:14 -0800 (PST)
Message-ID: <ca0f59980802201912r50a60a3ct3ef847b6d74c7c1b@mail.gmail.com>
Date: Thu, 21 Feb 2008 11:12:14 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200802202237.23419.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802171107y7fdf8cf1xb6d93c46dea10c1e@mail.gmail.com>
	<ca0f59980802171434g7d383de7tdc5f53b997bee6e9@mail.gmail.com>
	<ca0f59980802171525k2f27af0do8942da7d3168bed@mail.gmail.com>
	<200802202237.23419.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Journal support for ext2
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
X-List-Received-Date: Thu, 21 Feb 2008 03:12:18 -0000

On Thu, Feb 21, 2008 at 5:37 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Monday 18 February 2008 00:25, Bean wrote:
>  > Some adjustment in this patch: as the get_block function is only used
>  > when journal type is GRUB_FSHELP_JOURNAL_TYPE_FILE, i move it to
>  > grub_fshelp_journal instead of using it as a parameter for
>  > grub_fshelp_map_block. also add changelog for reiserfs.c.
>
>  Thanks for your effort. However, I don't like one part. It is about types.
>  Although I understand why you did this way, it is not a good thing that you
>  use "int" for block addressing. This is a fundamental issue in fshelp.
>  Because of this, filesystem support is not 64-bit safe.
>
>  I don't urge you to fix everything, but please don't increase the mess.

Ok, perhaps i can change all the block type to grub_uint64_t while i'm
fixing this ?

-- 
Bean


