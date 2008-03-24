Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jde5h-0000eR-HD
	for mharc-grub-devel@gnu.org; Mon, 24 Mar 2008 00:15:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jde5g-0000d2-7B
	for grub-devel@gnu.org; Mon, 24 Mar 2008 00:15:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jde5e-0000cJ-Dg
	for grub-devel@gnu.org; Mon, 24 Mar 2008 00:15:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jde5e-0000cG-8U
	for grub-devel@gnu.org; Mon, 24 Mar 2008 00:15:18 -0400
Received: from ti-out-0910.google.com ([209.85.142.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Jde5e-0007TW-0K
	for grub-devel@gnu.org; Mon, 24 Mar 2008 00:15:18 -0400
Received: by ti-out-0910.google.com with SMTP id a20so594580tia.10
	for <grub-devel@gnu.org>; Sun, 23 Mar 2008 21:15:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=HtU60qNnPQ1GKQEhs7EqHu2ZtP9Ia0QsxmCBKMId1lI=;
	b=MjB0PxgUzUkmraU7qwMiqw5noFuE766MdgdgV3nNuZ1fFYBuuI9O/scuJ+cpPuirk21GrKCw9SZezN4jgcrAt5gnAigxQQ0b0H9/0R6twGekn5dJ6+FVTylF5rDdVfVEjKuu/FBPKCuMyHN6JECI14VV3OniHDIFEGufzvr0Ge0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=J0Iwn20L/ZLQarCsoUcTxxc6CQeAzoXyTNBjTZ783dKOPPR36RbtqbObWNbs5uwT5VOl8ydVlJjuStVksf05XWhd7kDKByZbQ7kAmXkOJFwJV86QImW8WKC9gKprzrwCqiweYXgqWk7Zgq01ST/g3joWch2ztUCTW1j1pObMB6A=
Received: by 10.110.31.5 with SMTP id e5mr1069240tie.35.1206332115790;
	Sun, 23 Mar 2008 21:15:15 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Sun, 23 Mar 2008 21:15:15 -0700 (PDT)
Message-ID: <ca0f59980803232115n598b2862l3ba744cdba300aff@mail.gmail.com>
Date: Mon, 24 Mar 2008 12:15:15 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980803192306i3a4156d8j8849f59d35c905dd@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980803050049x2d88e6a0tc10b6e91dadc7e26@mail.gmail.com>
	<1205515683.2321.18.camel@dv>
	<ca0f59980803141258p1674d139v3a068a9d67983e8c@mail.gmail.com>
	<ca0f59980803141356t5effec06te488f5d29df6fce0@mail.gmail.com>
	<47DAE712.6070805@nic.fi>
	<ca0f59980803150034t5faf16dek227dffe156b3c9fc@mail.gmail.com>
	<1205728263.2220.10.camel@dv>
	<ca0f59980803162321y1de9d7efxfe96ed920334f0bf@mail.gmail.com>
	<1205964575.6769.14.camel@dv>
	<ca0f59980803192306i3a4156d8j8849f59d35c905dd@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] cdrom access patch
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
X-List-Received-Date: Mon, 24 Mar 2008 04:15:20 -0000

Committed. it's basically cd4.diff, but the (cd0) alias is not added.

-- 
Bean


