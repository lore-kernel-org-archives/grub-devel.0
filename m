Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YKkmq-00050E-3s
	for mharc-grub-devel@gnu.org; Mon, 09 Feb 2015 04:37:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37361)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YKkmn-0004yp-TC
	for grub-devel@gnu.org; Mon, 09 Feb 2015 04:37:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YKkmn-0000Vn-1K
	for grub-devel@gnu.org; Mon, 09 Feb 2015 04:37:45 -0500
Received: from mail-we0-x234.google.com ([2a00:1450:400c:c03::234]:43811)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YKkmm-0000VW-MW
	for grub-devel@gnu.org; Mon, 09 Feb 2015 04:37:44 -0500
Received: by mail-we0-f180.google.com with SMTP id m14so25612100wev.11
	for <grub-devel@gnu.org>; Mon, 09 Feb 2015 01:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=1kTqd8fBuKUyzW+IDcdCyF5T6xi/9dtHH2g2GUaMjq0=;
	b=pLH/HRZy4CCEf6c8EEyB4RVCyQjPAs2acXnb3YLbv3PxpUd1eB2wedDEK11Ee6mM1E
	ssGdHiWs5hXK1XIoIzz2K6JV5p4u6oFziMo7Isnhd9jO7H0jml7c7JV/p5vIi6GsGwf4
	pePs0OGB4YLUeOQv4bvvNT/xgBIyhFzq+bgZezt+IAVIXzHa4iIT/dbbyZZcRZSGMtjx
	x+FAmLmljbv6n59jV8VadrXMkGIDxDs9a1ooKZlDxvitB9oTKjbUn+udQJgv9cvOAtJd
	HI6HivSqajHYPWzsSxtyQppXOZ7NSuWgoiu3oEhL8lz6tsFDGF2qC+q4XQlpjHrylvqT
	rZ8A==
MIME-Version: 1.0
X-Received: by 10.194.6.70 with SMTP id y6mr38858526wjy.97.1423474663331; Mon,
	09 Feb 2015 01:37:43 -0800 (PST)
Received: by 10.194.157.232 with HTTP; Mon, 9 Feb 2015 01:37:43 -0800 (PST)
In-Reply-To: <54D79974.3080507@gmail.com>
References: <66CA070CE60D374FB9F56957F4E00BBA14E22944@gbplmail01.genband.com>
	<20150208200230.53f274fe@opensuse.site>
	<54D79974.3080507@gmail.com>
Date: Mon, 9 Feb 2015 10:37:43 +0100
Message-ID: <CAN9vWDKh5XYn+3ZGNHD64AY5sZkQRWyEN+hH39+=rXWC2E94zw@mail.gmail.com>
Subject: Re: initrd loading, max size, addr_min, and page_align
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::234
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
X-List-Received-Date: Mon, 09 Feb 2015 09:37:46 -0000

yea everyone uses either the master branch or the latest beta - it
should be pretty stable.

I guess there just isn't anyone who has the time to test every single
feature to find bugs so we can say it's 99% stable.

