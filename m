Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mr6qb-0001Q4-Jd
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 05:12:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mr6qZ-0001OV-La
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:12:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mr6qU-0001KI-PY
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:12:11 -0400
Received: from [199.232.76.173] (port=49489 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mr6qU-0001KF-Lp
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:12:06 -0400
Received: from mail-px0-f178.google.com ([209.85.216.178]:54922)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mr6qU-00009Y-Bx
	for grub-devel@gnu.org; Fri, 25 Sep 2009 05:12:06 -0400
Received: by pxi8 with SMTP id 8so3055700pxi.27
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 02:12:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=edPCMxp5Pk839jTpe+jnDOES9BvY3AxofnngTXpRWIU=;
	b=rxt3XbQaoYTpO5Nawe0H3GrLczlPMFJ4rewReEY2ElN+S4qI3F62f8bIhQR5uNm49y
	tzEhSogLBaCmgkssPbluakfwQF5uroM1dCSm0au6bA6aLZ9GeEBr1VNZcR89+RSL7MBH
	BaZ+laRgh9t7Zher9LhB3+rQYKgEAmgCclUPE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=YB7pGVIu5o7+7vGTPuhQKf4r2V5Z4jTZ6Se0uonCz3UcWKRC7gVI37UDyqw4Oto2Oy
	5yqN73wCquqX7eNqw0lUnPTy/Zk/1TNUUW4QckfJ5s64Wfe7k+y/i9ybYf5Dazd8htgc
	LpYQmLrXbwUe85cXPNHqjaF0KFXC9uIk8+b0M=
MIME-Version: 1.0
Received: by 10.141.37.19 with SMTP id p19mr277324rvj.29.1253869924983; Fri, 
	25 Sep 2009 02:12:04 -0700 (PDT)
In-Reply-To: <a5d587fb0909250200o2361d493oae57d31fa4091504@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<ca0f59980909231010w228b2265i49551c27ff8f3398@mail.gmail.com>
	<ca0f59980909231226i359ae036m9ed9d83e62f2071c@mail.gmail.com>
	<a5d587fb0909240020t3f8ca6e3h8360c3b89a4e449e@mail.gmail.com>
	<ca0f59980909240151s741421b1wcceac97ee14eb89@mail.gmail.com>
	<a5d587fb0909240240n20ce3eb6t78a05f102b7db539@mail.gmail.com>
	<ca0f59980909240331u3ec9b3b8ob5a2c15a79640035@mail.gmail.com>
	<a5d587fb0909241500wed0bdadi21f9fa711b7347cf@mail.gmail.com>
	<ca0f59980909250100w1069383dw9c0cbef2a63a5216@mail.gmail.com>
	<a5d587fb0909250200o2361d493oae57d31fa4091504@mail.gmail.com>
Date: Fri, 25 Sep 2009 17:12:04 +0800
Message-ID: <ca0f59980909250212o198b66aeo519690e0a4ff9471@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] New menu interface (implementation)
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
X-List-Received-Date: Fri, 25 Sep 2009 09:12:11 -0000

On Fri, Sep 25, 2009 at 5:00 PM, Michal Suchanek <hramrach@centrum.cz> wrote:
> If I understand it correctly this means that a panel is a bunch of
> cells which are laid out horizontally and at some random point (but at
> most after max_columns cells) a row break is inserted and the later
> cells start in a new row.
>
> I would prefer a more deterministic approach: the panel is either one
> column or one row (vertical or horizontal).
> This should cover the common cases, real tables are seldom needed.

Hi,

But max_columns can cover both case,

max_columns = 1
one column

max_columns = 1000  (or any big number)
one row, we could also use special number -1 to indicate infinite
number of widgets.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


