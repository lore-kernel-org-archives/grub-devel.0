Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEUxe-0006xr-9I
	for mharc-grub-devel@gnu.org; Thu, 03 Jul 2008 15:59:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEUxc-0006xL-2E
	for grub-devel@gnu.org; Thu, 03 Jul 2008 15:59:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEUxa-0006x6-MG
	for grub-devel@gnu.org; Thu, 03 Jul 2008 15:59:19 -0400
Received: from [199.232.76.173] (port=59389 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEUxa-0006x3-Gj
	for grub-devel@gnu.org; Thu, 03 Jul 2008 15:59:18 -0400
Received: from rv-out-0708.google.com ([209.85.198.246]:48480)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KEUxa-00042s-6A
	for grub-devel@gnu.org; Thu, 03 Jul 2008 15:59:18 -0400
Received: by rv-out-0708.google.com with SMTP id k29so1098704rvb.6
	for <grub-devel@gnu.org>; Thu, 03 Jul 2008 12:59:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=UsQ5v3koy0wbC2N1bHaXnRAhvu1m1Xzcwcp3lmuj9m0=;
	b=tHNZ8VZTC5ma7io+NaHj9uASHkHkvWHM24cnFIvjvg4xnL6gaoDfvXlhS5eIRDH5f/
	rlvI+VlwQOtHACOvHBJz6AVwngtN4W0zqXpGsjLu7w1QMELz5XdPccxobPyJTv/bBBU/
	q9X4rqZ42AOxjFQguDknfQY/mQqJiyYkwLiAM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=T0FZbYxr2tmcQEWps/y1DdNIs9VzOy5QqAytwYqn0L+iv+cXqdHbBzeWZCTI0++4WB
	iLLj2ChW7WU7rjt4RE4jUNr9qdrp8DQEVRlFHF6IAd1skq8dIcr1Vc4MpotMMkbKEJMH
	41TXXR0AI9SKWk1mQuMR6CLBwF9GmVXQLTLbw=
Received: by 10.140.171.18 with SMTP id t18mr79672rve.22.1215115156919;
	Thu, 03 Jul 2008 12:59:16 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Thu, 3 Jul 2008 12:59:16 -0700 (PDT)
Message-ID: <ca0f59980807031259u45db8185k9964b1e7c5d02ac1@mail.gmail.com>
Date: Fri, 4 Jul 2008 03:59:16 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <486D2A85.304@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807020639k4df0aa77r910560938b198284@mail.gmail.com>
	<486D2A85.304@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] LZMA support in i386-pc kernel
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
X-List-Received-Date: Thu, 03 Jul 2008 19:59:20 -0000

On Fri, Jul 4, 2008 at 3:37 AM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> by the way, is LZMA decoding slow enough to be noticable on old machines,
> every boot time? (say, more than 1 second to decode core.img?)

The code is highly optimized for size, speed may hurt a little bit.
But anyway, today's machine should have no problem with it. Besides,
the time spent to load font file or a true color splash image may well
exceed it

-- 
Bean


