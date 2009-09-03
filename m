Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjLU8-0005pA-Ia
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 19:12:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjLU7-0005p1-CK
	for grub-devel@gnu.org; Thu, 03 Sep 2009 19:12:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjLU5-0005oY-Ol
	for grub-devel@gnu.org; Thu, 03 Sep 2009 19:12:55 -0400
Received: from [199.232.76.173] (port=53278 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjLU5-0005oO-Gx
	for grub-devel@gnu.org; Thu, 03 Sep 2009 19:12:53 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:42300)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MjLU5-00022n-88
	for grub-devel@gnu.org; Thu, 03 Sep 2009 19:12:53 -0400
Received: by fg-out-1718.google.com with SMTP id e21so1134854fga.12
	for <grub-devel@gnu.org>; Thu, 03 Sep 2009 16:12:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=xVhbx8GAPGQCx2HG7oblQ/rX8khBcSojaMteMwvbQy0=;
	b=nJaaMemTwy1OqJcGWHJ6ekW2qOFfuHDsKPKWHBsKiyzbzXc2d2Qo8niJT7sJy+OCGi
	OylMP456haMUuHb0vi5rp5SPFFaxrXcFxwFjbh0HFHDf1MXlhwB/Dfv48cA7HljaRkEm
	4qvOofkyYNFZ3I/kFfGNNCbHitfDf2hw0DJbo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=gOLBuIL7AaEvnM4Nl0MtkUv009cn3cwIAWGYTXVjSHQgOc6AxPxwC2obT/xPvBPcj9
	6YlBiVeIpbgL2+ge4Ur7XdasBKibtCgSB/TNCcnPcF1JpSQMkKvdulWAQm1heOPKPzUK
	m9/kAKLJTyNxGIwv3TJpqIuDUBK6nAE0yD9xE=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.235.14 with SMTP id i14mr4331962fgh.52.1252019571585; Thu, 
	03 Sep 2009 16:12:51 -0700 (PDT)
In-Reply-To: <ca0f59980909030456w183d37a0y35db37391cbb42b3@mail.gmail.com>
References: <ca0f59980909020147x2f7f4fa9gf318a83946dd27fe@mail.gmail.com>
	<ca0f59980909020816k5f07e56bied777de384d227bc@mail.gmail.com>
	<a5d587fb0909020827u4c131599s34467856f8ff88be@mail.gmail.com>
	<ca0f59980909020844i57d96cbaj9ec0ea65a55a8a29@mail.gmail.com>
	<a5d587fb0909021025u32d83a7cxaf245766eb7963fe@mail.gmail.com>
	<ca0f59980909021203k36512342se5bb09a93c4ef06f@mail.gmail.com>
	<a5d587fb0909021243jf005910oee76e3b628843da0@mail.gmail.com>
	<ca0f59980909022131k6c566ae7mc95a18709eeee48f@mail.gmail.com>
	<a5d587fb0909030141o2df99d60g31540dd387b6f313@mail.gmail.com>
	<ca0f59980909030456w183d37a0y35db37391cbb42b3@mail.gmail.com>
Date: Fri, 4 Sep 2009 01:12:51 +0200
X-Google-Sender-Auth: 1782fd008dd478b4
Message-ID: <a5d587fb0909031612v130c907fy459dbd23711f6be1@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface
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
X-List-Received-Date: Thu, 03 Sep 2009 23:12:55 -0000

2009/9/3 Bean <bean123ch@gmail.com>:
> On Thu, Sep 3, 2009 at 4:41 PM, Michal
>> And how would you place the menu items then? At random?
>
> Hi,
>
> First we can implement the classic menu, which is basically multi-line
> text box, one item per line. Later we could add more style, perhaps by
> inserting a panel component that control the layout. For example, we
> can have iconic mode that each item is represented by an icon.
>

I guess this can be generalized into two components:

 - label - can have a background image, icon, text
    - can be active (= have an associated list of commands) or not
 - split - can contain one(?) two or more items (splits, labels)
sorted vertically or horizontally
    - should give focus to the first child that contains an active item
    - should allow flexible sizing and styling of the cells (borders,
margins, padding, minimum size, upscaling, ...)
    - should allow a variant that scrolls in the direction in which
the cells are sorted (with paging or slower scrolling, possibility to
loop from end to start)

Thanks

Michal


