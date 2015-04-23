Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YlDqK-0001YW-RO
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2015 05:54:49 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37542)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlDqI-0001XQ-5C
	for grub-devel@gnu.org; Thu, 23 Apr 2015 05:54:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlDqG-0007fd-V7
	for grub-devel@gnu.org; Thu, 23 Apr 2015 05:54:45 -0400
Received: from mail-qc0-x235.google.com ([2607:f8b0:400d:c01::235]:34410)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlDqG-0007fY-R9
	for grub-devel@gnu.org; Thu, 23 Apr 2015 05:54:44 -0400
Received: by qcyk17 with SMTP id k17so6217779qcy.1
	for <grub-devel@gnu.org>; Thu, 23 Apr 2015 02:54:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Jy4nKY0LM5zaWqyDOB8ed3SOPClbFXf4NvDwV5OVxKA=;
	b=vyABeXvNPPrjsnVMNs4CasNVuPDv/7MJyMXa5UvtvmbuP9XXyMGs1S8PcEYUC2zPob
	yjDr6EUohKetcjTy5AHmL3bceK/ZM3Y6LHP2e9LrZX1QEp6zlHUA6AuZ1+rNOQq+hN24
	P68y7tidWjwxA4sv2LVr52yk9hhdyxSkGVtflndAcJGNQBc2IvPpG05c1GpxxovU+gVV
	9moICjyFShH3jm5WlfvQ696VwchdIlNNY7aK2TiiRH6F6kYjOLq9JX6uj8i6E3ScQ0Bk
	c8Wned+tbjQY1Rvk0n7FAV7b/S4T5m1hQtKP/foZxK9VldZejGeQgJ5YhOt3MkZ/NNDA
	VaAQ==
MIME-Version: 1.0
X-Received: by 10.140.89.200 with SMTP id v66mr2013560qgd.50.1429782884351;
	Thu, 23 Apr 2015 02:54:44 -0700 (PDT)
Received: by 10.140.142.207 with HTTP; Thu, 23 Apr 2015 02:54:44 -0700 (PDT)
In-Reply-To: <20150423094330.GA7326@aepfle.de>
References: <20150423080306.GA15265@aepfle.de>
	<CAA91j0XL3zt9PkyquuQ89oB-R1Hs+d=gKd3RQg6SC_iLQ-GBrQ@mail.gmail.com>
	<20150423094330.GA7326@aepfle.de>
Date: Thu, 23 Apr 2015 12:54:44 +0300
Message-ID: <CAA91j0Wc7U6ZzDpDy-fctsNEuDDwiGqLRTYXDxr4rtFXCPwNqw@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::235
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
X-List-Received-Date: Thu, 23 Apr 2015 09:54:47 -0000

On Thu, Apr 23, 2015 at 12:43 PM, Olaf Hering <olaf@aepfle.de> wrote:
> On Thu, Apr 23, Andrei Borzenkov wrote:
>
>> What I do not like is the possibility to blindly set any internal
>> variable (consider overriding of $prefix). I'd prefer to set variables
>> in separate namespace, like grub.arg.XXX=YYY for XXX=YYY argument and
>> let user figure out what to do with them.
>
> You mean if booted with 'boot hd:,grub foo=bar' a 'grub.arg.foo=bar'
> should be available?

yes.

