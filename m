Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MgWTx-00038L-Aa
	for mharc-grub-devel@gnu.org; Thu, 27 Aug 2009 00:21:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MgWTv-00037J-Qi
	for grub-devel@gnu.org; Thu, 27 Aug 2009 00:21:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MgWTr-000344-Rj
	for grub-devel@gnu.org; Thu, 27 Aug 2009 00:21:03 -0400
Received: from [199.232.76.173] (port=43741 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MgWTr-00033j-B3
	for grub-devel@gnu.org; Thu, 27 Aug 2009 00:20:59 -0400
Received: from mail-iw0-f185.google.com ([209.85.223.185]:45203)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <j.auricchio@gmail.com>) id 1MgWTr-0003vJ-2W
	for grub-devel@gnu.org; Thu, 27 Aug 2009 00:20:59 -0400
Received: by iwn15 with SMTP id 15so475700iwn.14
	for <grub-devel@gnu.org>; Wed, 26 Aug 2009 21:20:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=zst7GoS3+lO53VaWgrZrxB2S/kk0JnM6tEG9OG3oXUI=;
	b=l6h7OvsVBQgQFSP1EaAXjb5gXXhGlMWsPFGzyHZgp5ot6gB5wpUc056LnikK6rKv6N
	gFraqx6XUFyOYt4ayC+JMYckbwDBbFgY1i+fYw73zK9UgIVlQhOIr8+HV/ADboMJS+pm
	GH2Q4LJGX8zzHPy+kNEW35ylqxv0gA5xaROTY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=g03HpA5H51Zywa4IuFJmsw0h7vpj2QOSQ8LPQuhP9snCYtyeOSBBzwsw8vXjdyYNhz
	aJunMQoVkut7McRt0xXW/kFcF9Hse1W23oyK0Aux61+YtWReB02BYTFv+GDUoP15BUsg
	PxEgRndUPnALXBOtPqqbGY+H5i4EdCDyqk9+Q=
MIME-Version: 1.0
Sender: j.auricchio@gmail.com
Received: by 10.231.15.139 with SMTP id k11mr2104269iba.41.1251346858346; Wed, 
	26 Aug 2009 21:20:58 -0700 (PDT)
In-Reply-To: <20090825211317.GA23440@thorin>
References: <20090825211317.GA23440@thorin>
Date: Wed, 26 Aug 2009 21:20:58 -0700
X-Google-Sender-Auth: fec48bfe3303d033
Message-ID: <793523500908262120t65a88100y25f6c5e75a4979e0@mail.gmail.com>
From: Joe Auricchio <jauricchio@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Remove framework for external modules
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
X-List-Received-Date: Thu, 27 Aug 2009 04:21:04 -0000

On Tue, Aug 25, 2009 at 14:13, Robert Millan<rmh@aybabtu.com> wrote:
>
> My bad...
>
> When I proposed adding a framework for building GRUB modules externally, =
I
> was expecting it would end up being used. =C2=A0I had grub-extras in mind=
.
>
> But it became much simpler and straightforwarded to build grub-extras by
> overlaiing it into GRUB tree and doing a one-line change in GRUB Makefile=
.in.
>
> So I wonder if there's anyone reliing on this. =C2=A0I believe there isn'=
t, and I

I'm using it.

I am (my employer is) writing a set of modules to make grub do
something it doesn't do yet. My employer prefers that I not discuss
details at this time.

I really like keeping the module code completely separate from the
common grub code. If the external build stuff goes away, I can work
around it, but it's not preferred.


> noticed that it's a nuissance because it installs headers in /usr/include=
 which
> may later be dragged in to a newer version of GRUB, causing breakage.

I don't need headers in /usr/include. In fact I am happy with an -I
flag pointing to the grub source dir. I vote we stop installing the
headers.

> So I admit having a bad idea and propose to undo it. =C2=A0Maintaining fe=
atures is
> costly, we should only maintain features that are useful.

I understand this and I agree completely. But it doesn't seem to cost
us anything *right now* to keep build_env.mk and the 'idea' of
external modules. Can we leave this code alone until a real problem
appears? I don't think it's hurting anyone right now?

-joe


(footnote) We are applying GPL license to these modules, but they'll
never end up in the grub tree. Our requirements are too weird. You
won't want to merge this code, believe me.


