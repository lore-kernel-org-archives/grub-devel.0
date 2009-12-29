Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NPUG0-0006MS-9h
	for mharc-grub-devel@gnu.org; Tue, 29 Dec 2009 00:04:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NPUFz-0006MK-5s
	for grub-devel@gnu.org; Tue, 29 Dec 2009 00:04:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NPUFt-0006Kg-RV
	for grub-devel@gnu.org; Tue, 29 Dec 2009 00:04:30 -0500
Received: from [199.232.76.173] (port=59947 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NPUFt-0006Kc-Ji
	for grub-devel@gnu.org; Tue, 29 Dec 2009 00:04:25 -0500
Received: from mail-yw0-f177.google.com ([209.85.211.177]:63260)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NPUFs-00046D-VQ
	for grub-devel@gnu.org; Tue, 29 Dec 2009 00:04:25 -0500
Received: by ywh7 with SMTP id 7so1162528ywh.24
	for <grub-devel@gnu.org>; Mon, 28 Dec 2009 21:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=3oFZUhvxfdHDVjBx5S7JIpjXa+d+QdrtJOdHo8C+Wrw=;
	b=gSqf/6AFrcq/fXL8y5UfnHC+pzLQs3oYcs9Z7Ya0182Uk8N4uoWmkEZgBqAcHK/9Iv
	dToGIvDp5Vm97l3Qp330Kh3bEdf6i9yD192YjNmzaSrz7Y4xdgNSy0MrVQatrLz56zRn
	mh2TdiCd9Emv3J3k03QGgNAc2LNTiq7pPBoqE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=T+133mAK8oCD0zZJ7i+nIyzW1sU/U3emzfo+YNEUvqB71lLwLOyk70BoAH0mDzpapC
	48Gxf7EyIE/NBHvbXA4VW8yngMDJw4AnLwZcciQc1t8JrsCqqA+nusYiQVzb8DDy+TEy
	Dwl9ZOZ0iSRG+DORKvmkwmmMTEoJtHJaWFI9M=
Received: by 10.90.9.5 with SMTP id 5mr5464662agi.48.1262063063388;
	Mon, 28 Dec 2009 21:04:23 -0800 (PST)
Received: from ?192.168.0.75? (cpe-24-174-183-197.satx.res.rr.com
	[24.174.183.197])
	by mx.google.com with ESMTPS id 15sm5616347gxk.0.2009.12.28.21.04.22
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 28 Dec 2009 21:04:22 -0800 (PST)
Message-ID: <4B398DD5.3070804@gmail.com>
Date: Mon, 28 Dec 2009 23:04:21 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B157A71.5060402@gmail.com>
	<4B157B51.2060402@gmail.com>	<4B1582CD.2020906@gmail.com>
	<4B159518.8060709@gmail.com>	<4B15A877.1080604@gmail.com>
	<4B171489.4050009@gmail.com>	<4B17A304.5000204@gmail.com>
	<ea1996ba0912282027t6e7aef96q8d4d00ebd58b9417@mail.gmail.com>
In-Reply-To: <ea1996ba0912282027t6e7aef96q8d4d00ebd58b9417@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-7; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.info
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 Dec 2009 05:04:31 -0000

Bruce O. Benson wrote:

>>> I have examined the hierarchy of the manual and it currently has the
>>> structure below.  I also did some research and propose a different
>>> layout, also shown below.
> 
> The current layout of the grub2 manual is actually here:
> 
> http://grub.enbug.org/Manual

 From one Bruce to another:

The content of bzr trunk/docs has a file, grub.texi.  Line 6 says:

   @settitle GNU GRUB Manual @value{VERSION}

The wiki is indeed helpful, but not the official GRUB Manual.  Both 
'Manuals' are terribly incomplete.

   -- Bruce Dubbs


