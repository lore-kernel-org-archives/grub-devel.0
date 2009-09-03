Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjAw0-000637-Qh
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 07:57:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjAvy-00062w-Ut
	for grub-devel@gnu.org; Thu, 03 Sep 2009 07:56:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjAvu-000627-Ff
	for grub-devel@gnu.org; Thu, 03 Sep 2009 07:56:58 -0400
Received: from [199.232.76.173] (port=39678 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjAvu-000622-5L
	for grub-devel@gnu.org; Thu, 03 Sep 2009 07:56:54 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:56884)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MjAvt-0003Jt-PK
	for grub-devel@gnu.org; Thu, 03 Sep 2009 07:56:53 -0400
Received: by pxi40 with SMTP id 40so1760931pxi.5
	for <grub-devel@gnu.org>; Thu, 03 Sep 2009 04:56:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=6sXPqTGe79w8xjeKRtDrQVsPe97bA/H9bKuOdZa//4A=;
	b=EKI9dAX3rBNDj4F8bYB4I9OHStIgtC67cI4RA5Bs/zrZlUb01wridlvQQ72MUbVNJf
	llOpDM7m05VOzb3hBRTD+pYQq2jRknMc461fbqYycE17jUTQ8WW65UEaxjRoRsY+b06h
	X19Sy1+q+QMxp22YTXjlOK7ay4J9oxPX3+S1o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OpDv5I3gH0T7rn6u/y6q4MxAE3hPiroQDS1k697Mslj4ZZZCNObHuba9mVnAVBAfyH
	uI9AK9Jq5UwG92Yp1uA1oQtU86ZQ3V+vYOCrlqNySaX5UAMsFDwtmUpOnpY5SEtP6q8l
	OTf1ZDt9YpFN4uBay+lMaIsoHjzxGNb7ccTeE=
MIME-Version: 1.0
Received: by 10.140.166.20 with SMTP id o20mr2889729rve.75.1251979012904; Thu, 
	03 Sep 2009 04:56:52 -0700 (PDT)
In-Reply-To: <a5d587fb0909030141o2df99d60g31540dd387b6f313@mail.gmail.com>
References: <ca0f59980909020147x2f7f4fa9gf318a83946dd27fe@mail.gmail.com>
	<a5d587fb0909020407x7316b6bdxb801a97a1566ce3e@mail.gmail.com>
	<ca0f59980909020816k5f07e56bied777de384d227bc@mail.gmail.com>
	<a5d587fb0909020827u4c131599s34467856f8ff88be@mail.gmail.com>
	<ca0f59980909020844i57d96cbaj9ec0ea65a55a8a29@mail.gmail.com>
	<a5d587fb0909021025u32d83a7cxaf245766eb7963fe@mail.gmail.com>
	<ca0f59980909021203k36512342se5bb09a93c4ef06f@mail.gmail.com>
	<a5d587fb0909021243jf005910oee76e3b628843da0@mail.gmail.com>
	<ca0f59980909022131k6c566ae7mc95a18709eeee48f@mail.gmail.com>
	<a5d587fb0909030141o2df99d60g31540dd387b6f313@mail.gmail.com>
Date: Thu, 3 Sep 2009 19:56:52 +0800
Message-ID: <ca0f59980909030456w183d37a0y35db37391cbb42b3@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Thu, 03 Sep 2009 11:56:59 -0000

On Thu, Sep 3, 2009 at 4:41 PM, Michal
> And how would you place the menu items then? At random?

Hi,

First we can implement the classic menu, which is basically multi-line
text box, one item per line. Later we could add more style, perhaps by
inserting a panel component that control the layout. For example, we
can have iconic mode that each item is represented by an icon.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


