Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U5Gvn-0007gD-Vk
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2013 09:33:59 -0500
Received: from eggs.gnu.org ([208.118.235.92]:51629)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <horserivers@gmail.com>) id 1U5Gvf-0007d0-Vo
	for grub-devel@gnu.org; Tue, 12 Feb 2013 09:33:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <horserivers@gmail.com>) id 1U5Gvd-0005iY-Ad
	for grub-devel@gnu.org; Tue, 12 Feb 2013 09:33:51 -0500
Received: from mail-pa0-f49.google.com ([209.85.220.49]:60565)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <horserivers@gmail.com>) id 1U5Gvd-0005iU-4l
	for grub-devel@gnu.org; Tue, 12 Feb 2013 09:33:49 -0500
Received: by mail-pa0-f49.google.com with SMTP id kp6so115067pab.36
	for <grub-devel@gnu.org>; Tue, 12 Feb 2013 06:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:mime-version
	:content-type:content-disposition:user-agent;
	bh=EWocxgwivGsn33VcV3TNLw9qdDdca+YEHC8GlTii3sk=;
	b=CvwhF9XITjqv8J9DLmaaVs8e+rEoQYLgwo759C6UJcUnQaZHC/ahLhqdfgAHvSpd/S
	x/Q60AP3JUJVa1d5KNn2RlheVcfMuvp8jwexk27CCxaaCSrE3VqTO5j/DI0e+Gn3HqaN
	v4Ob1gtxlEvq2zqJw+25qMrpjToIvY5+XemCLe1xIEHoLjh610xmBko7mf/DF7o+jo1u
	qgT02khmv5YhGFQC0GOWrvCoY7rd/B9D2e2yYXgu/GPO6UjY1GureRv2OMKqKnu3d9G0
	vb7yg7spOMuEMt6dcasCTm9DYllqWsARkkP8uguEQp10ztBpjczA8xoQAFW+DXdXwB3C
	xnvQ==
X-Received: by 10.66.83.136 with SMTP id q8mr52768298pay.83.1360679627905;
	Tue, 12 Feb 2013 06:33:47 -0800 (PST)
Received: from localhost ([118.186.140.16])
	by mx.google.com with ESMTPS id d1sm75470273pav.6.2013.02.12.06.33.44
	(version=TLSv1.1 cipher=RC4-SHA bits=128/128);
	Tue, 12 Feb 2013 06:33:46 -0800 (PST)
Date: Tue, 12 Feb 2013 12:49:30 +0800
From: horseriver <horserivers@gmail.com>
To: grub-devel@gnu.org
Subject: impossible physical address
Message-ID: <20130212044930.GM2433@debian.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.220.49
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Feb 2013 14:33:58 -0000

hi:)

  My grub is alwayes halting at $ip :0xfbc00185 .
  The memory paging mode is not set ,and the maximum of memory is 64M,
  So I think this address can not be accessed .

  my question is grub is running at paging mode or non-paging mode ?

  Does this address be normally producted ?

thanks!

