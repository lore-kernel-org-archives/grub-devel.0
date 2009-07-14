Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQYnA-0004wl-5s
	for mharc-grub-devel@gnu.org; Mon, 13 Jul 2009 23:34:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQYn8-0004wG-DC
	for grub-devel@gnu.org; Mon, 13 Jul 2009 23:34:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQYn3-0004v9-Ip
	for grub-devel@gnu.org; Mon, 13 Jul 2009 23:34:53 -0400
Received: from [199.232.76.173] (port=39252 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQYn3-0004v6-CN
	for grub-devel@gnu.org; Mon, 13 Jul 2009 23:34:49 -0400
Received: from c60.cesmail.net ([216.154.195.49]:63665)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MQYn2-0006nW-L7
	for grub-devel@gnu.org; Mon, 13 Jul 2009 23:34:49 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 13 Jul 2009 23:34:46 -0400
Received: from c-69-141-194-35.hsd1.pa.comcast.net
	(c-69-141-194-35.hsd1.pa.comcast.net [69.141.194.35]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Mon, 13 Jul 2009
	23:34:46 -0400
Message-ID: <20090713233446.aod9k2vx0gkg00so-cebfxv@webmail.spamcop.net>
Date: Mon, 13 Jul 2009 23:34:46 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <ca0f59980907120644j615c71c4h5bbdedc9d377a83c@mail.gmail.com>
	<1247527216.3865.9.camel@mj>
	<ca0f59980907132006m67fb9b64j6b2072ab45eeddb9@mail.gmail.com>
In-Reply-To: <ca0f59980907132006m67fb9b64j6b2072ab45eeddb9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Support graphics output protocol in EFI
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
X-List-Received-Date: Tue, 14 Jul 2009 03:34:55 -0000

Quoting Bean <bean123ch@gmail.com>:

> loader/i386/linux.c works for both i386 and x86_64, although the
> directory might be a little misleading.

Yes, it was misleading.  We may want to rename i386 to x86 for the  
"dual purpose" code.

> In act, MacBook 5.x is x86_64
> and users from ubuntu forum have confirmed that it works, so it should
> be all right.

OK then, no objections.

-- 
Regards,
Pavel Roskin


