Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JbNWQ-0002zH-80
	for mharc-grub-devel@gnu.org; Mon, 17 Mar 2008 18:09:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JbNWO-0002x6-6f
	for grub-devel@gnu.org; Mon, 17 Mar 2008 18:09:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JbNWM-0002us-B8
	for grub-devel@gnu.org; Mon, 17 Mar 2008 18:09:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JbNWL-0002uZ-V0
	for grub-devel@gnu.org; Mon, 17 Mar 2008 18:09:30 -0400
Received: from rv-out-0910.google.com ([209.85.198.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ardoric@gmail.com>) id 1JbNWL-0000ZE-Jt
	for grub-devel@gnu.org; Mon, 17 Mar 2008 18:09:29 -0400
Received: by rv-out-0910.google.com with SMTP id c27so5213948rvf.6
	for <grub-devel@gnu.org>; Mon, 17 Mar 2008 15:09:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=zRE2BGHPOdu/LxWYvGr/J6sjGJWfY+xRfd4wyR7W9GQ=;
	b=QmV/23nCrh1vbUn1Sjvd5sSUA6Ezwcs8MTlRVjpMmg+bmd7gfWiEgDuQxtOX5yA5710DKygEIZsPaTUZtMVziT00IpPbeHjdj2LQLFTlBtOcDW8jCYW7k6Kgp3YKyuUhHvmQFHFjCJFY7W2hgkrfK2SxymTdYUr7WRY/3t3rGVM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tdTFwFD5FHtY0IYb8Z7Nr25UiBghVwMOQfDfnOD0pmBLsJLqJ/TRco4XpSM5PVQ1HqeKYouiCkvpuO9yYWVcfbICeZUKK4j2PNyiqfwctZl6N+RbYxpEf99E8uC2GZg9DNDkeIV5JYcrU+IqIKv1xoHICbpzx2dD9xhSHPO7bLQ=
Received: by 10.141.18.14 with SMTP id v14mr563487rvi.171.1205791763934;
	Mon, 17 Mar 2008 15:09:23 -0700 (PDT)
Received: by 10.140.248.15 with HTTP; Mon, 17 Mar 2008 15:09:23 -0700 (PDT)
Message-ID: <b80f61010803171509o461b85bfqf4eed2ac3a8ae31d@mail.gmail.com>
Date: Mon, 17 Mar 2008 22:09:23 +0000
From: ardoRic <ardoric@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1205791169.12850.4.camel@thinix-laptop>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1205785592.12352.1.camel@thinix-laptop>
	<1205788836.7778.0.camel@dv> <1205791169.12850.4.camel@thinix-laptop>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Does grub have to write to the boot device to boot a system?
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
X-List-Received-Date: Mon, 17 Mar 2008 22:09:32 -0000

On Mon, Mar 17, 2008 at 9:59 PM, Paul Albrecht <albrecht@rdi1.com> wrote:
>
>  On Mon, 2008-03-17 at 17:20 -0400, Pavel Roskin wrote:
>  > On Mon, 2008-03-17 at 15:26 -0500, Paul Albrecht wrote:
>  > > Hi,
>  > >
>  > > A question: Does grub have to write to the boot device to boot a system?
>  >
>  > No.
>  >
>
>  I'm booting linux with grub and have setup a separate boot partition.
>  After I boot the system, I md5sum'ed the boot device and compared it
>  with one saved from a prior boot. They're always different.
>
>  Any idea why the md5sums for the boot device differ?
>

if it was mounted and it's not a read-only filesystem it's quite
probable that your OS changed something in the filesystem meta data.
Example would be updating last mount time.


