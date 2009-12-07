Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NHmyi-00041x-Jz
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2009 18:26:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NHmyh-000406-30
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:26:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NHmyc-0003sq-Bt
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:26:50 -0500
Received: from [199.232.76.173] (port=41583 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NHmyc-0003ro-63
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:26:46 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:57019)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NHmyb-0003Tr-KP
	for grub-devel@gnu.org; Mon, 07 Dec 2009 18:26:45 -0500
Received: by yxe29 with SMTP id 29so13449899yxe.14
	for <grub-devel@gnu.org>; Mon, 07 Dec 2009 15:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=vy3figMVIM5IJirCe6NO3A2TPEBuLdBaX09UpK3dspg=;
	b=M9s/Fi66hUKRZPr8BweteOBOQGkHdwRHkG7JS1zEa9byO30wGxSQ2RHSUpHAL3Nu9o
	WCPu2xWlz8+Khv6rQszitA8zKlLEv1oCyI85vydYj6lQGhcdaRGqG6u1ILSldeuxy1vM
	r/JeVbfnBf289SGxLpnr+yzCf8AV4Aq4XnMlM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=Jw7nSL+YzWkuIj97YCy40BjGERWeRA5yO6eK2GJqeD1ZqhmXErWJR10clsy6mpMRL2
	+W5vQNVxSKK+Q9H2qTAUBqz7mt5SVl5OuiIUwR+qXIy7Gg85xe9fR2aqKBhJ05AGOUR9
	2BfynkV71r/qFW02vrhs/82ZtD52RX0p4wq+g=
Received: by 10.151.88.36 with SMTP id q36mr12354055ybl.290.1260228404653;
	Mon, 07 Dec 2009 15:26:44 -0800 (PST)
Received: from ?192.168.0.75? (cpe-66-69-97-231.satx.res.rr.com [66.69.97.231])
	by mx.google.com with ESMTPS id 6sm2196674ywd.37.2009.12.07.15.26.43
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 07 Dec 2009 15:26:44 -0800 (PST)
Message-ID: <4B1D8F33.2030304@gmail.com>
Date: Mon, 07 Dec 2009 17:26:43 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B1D3D7E.5000909@gmail.com>
	<20091207192128.GG6439@riva.ucam.org>	<4B1D6563.3000807@gmail.com>
	<20091207224027.GJ6439@riva.ucam.org>
In-Reply-To: <20091207224027.GJ6439@riva.ucam.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: autogen.sh warnings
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
X-List-Received-Date: Mon, 07 Dec 2009 23:26:51 -0000

Colin Watson wrote:
> On Mon, Dec 07, 2009 at 02:28:19PM -0600, Bruce Dubbs wrote:
>> Colin Watson wrote:

> It is very likely to be incorrect to suppress a warning about a missing
> executable by touching an empty file.

> As I said, configure does use the output of config.rpath. You can verify
> this for yourself by searching the configure script. Whether it makes a
> practical difference probably depends on the platform.

Two things:

1.  GRUB doesn't have any config.rpath now, so configure can't use it. 
I only have x86 and x86_64 architectures, so it's possible that it could 
be installed on other platforms.

2.  Further analysis shows that I induced the warning when I incorrectly 
created Makefile.ac, so the issue should be moot.

   -- Bruce


