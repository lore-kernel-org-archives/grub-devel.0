Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MvCg7-0002j7-3c
	for mharc-grub-devel@gnu.org; Tue, 06 Oct 2009 12:14:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MvCg5-0002i5-06
	for grub-devel@gnu.org; Tue, 06 Oct 2009 12:14:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MvCg0-0002gn-TL
	for grub-devel@gnu.org; Tue, 06 Oct 2009 12:14:16 -0400
Received: from [199.232.76.173] (port=50479 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MvCg0-0002gi-N9
	for grub-devel@gnu.org; Tue, 06 Oct 2009 12:14:12 -0400
Received: from mail-pz0-f181.google.com ([209.85.222.181]:45035)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MvCg0-00046A-BG
	for grub-devel@gnu.org; Tue, 06 Oct 2009 12:14:12 -0400
Received: by pzk11 with SMTP id 11so2530217pzk.14
	for <grub-devel@gnu.org>; Tue, 06 Oct 2009 09:14:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=QGHSk5x96Oj6659GO98JoW9rU4aJjORt5/vZ3Q0FsV4=;
	b=C+fH2DkoWvxUKBalVXDidV0EFXOaxXPdu1iMQ2tGJ7HKP6DNaduV0WEET8hpZP3P8h
	PLn7mAxJD3Rlvgt9Cg2qznMVh2KUWsZ6rGShM16OZqIhiZj5gFMKxy5Vs3C2Z+VmWTtM
	jAKh020RPGGTnHwUqHA5+vnHAbDTZsv2PtiFc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=nwZmp3rRJMwJ3q1blLQ5dRlqMSkq61A0xuLhl1t8g1EHsUqCkoP8TeMlr03FiBb7pU
	sbyQ44N8+QOYK14y9kNsAdg9dP72dwvKAzFLp+3zcLfU5IORCZ+/n03Ow0RJ9Cc30U5O
	M5Q+Qknx93BwrwTQRL5WyaR1gz1iFfLFA9QkY=
MIME-Version: 1.0
Received: by 10.140.165.21 with SMTP id n21mr374316rve.1.1254845651066; Tue, 
	06 Oct 2009 09:14:11 -0700 (PDT)
In-Reply-To: <a5d587fb0910060818i42757528w73f47d3f8bacce20@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910050207k7a2b0529l7ca61b3923179c78@mail.gmail.com>
	<ca0f59980910050524t7a88ea72off0317c802e88707@mail.gmail.com>
	<a5d587fb0910050633s291e50bct5bf5a45b1e581a3@mail.gmail.com>
	<ca0f59980910052233l5db8f7e6ic0565761d057edd@mail.gmail.com>
	<a5d587fb0910060250n3de1b641u92dbafc987fc876e@mail.gmail.com>
	<ca0f59980910060408j5546d7eay4c1472b60b80cb85@mail.gmail.com>
	<a5d587fb0910060446p3f0feac3raf84da6ce1957b33@mail.gmail.com>
	<ca0f59980910060614p51e4b9a8x6b58e22c4284cbb9@mail.gmail.com>
	<a5d587fb0910060818i42757528w73f47d3f8bacce20@mail.gmail.com>
Date: Wed, 7 Oct 2009 00:14:10 +0800
Message-ID: <ca0f59980910060914o54c89ccr9c50c5e876fa6c0a@mail.gmail.com>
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
X-List-Received-Date: Tue, 06 Oct 2009 16:14:17 -0000

Hi,

Update:

Add term widget.

The new demo shows two term window, one with fixed width font, one
proportion font (Times). Use tab to switch between them, press enter
to execute current line. You can use UP/DOWN key to go back to the
output history, press enter on a previous line with grub> prompt would
execute it again.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


