Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kdcfq-0000PI-7a
	for mharc-grub-devel@gnu.org; Wed, 10 Sep 2008 23:16:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kdcfo-0000OD-AJ
	for grub-devel@gnu.org; Wed, 10 Sep 2008 23:16:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kdcfm-0000Ny-Es
	for grub-devel@gnu.org; Wed, 10 Sep 2008 23:16:47 -0400
Received: from [199.232.76.173] (port=32768 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kdcfm-0000Nv-9I
	for grub-devel@gnu.org; Wed, 10 Sep 2008 23:16:46 -0400
Received: from mail-gx0-f12.google.com ([209.85.217.12]:58258)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <geoff.karl@gmail.com>) id 1Kdcfm-0001tN-5E
	for grub-devel@gnu.org; Wed, 10 Sep 2008 23:16:46 -0400
Received: by gxk5 with SMTP id 5so15321269gxk.18
	for <grub-devel@gnu.org>; Wed, 10 Sep 2008 20:16:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=0GIhxjP1f0RVk4iF6RQD5Ulfd1qn4AFHh6Ez2fDiiC8=;
	b=w96w7fno7GNbzX/Iz8Jx8X2eiEorMdMze0u/TEhl9lvMg6tA4s0Lwrk4wSgMPOjpTI
	2Ps4Oi0qO56Gtdio1Berjkmr1zykSv4Hh08yAYe+qQ8xKYeFPhwaE4+EmZv0Mz48KfWo
	hS41XEk44Chq3/ZeF23L5lZJO5Og0sZD5/ZqI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=Njmq9esP2KeYsS6QFc8TSzbTCadBlr+Xpe4gDCUrpcXDIFhKbNV9txvqtwNvRlUl/a
	bGsuglCPRmMLau6CD1NPn2VNrdLxzqd/ZaIze/mvX2YDFGfG80VMtg0I8tDJAcYUw/zm
	jx026mebg6nhinhi5f39RR3/ebGSi4QAA9nl8=
Received: by 10.150.137.9 with SMTP id k9mr3232133ybd.44.1221103004993;
	Wed, 10 Sep 2008 20:16:44 -0700 (PDT)
Received: by 10.150.135.2 with HTTP; Wed, 10 Sep 2008 20:16:43 -0700 (PDT)
Message-ID: <78f747be0809102016y7a5a1208t632760e4ee8f0b5f@mail.gmail.com>
Date: Wed, 10 Sep 2008 20:16:43 -0700
From: "Geoff Karl" <geoff.karl@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: setting the system clock before launching operating system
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
X-List-Received-Date: Thu, 11 Sep 2008 03:16:49 -0000

Hi everyone.

I would like to be able to set the clock to a particular time
automatically before launching an operating system.

Anyone have any ideas if this can be done during the boot loader process?

thanks,

Geoff


