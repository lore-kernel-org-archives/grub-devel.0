Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5m8T-0004vz-S1
	for mharc-grub-devel@gnu.org; Mon, 09 Jun 2008 14:30:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5m8S-0004v4-Fc
	for grub-devel@gnu.org; Mon, 09 Jun 2008 14:30:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5m8Q-0004tj-Sa
	for grub-devel@gnu.org; Mon, 09 Jun 2008 14:30:28 -0400
Received: from [199.232.76.173] (port=47476 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5m8Q-0004tY-NK
	for grub-devel@gnu.org; Mon, 09 Jun 2008 14:30:26 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:42166)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K5m8Q-0007uZ-HD
	for grub-devel@gnu.org; Mon, 09 Jun 2008 14:30:26 -0400
Received: by ti-out-0910.google.com with SMTP id u5so622963tia.10
	for <grub-devel@gnu.org>; Mon, 09 Jun 2008 11:30:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=Jxu07v6hUrDVaqBi2uob0t7GRqPSlsIeDO3JIBjDL0o=;
	b=t6uG8b7zzoqmztKD83KQASaKddQQwBFN2+fKjVDDVOb1DHBRs17uaQKObLbOevx9mE
	KxOYMot2XRHhDJUK+mqPVG3aMyPqdMgDYi4/lU/I1rdEPwWRHWgC/jPBuWDzwGP1JI4c
	emb8EMHwwAzKS8KEvzMni5R66OYVaXaDiYClk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=HqJ0Nx0DTM48W3bwIbZeEsI4eoJbWcAB2JOwT1ryDQFN25vwRxG6mTUDdUmyRPHSCN
	zw565V3T8kmxeg0ayyhhaDk8KchkcimvSgwWnCQV/17t8Jj5Qw2K4DgzR00aR5lEGpKt
	b7uQDaI2CxFUtaBC4aNBnNN8WJj1I2mwZ1OHw=
Received: by 10.110.46.14 with SMTP id t14mr879273tit.22.1213036224625;
	Mon, 09 Jun 2008 11:30:24 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 9 Jun 2008 11:30:24 -0700 (PDT)
Message-ID: <ca0f59980806091130n679c5d6av7301ccc738d92699@mail.gmail.com>
Date: Tue, 10 Jun 2008 02:30:24 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1212975838.3863.35.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin> <1212904845.3071.52.camel@rd>
	<ca0f59980806072344mccc9ac6l7a3dcd0d41a6ba0e@mail.gmail.com>
	<1212907952.31548.2.camel@rd>
	<ca0f59980806080011w6859c047v54bf72f680893183@mail.gmail.com>
	<1212910148.14564.4.camel@rd>
	<ca0f59980806080449q1982d4f6r7d3f89b9abae9ac@mail.gmail.com>
	<1212950530.8619.7.camel@dv>
	<ca0f59980806081157v1d6fd59ducd9998c52a2196bc@mail.gmail.com>
	<1212975838.3863.35.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Mon, 09 Jun 2008 18:30:28 -0000

Hi,

It's a little strange, the journal seems normal, I wonder where does
it go wrong.

btw, can you use debugfs to gather more information. You can start it with

debugfs /dev/sda1

Then type in the command

logdump -a output_file

-- 
Bean


