Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YlFUL-0002nZ-07
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2015 07:40:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42134)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlFUI-0002lD-Kk
	for grub-devel@gnu.org; Thu, 23 Apr 2015 07:40:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlFUH-0003fn-Ki
	for grub-devel@gnu.org; Thu, 23 Apr 2015 07:40:10 -0400
Received: from mail-qc0-x22f.google.com ([2607:f8b0:400d:c01::22f]:35919)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlFUH-0003ff-GU
	for grub-devel@gnu.org; Thu, 23 Apr 2015 07:40:09 -0400
Received: by qcpm10 with SMTP id m10so7252176qcp.3
	for <grub-devel@gnu.org>; Thu, 23 Apr 2015 04:40:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=nnIn7872ruYGCUol0pMSBQFRywbE16OtkSFznIQ2ie8=;
	b=yn1y9LJF+O2s1qZFHcacj4Zl0I2ozHHModUI97qfVUv4kcNxolmg+uEmh2Kh5Dp/6H
	n6TjuwO0Pc66p179tXmrCb2Z9xQEnroinc6a+2Il5zFvDRDL0Rv++SKfYSlVlYgXEurQ
	VoewnuArd0OA0hW8fJi70UJy+VuJQZbDrZt/0Q+lZYz/dl37FipdckzcFrH+eK2B3CYH
	vnfRmXlkOvLc9TaLnhzcj+hdeupeLCc7vufy84BWh9Rr5BmBglqkn4IsPeZAYYKSwULO
	RuMYOaeO1jnqjVFBH+no7LyGxYl+5lhLKyF2YJ4I+Gbf/2DcG6VGTlW9CS9rFvJiMUli
	aEyg==
MIME-Version: 1.0
X-Received: by 10.140.194.141 with SMTP id p135mr2622351qha.44.1429789208414; 
	Thu, 23 Apr 2015 04:40:08 -0700 (PDT)
Received: by 10.140.142.207 with HTTP; Thu, 23 Apr 2015 04:40:08 -0700 (PDT)
In-Reply-To: <20150423112556.GA21978@aepfle.de>
References: <20150423080306.GA15265@aepfle.de>
	<CAA91j0XL3zt9PkyquuQ89oB-R1Hs+d=gKd3RQg6SC_iLQ-GBrQ@mail.gmail.com>
	<20150423094330.GA7326@aepfle.de>
	<CAA91j0Wc7U6ZzDpDy-fctsNEuDDwiGqLRTYXDxr4rtFXCPwNqw@mail.gmail.com>
	<20150423112556.GA21978@aepfle.de>
Date: Thu, 23 Apr 2015 14:40:08 +0300
Message-ID: <CAA91j0WLwG2+EoHeR-_9MSNOJ0dHtJPpkLyphMnithjGEUVnAw@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22f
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
X-List-Received-Date: Thu, 23 Apr 2015 11:40:11 -0000

On Thu, Apr 23, 2015 at 2:25 PM, Olaf Hering <olaf@aepfle.de> wrote:
> On Thu, Apr 23, Andrei Borzenkov wrote:
>
>> On Thu, Apr 23, 2015 at 12:43 PM, Olaf Hering <olaf@aepfle.de> wrote:
>> > On Thu, Apr 23, Andrei Borzenkov wrote:
>> >
>> >> What I do not like is the possibility to blindly set any internal
>> >> variable (consider overriding of $prefix). I'd prefer to set variables
>> >> in separate namespace, like grub.arg.XXX=YYY for XXX=YYY argument and
>> >> let user figure out what to do with them.
>> >
>> > You mean if booted with 'boot hd:,grub foo=bar' a 'grub.arg.foo=bar'
>> > should be available?
>>
>> yes.
>
> Current grub_parse_cmdline seems to set foo=bar instead.
>

I know. as I said, IIRC it was added to support specific requirement,
not as part of generic framework. Of course, now that it is there
nobody knows who depends on it.

