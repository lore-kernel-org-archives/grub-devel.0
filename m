Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mp15P-0006Px-UY
	for mharc-grub-devel@gnu.org; Sat, 19 Sep 2009 10:38:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mp15O-0006PV-0r
	for grub-devel@gnu.org; Sat, 19 Sep 2009 10:38:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mp15L-0006PA-Mn
	for grub-devel@gnu.org; Sat, 19 Sep 2009 10:38:48 -0400
Received: from [199.232.76.173] (port=35385 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mp15L-0006P7-Fq
	for grub-devel@gnu.org; Sat, 19 Sep 2009 10:38:47 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:8693)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mp15L-0007SH-3Q
	for grub-devel@gnu.org; Sat, 19 Sep 2009 10:38:47 -0400
Received: by fg-out-1718.google.com with SMTP id e21so447283fga.12
	for <grub-devel@gnu.org>; Sat, 19 Sep 2009 07:38:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=44deWBoWbRWrQ8plwhbea06QM7Znjgo2lg9fU3jMYkk=;
	b=YH+jP0vnOrkj07aa61M2uPpqnXIhIlIWrXe8JN6pDKU00G1ETqqjfkZPjJ6qr67rhU
	zH6PSMA42QONbJbtgp8gsUcqIslsse2URKC7bnMpx0rcI52/+GzoCe1ODHn2F9dLTbuH
	XQVoGPYycuE3RHOOTLfR1akvzhiYWzYVKOtYM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=H7CdVYe+pV9nTIxXrxwcjI+fkS/GMLCLS6ayilUr4/hfFI6vyWKY/EK8HXSkIYHKEs
	y9I3GGtLMOwXWCaS8McQw5GzX5De6NqNEN1X1tMCY0vPDKon8zNvWnP45J+ic0c0eIyD
	n6rRX51K++yenC7C/aOZOOcWLuuBaTQr1aXUA=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.170.4 with SMTP id s4mr2823581fge.9.1253371125579; Sat, 19 
	Sep 2009 07:38:45 -0700 (PDT)
In-Reply-To: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
Date: Sat, 19 Sep 2009 16:38:45 +0200
X-Google-Sender-Auth: 97477cdc96913db0
Message-ID: <a5d587fb0909190738u2846ae42t3e08d8d9ce24056f@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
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
X-List-Received-Date: Sat, 19 Sep 2009 14:38:50 -0000

Hello

2009/9/16 Bean <bean123ch@gmail.com>:

> set gfxmode="640x480"
> loadfont /unifont.pf2
> ismod vbe
> insmod png
> menutest
>
> It runs four tests, it would pause after each test, press any key to continue.
>
> 1, It starts with text mode with three rects, the second rect have 3
> texts, but the last one is outside the view port and therefore not
> visible.
> 2. It moves the second rect to the top and change the view port, now
> the third text is visible but the first is hidden.
>
> 3-4 rerun the following test in graphic mode. If /r1.png, /r2.png, or
> /r3.png exists, the image will replace the corresponding rect box.
>

Is it possible to change the demo so that the second rectangle does
not get to top?

To me it is not obvious where it is raised.

If it is not possible it's fine with me, I do not think that
overlapping elements have to be supported but if they are not the demo
should look different, right?

Thanks

Michal


