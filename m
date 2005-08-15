Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E4hjQ-0000z2-JE
	for mharc-grub-devel@gnu.org; Mon, 15 Aug 2005 12:22:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E4heo-0000aX-0x
	for grub-devel@gnu.org; Mon, 15 Aug 2005 12:17:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E4hec-0000Tz-91
	for grub-devel@gnu.org; Mon, 15 Aug 2005 12:17:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E4hea-0000Ji-DH
	for grub-devel@gnu.org; Mon, 15 Aug 2005 12:17:36 -0400
Received: from [64.233.170.201] (helo=rproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E4hjg-00039X-KE
	for grub-devel@gnu.org; Mon, 15 Aug 2005 12:22:52 -0400
Received: by rproxy.gmail.com with SMTP id y7so814736rne
	for <grub-devel@gnu.org>; Mon, 15 Aug 2005 09:07:03 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:disposition-notification-to:date:from:user-agent:x-accept-language:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=soN3m+PWkD0cneRmupOcuhmRDWzmyCtWKYYEflTp1W0ksRlf2CaAyHbQ2HdFFSpx8K483875vXAC9QiV1Np/jovRfJaRRk9dbRNNRwzpFkMRoI7lbIJctzUV5xH3a3CDg4YZXILFcpDh0n58ZJEU5wImRacMJlUmfHR4dmtTZ5I=
Received: by 10.38.104.32 with SMTP id b32mr1999128rnc;
	Mon, 15 Aug 2005 09:07:03 -0700 (PDT)
Received: from ?192.168.1.100? ([62.203.4.51])
	by mx.gmail.com with ESMTP id 73sm1518318rna.2005.08.15.09.07.02;
	Mon, 15 Aug 2005 09:07:03 -0700 (PDT)
Message-ID: <4300BD9E.9030708@gmail.com>
Date: Mon, 15 Aug 2005 18:06:54 +0200
From: Vladimir Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla Thunderbird 1.0.2-1.3.2 (X11/20050324)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42FF3097.7030904@nic.fi>	<42FF6709.40300@nic.fi>	<42FF75B0.8060805@gmail.com>	<200508142125.56935.okuji@enbug.org>
	<4300B36B.2000602@yahoo.fr>
In-Reply-To: <4300B36B.2000602@yahoo.fr>
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
Subject: Re: vesafb terminal for testing.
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
X-List-Received-Date: Mon, 15 Aug 2005 16:22:35 -0000

Vincent Pelletier wrote:

> Yoshinori K. Okuji wrote:
>
> >Just to give you some ideas,
>
>
> Same here :) (from simple to ambitious) :
> -Pictures corresponding to entries (set a background/in front
> of/near/instead of)
> -customisable positions for menu entries (ubuntu could out them in
> circle over their logo as background, things like that)
> -Subentries

Exactly the thing that I planned to do the next (it's a part of
scripting support)

> -some generic & skinable widgets (?)

We don't need to make the whole thing absolutely skinnable (just the
basic skins)
if we make like I proposed (menus like terminals, in modules) because if
someone wants to
change completely the look he can just write a new menu module.

> -mouse handling (??)
>
It must not be difficult: we can just port mouse.com from FreeDos or use
any other
mouse implementation. But here we also need the general interface because
there are different mouse types: PS/2, USB, serial (old PC), perhaps
something else
exotical. It could be something like
register_mouse_click_callback (void (*mouse_callback) (int x, int y, int
flags));
remove_mouse_click_callback (void (*mouse_callback) (int x, int y, int
flags));
and flags are like GRUB_MOUSE_LEFT, GRUB_MOUSE_RIGHT,
GRUB_MOUSE_DOUBLE,... and callback checks itself we it has to react to
this click
but mouse support can be added at any moment. Now the most important
questions is how
to make the *general/basic* things to ensure the maximum flexibility in
the future as
Yoshinori K. Okuji said in about 6 months we have to block them: don't
change them anymore.
The mouse support and fancy menu interface can be written even after but
now we must decide
what's the best way to write basic things, so we don't have to create
any incompatibility and
in preference without touching kernel code at all: just write the module
to add fancy
menu or mouse support or anything else. 

> Vincent Pelletier

                                                                        
                       Vladimir


