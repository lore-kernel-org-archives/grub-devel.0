Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a0W77-0002CE-Ui
	for mharc-grub-devel@gnu.org; Sun, 22 Nov 2015 09:59:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39755)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pgnet.dev@gmail.com>) id 1a0W75-0002AD-Rs
	for grub-devel@gnu.org; Sun, 22 Nov 2015 09:59:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pgnet.dev@gmail.com>) id 1a0W71-0000AO-Nm
	for grub-devel@gnu.org; Sun, 22 Nov 2015 09:59:35 -0500
Received: from mail-pa0-x233.google.com ([2607:f8b0:400e:c03::233]:33504)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pgnet.dev@gmail.com>) id 1a0W71-0000A4-I7
	for grub-devel@gnu.org; Sun, 22 Nov 2015 09:59:31 -0500
Received: by pabfh17 with SMTP id fh17so170377948pab.0
	for <grub-devel@gnu.org>; Sun, 22 Nov 2015 06:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:references:to:reply-to:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-type:content-transfer-encoding;
	bh=OwTSeJrUpixFv5i196h+LL/zbGMytm+aQzTSVsaq5g8=;
	b=AWu335kAQyF0wwJN139VSJxxY/U1rkT2jNWayz0v4QSApDC8Q3+qhdufYTm33nHE5M
	UmOAUvW6pRKZWD036a0dgtL1i9Wg6WF52LJscufc3PpjkVC8u/c6PuxZRagv0nmrVH9s
	wbM1EPrGhV1WrT8nQOfxKaLkreMsX9AVsdG+c/jiv7Dvsp7GA7YyLT4hxEIPBgbLt1rM
	dYcm7VtgBZkL5U2POOWhv1NPcu5SA2JDt9XVaYW3ZDqYpQAfb1FJeupV/2Rbn9BC3rnq
	ZIoGfwTMAbQbEDMUrkTS6q3+o0kXT91bEvbT+bSo+L9EwSG+XJr5CJIb70poSoEOKEGl
	68Hg==
X-Received: by 10.68.203.1 with SMTP id km1mr30346159pbc.19.1448204370911;
	Sun, 22 Nov 2015 06:59:30 -0800 (PST)
Received: from deskEdgar.presence-group.net
	(99-7-172-215.lightspeed.snmtca.sbcglobal.net. [99.7.172.215])
	by smtp.gmail.com with ESMTPSA id
	w85sm6481227pfa.48.2015.11.22.06.59.30 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 22 Nov 2015 06:59:30 -0800 (PST)
Subject: Re: Grub2 documentation of the GRUB_CMDLINE_*XEN* parameters --
	unclear. What's _intended_?
References: <56510884.8060908@gmail.com> <565162B7.7000000@gmail.com>
To: grub-devel@gnu.org
From: PGNet Dev <pgnet.dev@gmail.com>
Message-ID: <5651D881.8090704@gmail.com>
Date: Sun, 22 Nov 2015 07:00:17 -0800
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:42.0) Gecko/20100101
	Thunderbird/42.0
MIME-Version: 1.0
In-Reply-To: <565162B7.7000000@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::233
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
X-List-Received-Date: Sun, 22 Nov 2015 14:59:36 -0000

On 11/21/2015 10:37 PM, Andrei Borzenkov wrote:
> That's not what current manual says.

That's exactly what the grub web site says.

> I have no idea what you are talking about, sorry.

That's interesting, as it's Opensuse/ the distro for which you're the 
grub2 maintainer.

