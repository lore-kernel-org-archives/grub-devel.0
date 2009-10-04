Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MuIh3-0003dB-23
	for mharc-grub-devel@gnu.org; Sun, 04 Oct 2009 00:27:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MuIh2-0003d5-CK
	for grub-devel@gnu.org; Sun, 04 Oct 2009 00:27:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MuIgx-0003cq-1y
	for grub-devel@gnu.org; Sun, 04 Oct 2009 00:27:31 -0400
Received: from [199.232.76.173] (port=50248 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MuIgw-0003cn-T6
	for grub-devel@gnu.org; Sun, 04 Oct 2009 00:27:26 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:38441)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MuIgw-0007Lp-Gm
	for grub-devel@gnu.org; Sun, 04 Oct 2009 00:27:26 -0400
Received: by pxi40 with SMTP id 40so2318598pxi.24
	for <grub-devel@gnu.org>; Sat, 03 Oct 2009 21:27:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=XLQAk50ngkIAbDZrbOUe5aZFcxK9gxDeARWjO5WpU9Y=;
	b=BPop+6Z3hlwBMOJGqnGpacmtdXUTW/kSmgZivEApzVHtDQ3cvtsJCDZHzlZnsh0Q6r
	mJsj0GJFhKYn0CnAClvWqvwrMnpMT4Gvfehxg+LWZ+ZAtglrIQWilirmXCc99NXp1JOr
	ka0jox9o5LY6UbV9HSakQiD/qM3eArysXyRcI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=f1NWoxD2r3DuLu1hoThCxPrMX6fdM/eOc0FmUSKXnPgXpNEZLGzEZ1Vl0OEjo8L0gp
	uqnhmenAPfKKL0Y51qEDmCyCp5T+WJPloJVvvc0wiSMlb9LuOMK8o7XuEOa784UDn7n5
	Og6b2UjNQL7HEfVtq/x+ZjDmZYSic9SGsxDK4=
MIME-Version: 1.0
Received: by 10.141.37.5 with SMTP id p5mr818708rvj.110.1254630445697; Sat, 03 
	Oct 2009 21:27:25 -0700 (PDT)
In-Reply-To: <a5d587fb0910031534w751233aj848e750eaf36962f@mail.gmail.com>
References: <ca0f59980909161355h35df69a8ra32ccc3b4b06a41f@mail.gmail.com>
	<a5d587fb0910010141v34a7a6edv6b32a9f3a539f5a7@mail.gmail.com>
	<ca0f59980910010217i3276473fk889d9580fc77300a@mail.gmail.com>
	<a5d587fb0910010544k1a808a78x962276c241dedf71@mail.gmail.com>
	<ca0f59980910010633g56139482i7f9f6bf6349ce2e8@mail.gmail.com>
	<a5d587fb0910010753x14bcf8ete9ec36abfc5c5137@mail.gmail.com>
	<ca0f59980910010922gf2e793axe1b27ca85aa2cc19@mail.gmail.com>
	<a5d587fb0910020342m44cdb682scb245db68d9219f3@mail.gmail.com>
	<ca0f59980910030825r2dac5e9bydc365f5df4041e4f@mail.gmail.com>
	<a5d587fb0910031534w751233aj848e750eaf36962f@mail.gmail.com>
Date: Sun, 4 Oct 2009 12:27:25 +0800
Message-ID: <ca0f59980910032127u3074582ai22cf9f7c3f7fdc04@mail.gmail.com>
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
X-List-Received-Date: Sun, 04 Oct 2009 04:27:32 -0000

On Sun, Oct 4, 2009 at 6:34 AM, Michal Suchanek <hramrach@centrum.cz> wrote:
> 2009/10/3 Bean <bean123ch@gmail.com>:
>> Hi,
>>
>> Update:
>>
>> Add auto scrolling support, view port would be adjusted automatically
>> to show the current node. In the demo, there are five horizontal
>> widgets, total length exceed that of the screen, using 'N' and 'P' to
>> navigating between anchors, and you can see the hidden widget would
>> scroll into view automatically, ESC to exit the demo.
>>
>
> Hello,
>
> Do you have an update of the sample configuration for menu test?
>
> The old sample reports "class not found".

Hi,

It's at:

http://grub4dos.sourceforge.net/menu.zip

Download it again and replace the files.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


