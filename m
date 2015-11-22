Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a0IGL-00059y-2c
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2015 19:12:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55835)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pgnet.dev@gmail.com>) id 1a0IGI-00059L-Q9
	for grub-devel@gnu.org; Sat, 21 Nov 2015 19:12:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pgnet.dev@gmail.com>) id 1a0IGF-0002pl-KU
	for grub-devel@gnu.org; Sat, 21 Nov 2015 19:12:10 -0500
Received: from mail-pa0-x22d.google.com ([2607:f8b0:400e:c03::22d]:34140)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pgnet.dev@gmail.com>) id 1a0IGF-0002ph-Dn
	for grub-devel@gnu.org; Sat, 21 Nov 2015 19:12:07 -0500
Received: by padhx2 with SMTP id hx2so153527871pad.1
	for <grub-devel@gnu.org>; Sat, 21 Nov 2015 16:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=to:reply-to:from:subject:message-id:date:user-agent:mime-version
	:content-type:content-transfer-encoding;
	bh=JtQ/UHXrdBkwdSokBIdLsXHz0u6ewCpNuWpZKiviXjE=;
	b=VAayg/mCavS8yUoL/KQkye0WbEKq1Y9VGCaSkj5QDoIe/GfN0eE6KrSSDpp6nNiXzG
	+WFV3DvuR4oX1utlsbqgvNc9rl4k0g/mYVoLphBVYWB3PQIXQuCBcQhRgHkCxmYyONzl
	z5W+aO8BLNuL4e0l8apTVs41bOzrfq2E8pTbYfiYTN5CfuX7BsKdQk8tSViz538BVSg0
	m5sONmkWU55lSfIGEpDbLJwBk5oSlVsPJhOY5+rJzsEzT4NQnZq7bLlBuV5TtYyS98q2
	qA1QpoyUMH7q1aaVTWWizmJ5/Z66qLzi6goqSURbLSSWoSKLbr6cRfYH5pcOCSpv1AXZ
	YWqw==
X-Received: by 10.68.242.105 with SMTP id wp9mr28046249pbc.49.1448151126307;
	Sat, 21 Nov 2015 16:12:06 -0800 (PST)
Received: from deskEdgar.presence-group.net
	(99-7-172-215.lightspeed.snmtca.sbcglobal.net. [99.7.172.215])
	by smtp.gmail.com with ESMTPSA id c1sm4881568pap.36.2015.11.21.16.12.05
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 21 Nov 2015 16:12:06 -0800 (PST)
To: grub-devel@gnu.org
From: PGNet Dev <pgnet.dev@gmail.com>
Subject: Grub2 documentation of the GRUB_CMDLINE_*XEN* parameters -- unclear.
	What's _intended_?
Message-ID: <56510884.8060908@gmail.com>
Date: Sat, 21 Nov 2015 16:12:52 -0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:42.0) Gecko/20100101
	Thunderbird/42.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::22d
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
X-List-Received-Date: Sun, 22 Nov 2015 00:12:11 -0000

Grub2 documentation @ 
https://www.gnu.org/software/grub/manual/grub.html#Configuration states

	...
	‘GRUB_CMDLINE_XEN’
	‘GRUB_CMDLINE_XEN_DEFAULT’

	    The values of these options are appended to the values of 
‘GRUB_CMDLINE_LINUX’ and ‘GRUB_CMDLINE_LINUX_DEFAULT’ for Linux and Xen 
menu entries.
	‘GRUB_CMDLINE_LINUX_XEN_REPLACE’
	‘GRUB_CMDLINE_LINUX_XEN_REPLACE_DEFAULT’

	    The values of these options replace the values of 
‘GRUB_CMDLINE_LINUX’ and ‘GRUB_CMDLINE_LINUX_DEFAULT’ for Linux and Xen 
menu entries.
	...

 From these docs. it's not clear which values get mapped to which grub 
entries.  One set 'appends', one set 'replaces'.  Are they exclusive of 
one another?

And, what specifically gets mapped to Xen kernel's "options=" parameter 
line?

E.g., a grub2-mkconfig-generated xen*.cfg takes the form

	# disclaimer
	[global]
	#default=

	[config.1]
	options= dom0_mem= ...
	kernel=vmlinuz-4.3.0-16.gff1dcd9-xen ...
	ramdisk=initrd-4.3.0-16.gff1dcd9-xen ...

whereas for a NON-xen grub*.cfg

	# disclaimer
	[global]
	#default=

	[config.1]
	kernel=vmlinuz-4.3.0-16.gff1dcd9-default ...
	ramdisk=initrd-4.3.0-16.gff1dcd9-default ...

there's NO "options=..." line.

The docs should clearly address which PARAMETERS map to the "options=" 
line, and which to the kernel=" line in the Xen case.

To get there -- What's intended, by designn, from development in these 
specific *XEN* cases?

