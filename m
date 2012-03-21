Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SAUOB-0008HL-Mq
	for mharc-grub-devel@gnu.org; Wed, 21 Mar 2012 18:52:19 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55870)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1SAUO9-0008GS-Aa
	for grub-devel@gnu.org; Wed, 21 Mar 2012 18:52:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1SAUO7-0007Sr-PV
	for grub-devel@gnu.org; Wed, 21 Mar 2012 18:52:16 -0400
Received: from mail-pz0-f41.google.com ([209.85.210.41]:36411)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1SAUO7-0007Sh-Gw
	for grub-devel@gnu.org; Wed, 21 Mar 2012 18:52:15 -0400
Received: by dadv6 with SMTP id v6so2401813dad.0
	for <grub-devel@gnu.org>; Wed, 21 Mar 2012 15:52:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=J3B3q0CrvMy0oh0D4W+7cq5YnUDAlOIrgqezzfPBeIg=;
	b=kWw/b8rICPhzpI2cRndUXh9v4ZMXnDGTcX2dpgBv+qKbYB/redq91gKvm8ENt4a2jd
	2owisiE2yIKTyp3mTNJJjNflWGIMqJwHzjpxVZdq7hn+6Vv1ZdU2djPop34u396fqpxn
	OMTxYBAeJ0Gws0BcB9eJ6aXFBgudG87UdiUE10aPS312H8qnG0mWAOfZMQ7gu1BdxG84
	e4PfveUGDS1dyk13xPONtJn6MtiIH3fdd9Wql/4iFLOmRd+q+JOs8htSP8l0shvvaCIe
	C+vY2YbTXkV+/YsYlC/jcbL88lTdUIKfuMTgaVo/fXcvATH9Xardg+XnJVUVhTBPFYOv
	tfGQ==
MIME-Version: 1.0
Received: by 10.68.136.162 with SMTP id qb2mr15327042pbb.67.1332370332128;
	Wed, 21 Mar 2012 15:52:12 -0700 (PDT)
Received: by 10.68.32.73 with HTTP; Wed, 21 Mar 2012 15:52:12 -0700 (PDT)
In-Reply-To: <CAJ0EP40F4t7xw_KtHXnGbLeQX9xPv4VfoJbe15TAwdhfDbYpsQ@mail.gmail.com>
References: <CAJ0EP43tibYNObqs_tjZ8=FqzP-jE7Fh=7X9n2RkzDcvK3_uWA@mail.gmail.com>
	<CAFMg86skipN_DiG-Zd5WfkgJ5wpyXhSkLKDzHXSm1d-pAjBGjQ@mail.gmail.com>
	<CAJ0EP40F4t7xw_KtHXnGbLeQX9xPv4VfoJbe15TAwdhfDbYpsQ@mail.gmail.com>
Date: Wed, 21 Mar 2012 22:52:12 +0000
Message-ID: <CAFMg86u4=MsGE5Dwv4Dd8paSKBCABL30oJkXYj+M45cPoRSCRQ@mail.gmail.com>
Subject: Re: grub-mkconfig_lib fails to detect sort -V option
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.210.41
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
X-List-Received-Date: Wed, 21 Mar 2012 22:52:18 -0000

On 20 March 2012 16:41, Mike Gilbert <floppym@gentoo.org> wrote:

>> I was wondering if this fix will go into the upcoming grub 2.0.0?
>>
>
> phcoder committed a fix yesterday.

Good, thanks.

