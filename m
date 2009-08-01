Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXGZE-00044i-2p
	for mharc-grub-devel@gnu.org; Sat, 01 Aug 2009 11:32:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXGZC-00044D-OL
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:32:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXGZA-00040n-QG
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:32:13 -0400
Received: from [199.232.76.173] (port=47146 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXGZA-00040h-Nn
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:32:12 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:65097)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MXGZA-0002jq-Bw
	for grub-devel@gnu.org; Sat, 01 Aug 2009 11:32:12 -0400
Received: by fg-out-1718.google.com with SMTP id l26so720711fgb.7
	for <grub-devel@gnu.org>; Sat, 01 Aug 2009 08:32:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=rjzs13ctod8DtFw1pMjPCjmvTDC8106iT1Tol33I3ok=;
	b=sy9djxEYpAGeqMXnsvsezxcPiBx8O6SvgObtlQqk0c1VhzrB5SUN0uEcHLj0xcLMqx
	BtGYKnh5kKSt/J2XXUesyu03EHN/O7MYpDMttM3HAqYxb4cGNv59kZ9TQ9lxypos4WWR
	155+tpFr1sE3y/jTH68hgTsv4WhxszXjhUArY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Juz6C4FaaKnTrI4G69FH+nnlaryKMjSgIka8/0LaHzfjeD0r8jq0xXZy91hzmEiYvH
	yLYadJ847gbu8QcjyXRlXleAguzXbSJyYZHDW/xAR14dbvq2KssvbTZdzj61Y3/5T/un
	bBb4JNzr1GQjZxTwq/OyQFeHcCZ7CZlS3PaX4=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.87.1 with SMTP id k1mr1270655fgb.74.1249140731292; Sat, 01 
	Aug 2009 08:32:11 -0700 (PDT)
In-Reply-To: <d7ead6de0908010817g2a3a356bk7826fa92ad1b7daf@mail.gmail.com>
References: <d7ead6de0907230248s9af4c51ic4a172d2279f0b8b@mail.gmail.com>
	<d7ead6de0907230250h13df5d6du29ce32ef0e187123@mail.gmail.com>
	<d7ead6de0907230252h5472c9fbo8796885202339ecf@mail.gmail.com>
	<1248392495.2661.208.camel@mj>
	<d7ead6de0907250257x5779ef5ek72a0b93f250b78d7@mail.gmail.com>
	<d7ead6de0907261506p4a432babk3bff3ea631812e4b@mail.gmail.com>
	<20090801150118.GB23133@thorin>
	<a5d587fb0908010814m2258e7degfa41c2d24d4b07d0@mail.gmail.com>
	<d7ead6de0908010817g2a3a356bk7826fa92ad1b7daf@mail.gmail.com>
Date: Sat, 1 Aug 2009 17:32:11 +0200
X-Google-Sender-Auth: 542c1ddf817ade5a
Message-ID: <a5d587fb0908010832r26895f63h2cd3b398084602d6@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fwd: [PATCH 1/2] Framebuffer split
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
X-List-Received-Date: Sat, 01 Aug 2009 15:32:14 -0000

2009/8/1 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> On Sat, Aug 1, 2009 at 5:14 PM, Michal Suchanek<hramrach@centrum.cz> wrote:
>> 2009/8/1 Robert Millan <rmh@aybabtu.com>:
>> I guess the current initialization is somewhat fishy. I haven't looked
>> at the code so far but the way it works is odd. When I change output
>> to gfxterm it apparently tries to initialize the vbe graphics but it
>> fails to find any videomode unless I run vbetest before starting
>> gfxterm.
>>
>> The situation is the same both pre- and post- split.
>
> insmod vbe
>
> Autoload right driver would be nice. Perhaps having a list of pairs
> (PCI vendor; driver) ?

The PCI id list for vbe would be quite long ;-)

However, vbe and vga (if/when implemented) could be used as fallback.

Thanks

Michal


