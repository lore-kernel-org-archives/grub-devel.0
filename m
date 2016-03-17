Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1agWTP-0004sD-4H
	for mharc-grub-devel@gnu.org; Thu, 17 Mar 2016 07:52:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49330)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agWTN-0004ri-1Y
	for grub-devel@gnu.org; Thu, 17 Mar 2016 07:52:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agWTM-0000Fu-2U
	for grub-devel@gnu.org; Thu, 17 Mar 2016 07:52:12 -0400
Received: from mail-io0-x233.google.com ([2607:f8b0:4001:c06::233]:36409)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1agWTL-0000Ep-Uh
	for grub-devel@gnu.org; Thu, 17 Mar 2016 07:52:12 -0400
Received: by mail-io0-x233.google.com with SMTP id g184so38326042ioa.3
	for <grub-devel@gnu.org>; Thu, 17 Mar 2016 04:52:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to;
	bh=6p9vrnToD0nOejfgqeWb2foSu76mAT9eSH4PRes7wew=;
	b=T+c4mcr8HrRVs4lsYvesAdQQTbFjAaZ2nzH9rHL23A/RE2VKyfozRJWsSK1UJb5HG2
	Yz5ofTB5hoD70Zi3NJkwU2OrYuiWv0G2yAMHvwh/xi508jIVc4nH4Nf6ETUulQzc482s
	TRKYNpKWXnH7mo8BAh7T/L7ES+r15D91CwRrR6tqpfo8LdC5H1VXCzHDwnN4cGnV3EzI
	2qPQdZqCsBUeISDvXx/4JTkcTyh23KZrvlEP4noVA0Kr8UwVbXxyd6+/1iIfMrVm1fsF
	pVGF1ePCncSDrU8F2eBqT5p9s7ZkSNWei5bhlqelKy9q7eSW22mMvPCq0uPS+ipnWHQ4
	jLoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=6p9vrnToD0nOejfgqeWb2foSu76mAT9eSH4PRes7wew=;
	b=i4enmTMdzeRI6RlclJdXe+ypArNhCJXia/LC76WGfY8D6g9AhVlodNIo6LmhIe5V6x
	qa9rXlf6FKZ7mCPyE5/KTRa7RAK5OwgYw2Zx3XAiMF4Crl0VUfjh40odjy9yAg0TJnl8
	WINOUklVhe0V+01qkoGBFOp1WretQjlwUUBT9BSmARLNRsrNqpk0C8/gC9eUORj8O3S4
	BtH6DxzoOPXBHq9BzozmRycrR1TQBR1WhoygpS4C6YYzJmwOOwD7nHnX65p+j1wrNXnO
	75jBJ8w6hfpVMG5iI+gs8+rPnzxVSa6rgdfrDtJvEYv++SHkC4H26WTE0xlWtZtiOhxn
	ghuw==
X-Gm-Message-State: AD7BkJItURJPkQ0GIbJMAvFYjoO+X4mIPR8GFktiynYr26JpjWYrZgiodPJoAFEsz+oth1SJi3A3PBveqpm8bw==
MIME-Version: 1.0
X-Received: by 10.107.148.202 with SMTP id w193mr10338516iod.82.1458215531422; 
	Thu, 17 Mar 2016 04:52:11 -0700 (PDT)
Received: by 10.107.164.38 with HTTP; Thu, 17 Mar 2016 04:52:11 -0700 (PDT)
Date: Thu, 17 Mar 2016 14:52:11 +0300
Message-ID: <CAA91j0Wrxjm=jgjCzKVK-1HqW_Gs7HQXk9JdEicMzzjaJrWEvA@mail.gmail.com>
Subject: soft-float test fails on gcc 4.4
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::233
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
X-List-Received-Date: Thu, 17 Mar 2016 11:52:14 -0000

I noticed on CentOS

[root@catsp-cent ~]# gcc --version
gcc (GCC) 4.4.6 20120305 (Red Hat 4.4.6-4)
Copyright (C) 2010 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.


gcc: unrecognized option '-Xclang'
gcc: unrecognized option '-Xclang'
gcc: unrecognized option '-no-implicit-float'
configure:25075: $? = 0
configure:25082: result: -msoft-float -Xclang -msoft-float -Xclang
-no-implicit-float

Which adds this string to compiler options. Not have idea how to fix
it right now.

