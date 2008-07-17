Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KJInU-0000iu-Sd
	for mharc-grub-devel@gnu.org; Wed, 16 Jul 2008 22:00:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KJInS-0000iU-VD
	for grub-devel@gnu.org; Wed, 16 Jul 2008 22:00:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KJInP-0000i3-Fh
	for grub-devel@gnu.org; Wed, 16 Jul 2008 22:00:42 -0400
Received: from [199.232.76.173] (port=38194 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KJInP-0000i0-CK
	for grub-devel@gnu.org; Wed, 16 Jul 2008 22:00:39 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:22620)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KJInO-00020n-Rd
	for grub-devel@gnu.org; Wed, 16 Jul 2008 22:00:39 -0400
Received: by ti-out-0910.google.com with SMTP id u5so2853770tia.10
	for <grub-devel@gnu.org>; Wed, 16 Jul 2008 19:00:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Wjpx2dOHskyLb96sZ4/RX/IvF3ZbDqzxt7KPncbJKr8=;
	b=RbpqVs7ePA6G83xz5ZEi1XuEIDkn/kO6+NiMV79RGABdOtojIKc/IUrhb4puLT9IDF
	lBOwRYkdzDyYYFFGRhC+zmK6m5T4ZHpWeX1eXs8mVCiWXyIDIPZC40yiIajJxn8Whbf8
	oExsPZFEzsfk7Tu1iNE1FQeIR2+rlH+Hmb//M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=VRUYIXSHq19jWqJs1ux1mzk/gJkQ36WExcFzxyg6gtmi/ciNzj7KFP2Ej9L4jesDT5
	bMJLuS+p3ZXLf+Kcwqca6SIUh1FyrqgMXKT6rkSDd95mbfDicJ0IM+d1JSGCbf1z+4ni
	lT+aF4QRwuaweV/nLd6WcOB0DPpAtChlmpwQM=
Received: by 10.110.47.17 with SMTP id u17mr605477tiu.49.1216260035695;
	Wed, 16 Jul 2008 19:00:35 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 16 Jul 2008 19:00:35 -0700 (PDT)
Message-ID: <ca0f59980807161900h1de9189ei1b1880b38d39fb8e@mail.gmail.com>
Date: Thu, 17 Jul 2008 10:00:35 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <94a0ccbc0807160707k36c5f908q147a474e25fe8d5b@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <94a0ccbc0807160707k36c5f908q147a474e25fe8d5b@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: GRUB2 cannot mount correct NTFS-partition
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
X-List-Received-Date: Thu, 17 Jul 2008 02:00:43 -0000

On Wed, Jul 16, 2008 at 10:07 PM, Oleg Strikov <oleg.strikov@gmail.com> wrote:
> Hi!
> I get strange problem, using grub2-current (and last releases as well)
> - ntfs partition cannot be mounted due to incorrect MFT size. After
> grub_printf() debug i collect some data:
> MFT_SIZE = 1968 (too big!) = cluster_per_mft (246) * spc (8)
> It looks like incorrect value :( but i get the same result on number
> of my ntfs partitions.
> Partitions can be mounted in linux/windows without any problems.
>
> What data should i collect to fully describe my problem?
> Thanks!

Hi,

cluster_per_mft  is a signed number, 246 = -10, so size of mft is
actually 2^10 = 1024, which is the default value. Your problem should
be caused by something else.

-- 
Bean


