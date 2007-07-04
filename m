Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1I6BO5-0001r1-FT
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2007 16:23:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1I6BO3-0001qZ-Lr
	for grub-devel@gnu.org; Wed, 04 Jul 2007 16:23:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1I6BO2-0001qB-H4
	for grub-devel@gnu.org; Wed, 04 Jul 2007 16:23:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1I6BO2-0001q5-9x
	for grub-devel@gnu.org; Wed, 04 Jul 2007 16:23:42 -0400
Received: from ug-out-1314.google.com ([66.249.92.171])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1I6BO1-00022x-UW
	for grub-devel@gnu.org; Wed, 04 Jul 2007 16:23:42 -0400
Received: by ug-out-1314.google.com with SMTP id 34so415287ugf
	for <grub-devel@gnu.org>; Wed, 04 Jul 2007 13:23:41 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=sH+CwGOjpaDTOgXRLLBPZGzxy6ORKrGz1rsat7qh8ZZ9jWX2e2LMQX/AZsjiEXf1WqmAxh1oPYUi1nDRftIN4jXFemqDvzb80akMMPffYM6Djq/EkEJpqCKVdOugfHkOW1QYKpHeb1sasNe4gJKXGnyYqofSIbSzKaLPphraFNQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=uWQSIZE4g8Q4DLWa6OG930Ks1iEJfbBnUmwCVKTL0UzSbeOl10WE2TPyqKSfRHXQ3IiKep11EVHOMFtKBuJoLjofZSMzJBGeXpYXuY4ouZvjCMrb279SMkjV9b/NadT/WruNEMesGpzqMcUrWyQPRfspU2bxYArf9qpnAyx1lyg=
Received: by 10.78.160.2 with SMTP id i2mr4318640hue.1183580620518;
	Wed, 04 Jul 2007 13:23:40 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Wed, 4 Jul 2007 13:23:40 -0700 (PDT)
Message-ID: <8c0c43de0707041323k5e73ebeft87cc09b0820ed6c6@mail.gmail.com>
Date: Wed, 4 Jul 2007 16:23:40 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200707042140.15118.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <200707042140.15118.okuji@enbug.org>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: GPL version 3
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
X-List-Received-Date: Wed, 04 Jul 2007 20:23:43 -0000

On 04/07/07, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> Given the fact that nobody is really willing to maintain GRUB Legacy, we need
> to consider which is more important, migrating to GPLv3, or keeping it easy
> to backport fixes to GRUB Legacy from GRUB 2. I myself prefer to migrate to
> GPLv3, and just forget about GRUB Legacy, of which I have been dreaming all
> the time. But I think it would be fair to ask others' opinions before making
> the decision.

This sounds like the best alternative. However, we have to think for
how long other people (e.g. distros) will use GRUB Legacy. So, I think
we should choose a milestone that will essentially mark the time when
GRUB Legacy is no longer maintained, such as when the first stable
version of GRUB 2 gets released, or when 'x' distros convert to
GRUB2... After that milestone, GRUB 2 would be free to move on to
GPLv3, without concern for GRUB Legacy...

That being said, we also need to encourage distros to migrate away
from GRUB Legacy, and what other better incentive than no longer
maintaining GRUB Legacy?


-- 
Alex Roman <alex.roman@gmail.com>


