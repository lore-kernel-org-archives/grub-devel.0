Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JVjHW-0003UI-NH
	for mharc-grub-devel@gnu.org; Sun, 02 Mar 2008 03:10:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JVjHU-0003UA-RF
	for grub-devel@gnu.org; Sun, 02 Mar 2008 03:10:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JVjHT-0003Ty-AB
	for grub-devel@gnu.org; Sun, 02 Mar 2008 03:10:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JVjHT-0003Tv-4V
	for grub-devel@gnu.org; Sun, 02 Mar 2008 03:10:47 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1JVjHR-0004wQ-Jo
	for grub-devel@gnu.org; Sun, 02 Mar 2008 03:10:46 -0500
Received: from ti-out-0910.google.com ([209.85.142.188])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JVjHP-0004Vy-4d
	for grub-devel@gnu.org; Sun, 02 Mar 2008 03:10:43 -0500
Received: by ti-out-0910.google.com with SMTP id a20so5125020tia.10
	for <grub-devel@gnu.org>; Sun, 02 Mar 2008 00:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=CafoTIiLJ3uDZcVgXg4j4X2XPvXE0IU2EwovE2llXok=;
	b=obobzc4kTtKfG22ry0k2gd4uPvtwKXCYoM4yYdPaFaQaCa5C++GJqEHMHX3RmuxcBecf/JxYf490zK0KgXNUDscZhiD+tHSmBz6yXPt9L7x7fkO/ntTyqGxJXGdAgIB5uoUYRNP3Iul67WMgp120y0qxm8eAt1pvI48IhiGAc3Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=JSv9xX5VyuxH8I42YEl4FR/I5Xs5LXV6R1DYq8Wos1QmRh2xgx7I5h1CUiXzV4V5pOE6s5m0andELTrAbeqwAzpvLj+NpZvWfm83/Yw/wUdzNA/V9gQ1ZIFnPE1nT6HmIhGAqD3y8AVO7dw4h7qqniXKWO9igitu5KVHrWnjAvM=
Received: by 10.110.43.18 with SMTP id q18mr752708tiq.51.1204445435215;
	Sun, 02 Mar 2008 00:10:35 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Sun, 2 Mar 2008 00:10:35 -0800 (PST)
Message-ID: <ca0f59980803020010v2ee0bacey29182774bdc4de2b@mail.gmail.com>
Date: Sun, 2 Mar 2008 16:10:35 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200802282329.14736.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802242255w2189d241s4d317522121f8f48@mail.gmail.com>
	<ca0f59980802280814w2eb2c57h3c7129ddf458e12a@mail.gmail.com>
	<20080228165859.GA26926@thorin> <200802282329.14736.okuji@enbug.org>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Handling command line option for core.img and g2ldr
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
X-List-Received-Date: Sun, 02 Mar 2008 08:10:49 -0000

Hi,

Perhaps i can check in the part that sets boot device for multiboot
loader first.

-- 
Bean


