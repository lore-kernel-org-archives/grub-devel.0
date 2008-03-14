Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ja393-0008Ji-Af
	for mharc-grub-devel@gnu.org; Fri, 14 Mar 2008 02:11:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ja391-0008JS-Vp
	for grub-devel@gnu.org; Fri, 14 Mar 2008 02:11:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ja390-0008J7-H2
	for grub-devel@gnu.org; Fri, 14 Mar 2008 02:11:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ja390-0008J0-AF
	for grub-devel@gnu.org; Fri, 14 Mar 2008 02:11:54 -0400
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1Ja38z-0002xq-Tm
	for grub-devel@gnu.org; Fri, 14 Mar 2008 02:11:54 -0400
Received: from ti-out-0910.google.com ([209.85.142.185])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ja38y-0005u9-Qg
	for grub-devel@gnu.org; Fri, 14 Mar 2008 02:11:53 -0400
Received: by ti-out-0910.google.com with SMTP id a20so1435450tia.10
	for <grub-devel@gnu.org>; Thu, 13 Mar 2008 23:11:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=kEZ/+nn3o3POZCL3tsjywf6U1UKuG46uZXT/0urG01o=;
	b=EOanTjaOJ+ITtIB7+ujenFeEMF5zKtHohr321u4+iFrt7lrI+hwvHUMI4QYgl9FiiYeAzWNcUAncvv5vhZR2XN383MzSUahJdmPVTfZ5mg6tgM6JyOB12QgHQ0O4vnGnixU9wBhygwNiPO7fQms3RcWblQm2KJAs04VUZ5Dc2Yo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=UFlDDvnNJ4u/Vh+ir356QooQpEQk9v20UAV0HxRwdhTuObxensrbr2GUqjfpvUrLASmj7khWY9wgEXCQYeLq3cOIi3kwbRcaaMbzPjMfPpQ6WdkMIbXN1PCnBGXPt216oZQ/Pew+LD9a706hMem/pe+2Bcif66o3rDxZlAiJszM=
Received: by 10.110.46.14 with SMTP id t14mr3375710tit.16.1205475108469;
	Thu, 13 Mar 2008 23:11:48 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Thu, 13 Mar 2008 23:11:48 -0700 (PDT)
Message-ID: <ca0f59980803132311r36b3ac48h15cfebfcaed684fd@mail.gmail.com>
Date: Fri, 14 Mar 2008 14:11:48 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980803050924v779f67a2x86c7564653423e46@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802171107y7fdf8cf1xb6d93c46dea10c1e@mail.gmail.com>
	<200802202237.23419.okuji@enbug.org>
	<ca0f59980802201912r50a60a3ct3ef847b6d74c7c1b@mail.gmail.com>
	<200802212216.56602.okuji@enbug.org>
	<ca0f59980803050924v779f67a2x86c7564653423e46@mail.gmail.com>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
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
X-List-Received-Date: Fri, 14 Mar 2008 06:11:56 -0000

On Thu, Mar 6, 2008 at 1:24 AM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
>  I have converted all block type in fshelp to grub_disk_addr_t, the
>  file system driver should be 64-bit enabled by now.

Any comment ? i would like to check it in if there is no objection.

-- 
Bean


